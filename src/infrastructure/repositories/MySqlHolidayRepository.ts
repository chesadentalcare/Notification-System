import type { RowDataPacket } from 'mysql2/promise';
import type { DbPool } from '../db/pool.js';

export interface Holiday {
  date: string; // YYYY-MM-DD
  name: string;
}

/**
 * Company holidays. chesa_api_gateway and chesa-microservices read this table before each
 * scheduled reminder or report, so it lives in their DB (production_dashboard), not in ours.
 */
export class MySqlHolidayRepository {
  private readonly table: string;
  private ready = false;

  constructor(
    private readonly pool: DbPool,
    private readonly dbName: string
  ) {
    this.table = `\`${dbName}\`.company_holidays`;
  }

  private async ensure(): Promise<void> {
    if (this.ready) return;
    const [found] = await this.pool.query<RowDataPacket[]>(
      "SELECT 1 FROM information_schema.tables WHERE table_schema = ? AND table_name = 'company_holidays'",
      [this.dbName]
    );
    if (!found.length) {
      await this.pool.query(`CREATE TABLE IF NOT EXISTS ${this.table} (
        holiday_date DATE NOT NULL PRIMARY KEY,
        name VARCHAR(120) NOT NULL,
        added_by VARCHAR(120) NULL,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
      )`);
    }
    this.ready = true;
  }

  async listFrom(date: string): Promise<Holiday[]> {
    await this.ensure();
    const [rows] = await this.pool.query<RowDataPacket[]>(
      `SELECT DATE_FORMAT(holiday_date, '%Y-%m-%d') AS date, name FROM ${this.table} WHERE holiday_date >= ? ORDER BY holiday_date`,
      [date]
    );
    return rows.map((r) => ({ date: r.date, name: r.name }));
  }

  async save({ date, name }: Holiday): Promise<void> {
    await this.ensure();
    await this.pool.query(
      `INSERT INTO ${this.table} (holiday_date, name, added_by) VALUES (?, ?, 'notify-admin') ON DUPLICATE KEY UPDATE name = VALUES(name)`,
      [date, name]
    );
  }

  async remove(date: string): Promise<void> {
    await this.ensure();
    await this.pool.query(`DELETE FROM ${this.table} WHERE holiday_date = ?`, [date]);
  }
}

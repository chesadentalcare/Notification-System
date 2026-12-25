import Fastify from 'fastify';
import { beforeEach, describe, expect, it } from 'vitest';
import { buildAdminAuthHook } from '../../src/interfaces/http/middleware/adminAuth.js';
import { registerAdminHolidayRoutes, todayIST } from '../../src/interfaces/http/routes/admin-holidays.js';
import type { Holiday, MySqlHolidayRepository } from '../../src/infrastructure/repositories/MySqlHolidayRepository.js';

let saved: Holiday[] = [];
let down = false;
const holidays = {
  listFrom: async (from: string) => {
    if (down) throw new Error('down');
    return saved.filter((h) => h.date >= from).sort((a, b) => a.date.localeCompare(b.date));
  },
  save: async (h: Holiday) => { saved = saved.filter((x) => x.date !== h.date).concat(h); },
  remove: async (date: string) => { saved = saved.filter((x) => x.date !== date); },
} as unknown as MySqlHolidayRepository;

const app = Fastify();
registerAdminHolidayRoutes(app, { holidays }, { preHandler: buildAdminAuthHook('t') });
const call = (method: 'GET' | 'POST' | 'DELETE', path = '', payload?: object, token = 't') =>
  app.inject({ method, url: `/api/v1/admin/holidays${path}`, payload, headers: { 'x-admin-token': token } });

beforeEach(() => { saved = []; down = false; });

describe('admin holidays', () => {
  it('uses the date in India', () => {
    expect(todayIST(new Date('2026-12-24T18:30:00Z'))).toBe('2026-12-25');
  });
  it('turns today into a holiday and back', async () => {
    const today = todayIST();
    expect((await call('GET')).json()).toEqual({ today, isHolidayToday: false, items: [] });
    expect((await call('POST', '', { date: today, name: ' Christmas ' })).json()).toMatchObject({ isHolidayToday: true, items: [{ name: 'Christmas' }] });
    expect((await call('DELETE', `/${today}`)).json()).toMatchObject({ isHolidayToday: false, items: [] });
  });
  it('a coming holiday does not stop today', async () => {
    expect((await call('POST', '', { date: '2999-01-26', name: 'Republic Day' })).json()).toMatchObject({ isHolidayToday: false, items: [{ date: '2999-01-26' }] });
  });
  it.each([{ date: '2027-02-30', name: 'x' }, { date: '2020-01-01', name: 'x' }, { date: '2999-01-01', name: ' ' }, {}])('refuses %j', async (body) => {
    expect((await call('POST', '', body)).statusCode).toBe(400);
    expect(saved).toHaveLength(0);
  });
  it('needs the admin token', async () => {
    expect((await call('POST', '', { date: todayIST(), name: 'x' }, 'wrong')).statusCode).toBe(401);
    expect(saved).toHaveLength(0);
  });
  it('says so when the list cannot be opened', async () => {
    down = true;
    expect((await call('GET')).statusCode).toBe(500);
  });
});

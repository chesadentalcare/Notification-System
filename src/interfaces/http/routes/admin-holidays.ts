import type { FastifyInstance, FastifyReply, preHandlerHookHandler } from 'fastify';
import { z } from 'zod';
import type { Container } from '../../../composition/container.js';
import { logger } from '../../../infrastructure/logger.js';

export const todayIST = (now = new Date()): string => new Date(now.getTime() + 5.5 * 3_600_000).toISOString().slice(0, 10);

const HolidayDate = z
  .string()
  .regex(/^\d{4}-\d{2}-\d{2}$/)
  .refine((d) => !Number.isNaN(Date.parse(d)) && new Date(d).toISOString().slice(0, 10) === d);
const HolidayBody = z.object({ date: HolidayDate, name: z.string().trim().min(1).max(120) });

export const registerAdminHolidayRoutes = (
  app: FastifyInstance,
  container: Pick<Container, 'holidays'>,
  guard: { preHandler: preHandlerHookHandler }
): void => {
  const answer = async (reply: FastifyReply, work?: () => Promise<void>): Promise<FastifyReply> => {
    try {
      await work?.();
      const today = todayIST();
      const items = await container.holidays.listFrom(today);
      return reply.send({ today, isHolidayToday: items[0]?.date === today, items });
    } catch (err) {
      logger.error({ err }, 'Holiday list failed');
      return reply.code(500).send({ error: 'Could not open the holiday list. Nothing was changed.' });
    }
  };

  app.get('/api/v1/admin/holidays', guard, async (_request, reply) => answer(reply));

  app.post('/api/v1/admin/holidays', guard, async (request, reply) => {
    const parsed = HolidayBody.safeParse(request.body);
    if (!parsed.success) return reply.code(400).send({ error: 'Choose a date and enter the holiday name.' });
    if (parsed.data.date < todayIST()) return reply.code(400).send({ error: 'This date is over.' });
    return answer(reply, async () => {
      await container.holidays.save(parsed.data);
      logger.info({ date: parsed.data.date, holiday: parsed.data.name }, 'Holiday saved');
    });
  });

  app.delete('/api/v1/admin/holidays/:date', guard, async (request, reply) => {
    const parsed = HolidayDate.safeParse((request.params as { date: string }).date);
    if (!parsed.success) return reply.code(400).send({ error: 'Choose a date.' });
    return answer(reply, async () => {
      await container.holidays.remove(parsed.data);
      logger.info({ date: parsed.data }, 'Holiday removed');
    });
  });
};

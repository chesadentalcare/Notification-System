import { beforeEach, describe, expect, it, vi } from 'vitest';

const sendMail = vi.fn(async () => ({ messageId: 'm1' }));
vi.mock('nodemailer', () => ({ default: { createTransport: () => ({ sendMail }) } }));
const { EmailChannel } = await import('../../src/infrastructure/channels/EmailChannel.js');

const channel = new EmailChannel({ SMTP_HOST: 'smtp.example.com', SMTP_FROM: 'from@example.com' } as never);
const send = (data?: Record<string, string>) =>
  channel.send({ recipient: { email: 'a@example.com', name: 'A' }, subject: 's', body: 'b', data } as never);

describe('EmailChannel', () => {
  beforeEach(() => sendMail.mockClear());
  it('sends to the one recipient as before', async () => {
    await send();
    expect(sendMail).toHaveBeenCalledWith(expect.objectContaining({ to: '"A" <a@example.com>', cc: undefined }));
  });
  it('adds the people in __to and __cc', async () => {
    await send({ __to: 'b@example.com', __cc: 'c@example.com' });
    expect(sendMail).toHaveBeenCalledWith(expect.objectContaining({ to: '"A" <a@example.com>, b@example.com', cc: 'c@example.com' }));
  });
});

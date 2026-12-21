INSERT INTO templates (template_key, channel, subject, body)
SELECT 'not-satisfied-sla-escalation', 'email',
'Escalation: unsatisfied customer not attended for {{hoursOpen}} hours - Service Call #{{serviceCallId}}',
'<div style="font-family: Arial, sans-serif; max-width: 640px; margin: 0 auto; background: #ffffff; border: 1px solid #e5e7eb; border-radius: 8px; overflow: hidden;">
  <div style="background: #9d174d; padding: 22px 28px;">
    <h1 style="margin: 0; color: #ffffff; font-size: 20px;">Unsatisfied customer: {{slaHours}}-hour limit missed</h1>
    <p style="margin: 4px 0 0; color: #fbcfe8; font-size: 13px;">Service Call #{{serviceCallId}} &middot; {{company}}</p>
  </div>
  <div style="padding: 24px 28px; color: #333;">
    <p style="font-size: 15px; line-height: 1.6; margin: 0 0 16px;">
      <strong>{{customerName}}</strong> replied &quot;Not Satisfied&quot; on {{answeredAt}}. After {{hoursOpen}} hours, no new visit, spares request or closure has been recorded.
    </p>
    <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
      <tr><td style="padding: 9px 12px; border: 1px solid #e0e0e0; background: #f8f9fa; width: 34%;"><strong>Customer</strong></td><td style="padding: 9px 12px; border: 1px solid #e0e0e0;">{{customerName}}</td></tr>
      <tr><td style="padding: 9px 12px; border: 1px solid #e0e0e0; background: #f8f9fa;"><strong>Phone</strong></td><td style="padding: 9px 12px; border: 1px solid #e0e0e0;">{{customerPhone}}</td></tr>
      <tr><td style="padding: 9px 12px; border: 1px solid #e0e0e0; background: #f8f9fa;"><strong>City</strong></td><td style="padding: 9px 12px; border: 1px solid #e0e0e0;">{{city}}</td></tr>
      <tr><td style="padding: 9px 12px; border: 1px solid #e0e0e0; background: #f8f9fa;"><strong>Problem</strong></td><td style="padding: 9px 12px; border: 1px solid #e0e0e0;">{{subject}}</td></tr>
      <tr><td style="padding: 9px 12px; border: 1px solid #e0e0e0; background: #f8f9fa;"><strong>Engineer</strong></td><td style="padding: 9px 12px; border: 1px solid #e0e0e0;">{{engineerName}}</td></tr>
    </table>
    <p style="font-size: 15px; line-height: 1.6; margin: 18px 0;">Please call the customer today, then schedule the next visit, request the spares, or close the call.</p>
    <p style="margin: 0;"><a href="{{portalUrl}}" style="display: inline-block; background: #9d174d; color: #ffffff; font-size: 15px; font-weight: bold; text-decoration: none; padding: 12px 26px; border-radius: 6px;">Open Actions Due</a></p>
  </div>
  <div style="background: #f5f5f5; padding: 12px 28px;"><p style="margin: 0; font-size: 12px; color: #777;">Automated service escalation &middot; sent once per &quot;Not Satisfied&quot; reply</p></div>
</div>'
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE template_key = 'not-satisfied-sla-escalation' AND channel = 'email');

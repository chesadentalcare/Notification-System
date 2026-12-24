INSERT INTO templates (template_key, channel, subject, body)
SELECT 'spare-return-received', 'email',
'Spares received: Call {{serviceCallId}}, {{customer}} (by {{receivedBy}})',
'<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
<body style="margin:0; padding:0; background:#eef2f7;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#eef2f7; padding:24px 12px;">
    <tr><td align="center">
      <table role="presentation" width="640" cellpadding="0" cellspacing="0" style="max-width:640px; width:100%; background:#ffffff; border-radius:14px; overflow:hidden; box-shadow:0 6px 24px rgba(15,40,80,0.10); font-family:Segoe UI,Roboto,Helvetica,Arial,sans-serif;">

        <!-- Header -->
        <tr><td style="background:#1f4e78; background-image:linear-gradient(135deg,#1f4e78 0%,#2a6099 100%); padding:28px 34px;">
          <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
            <td style="color:#ffffff; font-size:21px; font-weight:700; letter-spacing:0.2px;">Spares Return Received</td>
            <td align="right" style="color:#bcd4ea; font-size:12px; font-weight:600; text-transform:uppercase; letter-spacing:1px;">Ashva Health Tech</td>
          </tr></table>
          <div style="margin-top:6px; color:#cfe0f0; font-size:13px;">Received and confirmed by {{receivedBy}}, {{location}}</div>
        </td></tr>

        <!-- Intro -->
        <tr><td style="padding:26px 34px 6px;">
          <p style="margin:0 0 14px; font-size:15px; color:#4b5563; line-height:1.6;">Hi {{greeting}}, this old part has been received and confirmed by <strong>{{receivedBy}}</strong> at {{location}}. The return is created in SAP and no action is needed.</p>
        </td></tr>

        <!-- Details -->
        <tr><td style="padding:6px 34px 6px;">
          <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="border:1px solid #e5e9f0; border-radius:10px; overflow:hidden; font-size:13px;">
            <tr style="background:#f6f8fc;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px; width:38%;">Parts</td><td style="padding:10px 12px; color:#1f2937; font-weight:700;">{{#each items}}<div>{{this}}</div>{{/each}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Service call</td><td style="padding:10px 12px; color:#1f2937;">{{serviceCallId}} ({{company}})</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Customer</td><td style="padding:10px 12px; color:#1f2937;">{{customer}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Technician</td><td style="padding:10px 12px; color:#1f2937;">{{technicianName}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Return requested</td><td style="padding:10px 12px; color:#1f2937;">{{requestedOn}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Sent by technician</td><td style="padding:10px 12px; color:#1f2937;">{{sentDetails}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Received by</td><td style="padding:10px 12px; color:#1f2937;">{{receivedBy}}, {{location}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Received on</td><td style="padding:10px 12px; color:#1f2937;">{{receivedOn}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">SAP return number</td><td style="padding:10px 12px; color:#1f2937;">{{returnDocNum}}</td></tr>
          </table>
        </td></tr>

        <!-- Footer -->
        <tr><td style="padding:24px 34px 26px;">
          <p style="margin:0; font-size:14px; color:#374151;">Regards,<br/><strong>Automated Reporting System</strong><br/>Ashva Health Tech</p>
          <p style="margin:12px 0 0; font-size:11px; color:#aab3bf;">This is an automated mail, sent each time a spares return is received.</p>
        </td></tr>

      </table>
    </td></tr>
  </table>
</body>
</html>'
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE template_key = 'spare-return-received' AND channel = 'email');

INSERT INTO templates (template_key, channel, subject, body)
SELECT 'spare-return-received-technician', 'email',
'Your returned part is received: Call {{serviceCallId}}, {{customer}}',
'<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
<body style="margin:0; padding:0; background:#eef2f7;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#eef2f7; padding:24px 12px;">
    <tr><td align="center">
      <table role="presentation" width="640" cellpadding="0" cellspacing="0" style="max-width:640px; width:100%; background:#ffffff; border-radius:14px; overflow:hidden; box-shadow:0 6px 24px rgba(15,40,80,0.10); font-family:Segoe UI,Roboto,Helvetica,Arial,sans-serif;">

        <!-- Header -->
        <tr><td style="background:#1f4e78; background-image:linear-gradient(135deg,#1f4e78 0%,#2a6099 100%); padding:28px 34px;">
          <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
            <td style="color:#ffffff; font-size:21px; font-weight:700; letter-spacing:0.2px;">Your Part Is Received</td>
            <td align="right" style="color:#bcd4ea; font-size:12px; font-weight:600; text-transform:uppercase; letter-spacing:1px;">Ashva Health Tech</td>
          </tr></table>
          <div style="margin-top:6px; color:#cfe0f0; font-size:13px;">Received and confirmed by {{receivedBy}}, {{location}}</div>
        </td></tr>

        <!-- Intro -->
        <tr><td style="padding:26px 34px 6px;">
          <p style="margin:0 0 14px; font-size:15px; color:#4b5563; line-height:1.6;">Hi {{recipient.name}}, the old part you returned has been received. This return is now closed and you do not have to do anything more. Thank you.</p>
        </td></tr>

        <!-- Details -->
        <tr><td style="padding:6px 34px 6px;">
          <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="border:1px solid #e5e9f0; border-radius:10px; overflow:hidden; font-size:13px;">
            <tr style="background:#f6f8fc;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px; width:38%;">Parts</td><td style="padding:10px 12px; color:#1f2937; font-weight:700;">{{#each items}}<div>{{this}}</div>{{/each}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Service call</td><td style="padding:10px 12px; color:#1f2937;">{{serviceCallId}} ({{company}})</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Customer</td><td style="padding:10px 12px; color:#1f2937;">{{customer}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Return requested</td><td style="padding:10px 12px; color:#1f2937;">{{requestedOn}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Sent by you</td><td style="padding:10px 12px; color:#1f2937;">{{sentDetails}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Received by</td><td style="padding:10px 12px; color:#1f2937;">{{receivedBy}}, {{location}}</td></tr>
            <tr style="border-top:1px solid #eef2f7;"><td style="padding:10px 12px; color:#64748b; text-transform:uppercase; font-size:11px; letter-spacing:0.5px;">Received on</td><td style="padding:10px 12px; color:#1f2937;">{{receivedOn}}</td></tr>
          </table>
        </td></tr>

        <!-- Footer -->
        <tr><td style="padding:24px 34px 26px;">
          <p style="margin:0; font-size:14px; color:#374151;">Regards,<br/><strong>Automated Reporting System</strong><br/>Ashva Health Tech</p>
          <p style="margin:12px 0 0; font-size:11px; color:#aab3bf;">This is an automated mail, sent each time a spares return is received.</p>
        </td></tr>

      </table>
    </td></tr>
  </table>
</body>
</html>'
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE template_key = 'spare-return-received-technician' AND channel = 'email');

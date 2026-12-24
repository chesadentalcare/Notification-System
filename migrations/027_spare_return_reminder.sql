INSERT INTO templates (template_key, channel, subject, body)
SELECT 'spare-return-reminder', 'email',
'{{{subject}}}',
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
            <td style="color:#ffffff; font-size:21px; font-weight:700; letter-spacing:0.2px;">{{title}}</td>
            <td align="right" style="color:#bcd4ea; font-size:12px; font-weight:600; text-transform:uppercase; letter-spacing:1px;">Ashva Health Tech</td>
          </tr></table>
        </td></tr>

        {{#if trial}}
        <!-- Trial -->
        <tr><td style="padding:14px 34px; background:#fff7e0; color:#7a5200; font-size:13px; line-height:1.6;"><strong>Trial mail, sent only to you.</strong> When live it goes to:<br/>To: {{trial.to}}<br/>CC: {{trial.cc}}<br/>App message to the technician: {{trial.app}}</td></tr>
        {{/if}}

        <!-- Intro -->
        <tr><td style="padding:26px 34px 6px;">
          <p style="margin:0 0 14px; font-size:15px; color:#4b5563; line-height:1.6;">Hi {{greeting}}, {{intro}}</p>
        </td></tr>

        <!-- Returns -->
        {{#each sections}}
        <tr><td style="padding:8px 34px 4px;">
          <p style="margin:0 0 4px; font-size:15px; font-weight:700; color:#1f4e78;">{{heading}}</p>
          {{#if note}}<p style="margin:0 0 8px; font-size:13px; color:#4b5563; line-height:1.5;">{{note}}</p>{{/if}}
          {{#each items}}
          <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="border:1px solid #e5e9f0; border-radius:10px; overflow:hidden; font-size:13px; margin:0 0 10px;">
            <tr style="background:#f6f8fc;"><td colspan="2" style="padding:10px 12px; color:#1f2937;"><strong>{{title}}</strong><div style="margin-top:3px;">{{parts}}</div></td></tr>
            {{#each facts}}<tr><td style="padding:7px 12px; color:#64748b; width:32%; vertical-align:top;">{{label}}</td><td style="padding:7px 12px; color:#1f2937;">{{value}}</td></tr>{{/each}}
          </table>
          {{/each}}
        </td></tr>
        {{/each}}

        {{#if addresses}}
        <!-- Addresses -->
        <tr><td style="padding:8px 34px 4px;">
          <p style="margin:0 0 6px; font-size:15px; font-weight:700; color:#1f4e78;">Send the parts to either address</p>
          {{#each addresses}}<p style="margin:0 0 8px; font-size:13px; color:#1f2937; line-height:1.5;"><strong>{{label}}</strong><br/>{{text}}</p>{{/each}}
        </td></tr>
        {{/if}}

        {{#if penalty}}
        <tr><td style="padding:8px 34px 4px;"><p style="margin:0; font-size:13px; font-weight:600; color:#b42318; line-height:1.5;">{{penalty}}</p></td></tr>
        {{/if}}

        <!-- Footer -->
        <tr><td style="padding:24px 34px 26px;">
          <p style="margin:0; font-size:14px; color:#374151;">Regards,<br/><strong>Automated Reporting System</strong><br/>Ashva Health Tech</p>
          <p style="margin:12px 0 0; font-size:11px; color:#aab3bf;">This is an automated mail about spares returns.</p>
        </td></tr>

      </table>
    </td></tr>
  </table>
</body>
</html>'
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE template_key = 'spare-return-reminder' AND channel = 'email');

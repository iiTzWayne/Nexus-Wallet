using MailKit.Net.Smtp;
using MailKit.Security;
using MimeKit;
using System.Collections.Concurrent;

namespace NexusWalletAPI.Services
{
    public class EmailService : IEmailService
    {
        private readonly IConfiguration _configuration;
        private readonly ConcurrentDictionary<string, OTPData> _otpStore = new();
        private const int OTP_LENGTH = 6;
        private static readonly TimeSpan OTP_VALIDITY = TimeSpan.FromMinutes(5);

        public EmailService(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public async Task<bool> SendRegistrationOTP(string email, string username)
        {
            var otp = GenerateOTP();
            StoreOTP(email, otp);
            var subject = "🔐 Nexus Wallet - Registration OTP";
            var body = BuildRegistrationEmailBody(username, otp);
            return await SendEmail(email, subject, body);
        }

        public async Task<bool> SendPasswordResetOTP(string email, string username)
        {
            var otp = GenerateOTP();
            StoreOTP(email, otp);
            var subject = "🔒 Nexus Wallet - Password Reset OTP";
            var body = BuildPasswordResetEmailBody(username, otp);
            return await SendEmail(email, subject, body);
        }

        public bool VerifyOTP(string email, string userEnteredOTP, bool consume = true)
        {
            if (!_otpStore.TryGetValue(email.ToLower(), out var otpData))
                return false;

            if (DateTime.UtcNow > otpData.ExpiryTime)
            {
                _otpStore.TryRemove(email.ToLower(), out _);
                return false;
            }

            if (otpData.OTP == userEnteredOTP)
            {
                if (consume)
                    _otpStore.TryRemove(email.ToLower(), out _);
                return true;
            }

            otpData.Attempts++;
            if (otpData.Attempts >= 3)
                _otpStore.TryRemove(email.ToLower(), out _);

            return false;
        }

        public bool HasValidOTP(string email)
        {
            if (!_otpStore.TryGetValue(email.ToLower(), out var otpData))
                return false;
            return DateTime.UtcNow <= otpData.ExpiryTime;
        }

        public long GetRemainingTimeSeconds(string email)
        {
            if (!_otpStore.TryGetValue(email.ToLower(), out var otpData))
                return 0;
            var remaining = otpData.ExpiryTime - DateTime.UtcNow;
            return Math.Max(0, (long)remaining.TotalSeconds);
        }

        private string GenerateOTP()
        {
            var random = new Random();
            return random.Next(100000, 999999).ToString();
        }

        private void StoreOTP(string email, string otp)
        {
            var expiryTime = DateTime.UtcNow.Add(OTP_VALIDITY);
            _otpStore[email.ToLower()] = new OTPData(otp, expiryTime);
        }

        private async Task<bool> SendEmail(string toEmail, string subject, string htmlBody)
        {
            try
            {
                var message = new MimeMessage();
                message.From.Add(new MailboxAddress("Nexus Wallet", _configuration["Email:Username"]));
                message.To.Add(MailboxAddress.Parse(toEmail));
                message.Subject = subject;

                var bodyBuilder = new BodyBuilder { HtmlBody = htmlBody };
                message.Body = bodyBuilder.ToMessageBody();

                using var smtp = new SmtpClient();
                await smtp.ConnectAsync(_configuration["Email:Host"], int.Parse(_configuration["Email:Port"]), SecureSocketOptions.StartTls);
                await smtp.AuthenticateAsync(_configuration["Email:Username"], _configuration["Email:Password"]);
                await smtp.SendAsync(message);
                await smtp.DisconnectAsync(true);
                return true;
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Email sending failed: {ex.Message}");
                return false;
            }
        }

        private string BuildRegistrationEmailBody(string username, string otp)
        {
            var digits = otp.ToCharArray();
            var digitCells = string.Join("", digits.Select(d =>
                $@"<td style=""width:48px;height:56px;background:linear-gradient(135deg,#eff6ff,#f0f4ff);border:2px solid #2563eb;border-radius:12px;text-align:center;font-size:28px;font-weight:700;color:#1e40af;font-family:'Segoe UI',Arial,sans-serif;"">{d}</td>"));

            return $@"<!DOCTYPE html>
<html>
<head>
<meta charset=""UTF-8"">
<meta name=""viewport"" content=""width=device-width, initial-scale=1.0"">
</head>
<body style=""margin:0;padding:0;background-color:#020617;font-family:'Segoe UI',Arial,sans-serif;"">
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#020617;padding:40px 20px;"">
<tr><td align=""center"">
<table role=""presentation"" width=""600"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#ffffff;border-radius:24px;overflow:hidden;box-shadow:0 25px 50px rgba(0,0,0,0.25);"">

<!-- Header -->
<tr>
<td style=""background:linear-gradient(135deg,#2563eb,#4f46e5);padding:48px 40px;text-align:center;"">
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"">
<tr><td align=""center"" style=""padding-bottom:16px;"">
<div style=""width:64px;height:64px;background:rgba(255,255,255,0.2);border-radius:16px;display:inline-block;line-height:64px;text-align:center;"">
<span style=""font-size:32px;color:#ffffff;"">🔐</span>
</div>
</td></tr>
<tr><td style=""font-size:28px;font-weight:700;color:#ffffff;letter-spacing:-0.5px;"">Verify Your Email</td></tr>
<tr><td style=""font-size:15px;color:rgba(255,255,255,0.8);padding-top:8px;"">Complete your Nexus Wallet registration</td></tr>
</table>
</td>
</tr>

<!-- Body -->
<tr>
<td style=""padding:48px 40px 32px;"">
<p style=""font-size:18px;font-weight:600;color:#0f172a;margin:0 0 8px;"">Hi {username},</p>
<p style=""font-size:15px;color:#64748b;margin:0 0 32px;line-height:1.6;"">
Thank you for joining Nexus Wallet! Enter the verification code below to complete your registration.
</p>

<!-- OTP Box -->
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""margin:0 0 24px;"">
<tr><td style=""background:#f8fafc;border:1px solid #e2e8f0;border-radius:20px;padding:32px 24px;text-align:center;"">
<p style=""margin:0 0 16px;font-size:13px;font-weight:600;color:#94a3b8;text-transform:uppercase;letter-spacing:2px;"">Your Verification Code</p>
<table role=""presentation"" cellspacing=""0"" cellpadding=""6"" align=""center"">
<tr>{digitCells}</tr>
</table>
<p style=""margin:20px 0 0;font-size:14px;color:#64748b;"">⏱️ This code expires in <strong style=""color:#2563eb;"">5 minutes</strong></p>
</td></tr>
</table>

<!-- Security Notice -->
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"">
<tr>
<td style=""background:linear-gradient(135deg,#fef2f2,#fff7ed);border:1px solid #fecaca;border-radius:14px;padding:16px 20px;"">
<table role=""presentation"" cellspacing=""0"" cellpadding=""0"">
<tr>
<td style=""vertical-align:top;padding-right:12px;font-size:20px;"">🛡️</td>
<td>
<p style=""margin:0;font-size:14px;font-weight:600;color:#dc2626;"">Security Notice</p>
<p style=""margin:4px 0 0;font-size:13px;color:#92400e;line-height:1.5;"">Never share this code with anyone. Nexus Wallet will never ask for your OTP via phone or chat.</p>
</td>
</tr>
</table>
</td>
</tr>
</table>
</td>
</tr>

<!-- Footer -->
<tr>
<td style=""background:#f8fafc;border-top:1px solid #e2e8f0;padding:28px 40px;text-align:center;"">
<p style=""margin:0 0 4px;font-size:14px;font-weight:600;color:#334155;"">Nexus Wallet</p>
<p style=""margin:0;font-size:12px;color:#94a3b8;"">© 2025 Nexus Wallet. All rights reserved.</p>
</td>
</tr>

</table>
</td></tr>
</table>
</body>
</html>";
        }

        private string BuildPasswordResetEmailBody(string username, string otp)
        {
            var digits = otp.ToCharArray();
            var digitCells = string.Join("", digits.Select(d =>
                $@"<td style=""width:48px;height:56px;background:linear-gradient(135deg,#fef2f2,#fff1f2);border:2px solid #ef4444;border-radius:12px;text-align:center;font-size:28px;font-weight:700;color:#dc2626;font-family:'Segoe UI',Arial,sans-serif;"">{d}</td>"));

            return $@"<!DOCTYPE html>
<html>
<head>
<meta charset=""UTF-8"">
<meta name=""viewport"" content=""width=device-width, initial-scale=1.0"">
</head>
<body style=""margin:0;padding:0;background-color:#020617;font-family:'Segoe UI',Arial,sans-serif;"">
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#020617;padding:40px 20px;"">
<tr><td align=""center"">
<table role=""presentation"" width=""600"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#ffffff;border-radius:24px;overflow:hidden;box-shadow:0 25px 50px rgba(0,0,0,0.25);"">

<!-- Header -->
<tr>
<td style=""background:linear-gradient(135deg,#ef4444,#dc2626);padding:48px 40px;text-align:center;"">
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"">
<tr><td align=""center"" style=""padding-bottom:16px;"">
<div style=""width:64px;height:64px;background:rgba(255,255,255,0.2);border-radius:16px;display:inline-block;line-height:64px;text-align:center;"">
<span style=""font-size:32px;color:#ffffff;"">🔒</span>
</div>
</td></tr>
<tr><td style=""font-size:28px;font-weight:700;color:#ffffff;letter-spacing:-0.5px;"">Password Reset</td></tr>
<tr><td style=""font-size:15px;color:rgba(255,255,255,0.8);padding-top:8px;"">Reset your Nexus Wallet password</td></tr>
</table>
</td>
</tr>

<!-- Body -->
<tr>
<td style=""padding:48px 40px 32px;"">
<p style=""font-size:18px;font-weight:600;color:#0f172a;margin:0 0 8px;"">Hi {username},</p>
<p style=""font-size:15px;color:#64748b;margin:0 0 32px;line-height:1.6;"">
We received a request to reset your password. Enter this code to proceed with the reset.
</p>

<!-- OTP Box -->
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""margin:0 0 24px;"">
<tr><td style=""background:#fef2f2;border:1px solid #fecaca;border-radius:20px;padding:32px 24px;text-align:center;"">
<p style=""margin:0 0 16px;font-size:13px;font-weight:600;color:#94a3b8;text-transform:uppercase;letter-spacing:2px;"">Password Reset Code</p>
<table role=""presentation"" cellspacing=""0"" cellpadding=""6"" align=""center"">
<tr>{digitCells}</tr>
</table>
<p style=""margin:20px 0 0;font-size:14px;color:#64748b;"">⏱️ This code expires in <strong style=""color:#ef4444;"">5 minutes</strong></p>
</td></tr>
</table>

<!-- Security Notice -->
<table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"">
<tr>
<td style=""background:#fffbeb;border:1px solid #fde68a;border-radius:14px;padding:16px 20px;"">
<table role=""presentation"" cellspacing=""0"" cellpadding=""0"">
<tr>
<td style=""vertical-align:top;padding-right:12px;font-size:20px;"">⚠️</td>
<td>
<p style=""margin:0;font-size:14px;font-weight:600;color:#92400e;"">Didn't request this?</p>
<p style=""margin:4px 0 0;font-size:13px;color:#92400e;line-height:1.5;"">If you didn't request a password reset, please ignore this email. Your account remains secure.</p>
</td>
</tr>
</table>
</td>
</tr>
</table>
</td>
</tr>

<!-- Footer -->
<tr>
<td style=""background:#f8fafc;border-top:1px solid #e2e8f0;padding:28px 40px;text-align:center;"">
<p style=""margin:0 0 4px;font-size:14px;font-weight:600;color:#334155;"">Nexus Wallet</p>
<p style=""margin:0;font-size:12px;color:#94a3b8;"">© 2025 Nexus Wallet. All rights reserved.</p>
</td>
</tr>

</table>
</td></tr>
</table>
</body>
</html>";
        }

        private class OTPData
        {
            public string OTP { get; }
            public DateTime ExpiryTime { get; }
            public int Attempts { get; set; }

            public OTPData(string otp, DateTime expiryTime)
            {
                OTP = otp;
                ExpiryTime = expiryTime;
                Attempts = 0;
            }
        }
    }
}

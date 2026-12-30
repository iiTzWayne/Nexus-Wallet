using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.DTOs
{
    public class SendOTPRequest
    {
        [Required]
        [EmailAddress]
        public string Email { get; set; }

        [Required]
        public string Purpose { get; set; } // "Registration" or "PasswordReset"
    }

    public class VerifyOTPRequest
    {
        [Required]
        [EmailAddress]
        public string Email { get; set; }

        [Required]
        [StringLength(6, MinimumLength = 6)]
        public string OTP { get; set; }
    }

    public class VerifyOTPResponse
    {
        public bool IsValid { get; set; }
        public string Message { get; set; }
    }

    public class ResetPasswordRequest
    {
        [Required]
        [EmailAddress]
        public string Email { get; set; }

        [Required]
        [StringLength(6, MinimumLength = 6)]
        public string OTP { get; set; }

        [Required]
        [MinLength(6)]
        public string NewPassword { get; set; }
    }
}

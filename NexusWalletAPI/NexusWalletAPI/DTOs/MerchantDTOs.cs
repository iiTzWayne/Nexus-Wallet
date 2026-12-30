using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.DTOs
{
    public class CreatePaymentCodeRequest
    {
        [Required]
        [Range(0.01, double.MaxValue)]
        public decimal Amount { get; set; }

        public string? Description { get; set; }

        public bool IsOneTimeUse { get; set; } = false;

        public int? ExpiryMinutes { get; set; }

        /// <summary>
        /// Optional custom 4-digit code. If not provided, a random code is auto-generated.
        /// </summary>
        [StringLength(4, MinimumLength = 4)]
        [RegularExpression(@"^\d{4}$", ErrorMessage = "Custom code must be exactly 4 digits")]
        public string? CustomCode { get; set; }
    }

    public class PaymentCodeResponse
    {
        public int PaymentCodeID { get; set; }
        public string Code { get; set; }
        public decimal Amount { get; set; }
        public string? Description { get; set; }
        public bool IsActive { get; set; }
        public bool IsUsed { get; set; }
        public string Status { get; set; } = "ACTIVE";
        public DateTime CreatedAt { get; set; }
        public DateTime? ExpiresAt { get; set; }
    }

    public class ProcessPaymentRequest
    {
        [Required]
        public string PaymentCode { get; set; }

        [Required]
        public int UserId { get; set; }
    }

    public class PaymentCodeDetailsResponse
    {
        public string Code { get; set; } = string.Empty;
        public decimal Amount { get; set; }
        public string? Description { get; set; }
        public string MerchantName { get; set; } = string.Empty;
        public string MerchantId { get; set; } = string.Empty;
        public DateTime? ExpiresAt { get; set; }
    }

    public class MerchantProfileResponse
    {
        public int UserId { get; set; }
        public string Username { get; set; } = string.Empty;
        public string BusinessName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string PhoneNumber { get; set; } = string.Empty;
        public decimal WalletBalance { get; set; }
        public string Status { get; set; } = string.Empty;
        public bool IsActive { get; set; }

        public string? ProfileImageUrl { get; set; }
        public string? BusinessAddress { get; set; }
        public string? RegistrationNumber { get; set; }
        public string? MerchantCategoryCode { get; set; }
        public string? BusinessPhone { get; set; }
    }

    public class UpdateMerchantProfileRequest
    {
        [Required]
        [StringLength(100)]
        public string BusinessName { get; set; } = string.Empty;

        [StringLength(500)]
        public string? ProfileImageUrl { get; set; }

        [StringLength(200)]
        public string? BusinessAddress { get; set; }

        [StringLength(20)]
        public string? BusinessPhone { get; set; }
    }

    public class WithdrawRequest
    {
        [Required]
        [Range(0.01, double.MaxValue)]
        public decimal Amount { get; set; }

        [Required]
        public string BankAccount { get; set; } = string.Empty;
    }
}

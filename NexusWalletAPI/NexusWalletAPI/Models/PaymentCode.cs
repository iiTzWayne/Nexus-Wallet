using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class PaymentCode
    {
        [Key]
        public int PaymentCodeID { get; set; }

        [Required]
        public int MerchantID { get; set; }

        [Required]
        [StringLength(4)]
        public string Code { get; set; } // 4-digit code like "5982"

        [Required]
        [Column(TypeName = "decimal(18,2)")]
        public decimal Amount { get; set; }

        [StringLength(200)]
        public string? Description { get; set; }

        public bool IsActive { get; set; } = true;

        [Required]
        [StringLength(20)]
        public string Status { get; set; } = "ACTIVE"; // ACTIVE, USED, EXPIRED, CANCELLED

        public bool IsOneTimeUse { get; set; } = false;

        public bool IsUsed { get; set; } = false;

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        public DateTime? ExpiresAt { get; set; }

        // Navigation Properties
        [ForeignKey("MerchantID")]
        public virtual Merchant Merchant { get; set; }
    }
}

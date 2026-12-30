using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class Merchant
    {
        [Key]
        public int MerchantID { get; set; }

        [Required]
        public int UserID { get; set; }

        [Required]
        [StringLength(100)]
        public string BusinessName { get; set; }

        [StringLength(200)]
        public string? BusinessDescription { get; set; }

        public bool IsActive { get; set; } = true;

        [StringLength(500)]
        public string? ProfileImageUrl { get; set; }

        [StringLength(200)]
        public string? BusinessAddress { get; set; }

        [StringLength(50)]
        public string? RegistrationNumber { get; set; }

        [StringLength(10)]
        public string? MerchantCategoryCode { get; set; }

        [StringLength(20)]
        public string? BusinessPhone { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        public DateTime? UpdatedAt { get; set; }

        // Navigation Properties
        [ForeignKey("UserID")]
        public virtual User User { get; set; }

        public virtual ICollection<PaymentCode> PaymentCodes { get; set; } = new List<PaymentCode>();
    }
}

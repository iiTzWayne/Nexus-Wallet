using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class VirtualCard
    {
        [Key]
        public int VirtualCardID { get; set; }

        [Required]
        public int UserID { get; set; }

        [Required]
        [StringLength(20)]
        public string CardNumber { get; set; }

        [Required]
        [StringLength(100)]
        public string CardHolder { get; set; }

        [Required]
        [StringLength(20)]
        public string CardType { get; set; } // VISA, MASTERCARD

        [Required]
        [StringLength(5)]
        public string ExpiryDate { get; set; } // MM/YY

        [Required]
        [StringLength(4)]
        public string CVV { get; set; }

        [Required]
        [StringLength(20)]
        public string Status { get; set; } // Active, Frozen, Inactive

        [Column(TypeName = "decimal(18,2)")]
        public decimal DailyLimit { get; set; }

        [StringLength(50)]
        public string ColorClass { get; set; }

        public bool IsFrozen { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        // Navigation property
        public virtual User? User { get; set; }
    }
}

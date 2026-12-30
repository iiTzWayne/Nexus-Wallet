using System;
using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.DTOs
{
    public class VirtualCardResponse
    {
        public int VirtualCardID { get; set; }
        public string CardNumber { get; set; }
        public string CardHolder { get; set; }
        public string CardType { get; set; }
        public string ExpiryDate { get; set; }
        public string CVV { get; set; }
        public string Status { get; set; } // Active, Frozen, Inactive
        public decimal DailyLimit { get; set; }
        public string ColorClass { get; set; }
        public bool IsFrozen { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class CreateVirtualCardRequest
    {
        [Required]
        [StringLength(20)]
        public string CardNumber { get; set; }

        [Required]
        [StringLength(100)]
        public string CardHolder { get; set; }

        [Required]
        [StringLength(20)]
        public string CardType { get; set; }

        [Required]
        [StringLength(5)]
        public string ExpiryDate { get; set; }

        [Required]
        [StringLength(4)]
        public string CVV { get; set; }

        [Required]
        [StringLength(50)]
        public string ColorClass { get; set; }
    }

    public class EditVirtualCardRequest
    {
        [Required]
        [StringLength(20)]
        public string CardNumber { get; set; }

        [Required]
        [StringLength(100)]
        public string CardHolder { get; set; }

        [Required]
        [StringLength(20)]
        public string CardType { get; set; }

        [Required]
        [StringLength(5)]
        public string ExpiryDate { get; set; }

        [Required]
        [StringLength(4)]
        public string CVV { get; set; }

        [Required]
        [StringLength(50)]
        public string ColorClass { get; set; }
    }

    public class UpdateCardLimitRequest
    {
        [Required]
        public decimal DailyLimit { get; set; }
    }
}

using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class Transaction
    {
        [Key]
        public int TransactionID { get; set; }

        public int? SenderWalletID { get; set; }

        public int? ReceiverWalletID { get; set; }

        [Required]
        [Column(TypeName = "decimal(18,2)")]
        public decimal Amount { get; set; }

        [Required]
        [StringLength(20)]
        public string TransactionType { get; set; } // TopUp, Send, Receive, Payment

        [Required]
        [StringLength(20)]
        public string Status { get; set; } = "Completed"; // Pending, Completed, Failed

        [StringLength(200)]
        public string? Description { get; set; }

        public DateTime Timestamp { get; set; } = DateTime.UtcNow;

        // Navigation Properties
        [ForeignKey("SenderWalletID")]
        public virtual Wallet? SenderWallet { get; set; }

        [ForeignKey("ReceiverWalletID")]
        public virtual Wallet? ReceiverWallet { get; set; }
    }
}

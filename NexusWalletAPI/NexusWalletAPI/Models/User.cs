using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.Models
{
    public class User
    {
        [Key]
        public int UserID { get; set; }

        [Required]
        [StringLength(50)]
        public string Username { get; set; }

        [Required]
        [StringLength(100)]
        public string Email { get; set; }

        [Required]
        public string PasswordHash { get; set; }

        [Required]
        [StringLength(20)]
        public string PhoneNumber { get; set; }

        [Required]
        [StringLength(20)]
        public string Role { get; set; } // Admin, Customer, Merchant

        public bool IsActive { get; set; } = true;

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        public DateTime? UpdatedAt { get; set; }

        public string Status { get; set; }

        // Navigation Properties
        public virtual Wallet? Wallet { get; set; }
        public virtual Merchant? Merchant { get; set; }
        public virtual ICollection<SupportTicket> SupportTickets { get; set; } = new List<SupportTicket>();
        public virtual ICollection<VirtualCard> VirtualCards { get; set; } = new List<VirtualCard>();
    }
}

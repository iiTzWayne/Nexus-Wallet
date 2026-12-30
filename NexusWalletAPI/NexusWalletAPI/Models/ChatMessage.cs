using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class ChatMessage
    {
        [Key]
        public int MessageID { get; set; }

        [Required]
        public int TicketID { get; set; }

        [Required]
        public int SenderID { get; set; }

        [Required]
        public string Message { get; set; }

        public bool IsAutoReply { get; set; } = false;

        public DateTime Timestamp { get; set; } = DateTime.UtcNow;

        // Navigation Properties
        [ForeignKey("TicketID")]
        public virtual SupportTicket SupportTicket { get; set; }

        [ForeignKey("SenderID")]
        public virtual User Sender { get; set; }
    }
}

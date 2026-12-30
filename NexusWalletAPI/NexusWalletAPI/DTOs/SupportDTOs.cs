using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.DTOs
{
    public class CreateSupportTicketRequest
    {
        [Required]
        public string Subject { get; set; }

        [Required]
        public string Message { get; set; }
    }

    public class SendChatMessageRequest
    {
        [Required]
        public string Message { get; set; }
    }

    public class ChatMessageResponse
    {
        public int MessageID { get; set; }
        public string SenderName { get; set; }
        public string Message { get; set; }
        public bool IsAutoReply { get; set; }
        public DateTime Timestamp { get; set; }
    }

    public class SupportTicketResponse
    {
        public int TicketID { get; set; }
        public string UserName { get; set; }
        public string Subject { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
        public List<ChatMessageResponse> Messages { get; set; }
    }

    public class AdminSendMessageRequest
    {
        [Required]
        public int SenderID { get; set; }

        [Required]
        public string Message { get; set; }
    }
}

using NexusWalletAPI.DTOs;

namespace NexusWalletAPI.Services
{
    public interface ISupportService
    {
        Task<SupportTicketResponse> CreateTicket(int userId, CreateSupportTicketRequest request);
        Task<List<SupportTicketResponse>> GetUserTickets(int userId);
        Task<SupportTicketResponse> GetTicketById(int ticketId, int userId);
        Task<ChatMessageResponse> SendMessage(int ticketId, int userId, string message);
        Task<ChatMessageResponse> SendAutoReply(int ticketId, int userId, string message);
        Task<List<SupportTicketResponse>> GetAllTickets(); // Admin
        Task<SupportTicketResponse> AssignTicket(int ticketId, int agentId); // Admin
        Task<SupportTicketResponse> CloseTicket(int ticketId); // Admin
        Task<SupportTicketResponse> GetTicketById(int ticketId); // Admin
    }
}

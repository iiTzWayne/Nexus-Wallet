using NexusWalletAPI.Data;
using NexusWalletAPI.DTOs;
using NexusWalletAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace NexusWalletAPI.Services
{
    public class SupportService : ISupportService
    {
        private readonly AppDbContext _context;

        public SupportService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<SupportTicketResponse> CreateTicket(int userId, CreateSupportTicketRequest request)
        {
            var user = await _context.Users.FindAsync(userId);
            if (user == null)
                throw new Exception("User not found");

            var ticket = new SupportTicket
            {
                UserID = userId,
                Subject = request.Subject,
                InitialMessage = request.Message,
                Status = "Open",
                CreatedAt = DateTime.UtcNow
            };

            var autoReply = GetAutoReply(request.Message);
            if (autoReply != null)
                ticket.IsAutoReply = true;

            _context.SupportTickets.Add(ticket);
            await _context.SaveChangesAsync();

            var initialMessage = new ChatMessage
            {
                TicketID = ticket.TicketID,
                SenderID = userId,
                Message = request.Message,
                IsAutoReply = false,
                Timestamp = DateTime.UtcNow
            };
            _context.ChatMessages.Add(initialMessage);

            if (autoReply != null)
            {
                var autoReplyMessage = new ChatMessage
                {
                    TicketID = ticket.TicketID,
                    SenderID = userId,
                    Message = autoReply,
                    IsAutoReply = true,
                    Timestamp = DateTime.UtcNow.AddSeconds(1)
                };
                _context.ChatMessages.Add(autoReplyMessage);
            }

            await _context.SaveChangesAsync();
            return await GetTicketById(ticket.TicketID, userId);
        }

        public async Task<List<SupportTicketResponse>> GetUserTickets(int userId)
        {
            var tickets = await _context.SupportTickets
                .Include(t => t.User)
                .Include(t => t.ChatMessages).ThenInclude(m => m.Sender)
                .Where(t => t.UserID == userId)
                .OrderByDescending(t => t.CreatedAt)
                .ToListAsync();

            return tickets.Select(t => MapToResponse(t)).ToList();
        }

        public async Task<SupportTicketResponse> GetTicketById(int ticketId, int userId)
        {
            var ticket = await _context.SupportTickets
                .Include(t => t.User)
                .Include(t => t.ChatMessages).ThenInclude(m => m.Sender)
                .FirstOrDefaultAsync(t => t.TicketID == ticketId && t.UserID == userId);

            if (ticket == null) throw new Exception("Ticket not found");
            return MapToResponse(ticket);
        }

        public async Task<SupportTicketResponse> GetTicketById(int ticketId)
        {
            var ticket = await _context.SupportTickets
                .Include(t => t.User)
                .Include(t => t.ChatMessages).ThenInclude(m => m.Sender)
                .FirstOrDefaultAsync(t => t.TicketID == ticketId);

            if (ticket == null) throw new Exception("Ticket not found");
            return MapToResponse(ticket);
        }

        private SupportTicketResponse MapToResponse(SupportTicket ticket)
        {
            return new SupportTicketResponse
            {
                TicketID = ticket.TicketID,
                UserName = ticket.User != null ? ticket.User.Username : "Unknown",
                Subject = ticket.Subject,
                Status = ticket.Status,
                CreatedAt = ticket.CreatedAt,
                Messages = ticket.ChatMessages.Select(m => new ChatMessageResponse
                {
                    MessageID = m.MessageID,
                    SenderName = m.IsAutoReply ? "[BOT]" : (m.Sender != null && m.Sender.Role == "Admin" ? "[AGENT]" : (m.Sender != null ? m.Sender.Username : "Unknown")),
                    Message = m.Message,
                    IsAutoReply = m.IsAutoReply,
                    Timestamp = m.Timestamp
                }).OrderBy(m => m.Timestamp).ToList()
            };
        }

        public async Task<ChatMessageResponse> SendMessage(int ticketId, int userId, string message)
        {
            var sender = await _context.Users.FindAsync(userId);
            if (sender == null) throw new Exception("User not found");

            SupportTicket? ticket;
            if (sender.Role == "Admin")
                ticket = await _context.SupportTickets.Include(t => t.ChatMessages).FirstOrDefaultAsync(t => t.TicketID == ticketId);
            else
                ticket = await _context.SupportTickets.Include(t => t.ChatMessages).FirstOrDefaultAsync(t => t.TicketID == ticketId && t.UserID == userId);

            if (ticket == null) throw new Exception("Ticket not found");
            if (ticket.Status == "Closed") throw new Exception("Cannot send message to closed ticket");

            var chatMessage = new ChatMessage
            {
                TicketID = ticketId,
                SenderID = userId,
                Message = message,
                IsAutoReply = false,
                Timestamp = DateTime.UtcNow
            };
            _context.ChatMessages.Add(chatMessage);

            ticket.Status = "InProgress";
            ticket.UpdatedAt = DateTime.UtcNow;
            await _context.SaveChangesAsync();

            return new ChatMessageResponse
            {
                MessageID = chatMessage.MessageID,
                SenderName = sender?.Username ?? "Unknown",
                Message = chatMessage.Message,
                IsAutoReply = false,
                Timestamp = chatMessage.Timestamp
            };
        }

        public async Task<ChatMessageResponse> SendAutoReply(int ticketId, int userId, string message)
        {
            var ticket = await _context.SupportTickets.FindAsync(ticketId);
            if (ticket == null) throw new Exception("Ticket not found");

            var chatMessage = new ChatMessage
            {
                TicketID = ticketId,
                SenderID = userId,
                Message = message,
                IsAutoReply = true,
                Timestamp = DateTime.UtcNow
            };
            _context.ChatMessages.Add(chatMessage);
            await _context.SaveChangesAsync();

            return new ChatMessageResponse
            {
                MessageID = chatMessage.MessageID,
                SenderName = "[BOT]",
                Message = chatMessage.Message,
                IsAutoReply = true,
                Timestamp = chatMessage.Timestamp
            };
        }

        public async Task<List<SupportTicketResponse>> GetAllTickets()
        {
            var tickets = await _context.SupportTickets
                .Include(t => t.User)
                .Include(t => t.ChatMessages).ThenInclude(m => m.Sender)
                .OrderByDescending(t => t.CreatedAt)
                .ToListAsync();

            return tickets.Select(t => new SupportTicketResponse
            {
                TicketID = t.TicketID,
                UserName = t.User != null ? t.User.Username : "Unknown",
                Subject = t.User != null ? $"[{t.User.Username}] {t.Subject}" : $"[Unknown] {t.Subject}",
                Status = t.Status,
                CreatedAt = t.CreatedAt,
                Messages = t.ChatMessages.Select(m => new ChatMessageResponse
                {
                    MessageID = m.MessageID,
                    SenderName = m.IsAutoReply ? "[BOT]" : (m.Sender.Role == "Admin" ? "[AGENT]" : m.Sender.Username),
                    Message = m.Message,
                    IsAutoReply = m.IsAutoReply,
                    Timestamp = m.Timestamp
                }).OrderBy(m => m.Timestamp).ToList()
            }).ToList();
        }

        public async Task<SupportTicketResponse> AssignTicket(int ticketId, int agentId)
        {
            var ticket = await _context.SupportTickets.Include(t => t.User).Include(t => t.ChatMessages).ThenInclude(m => m.Sender).FirstOrDefaultAsync(t => t.TicketID == ticketId);
            if (ticket == null) throw new Exception("Ticket not found");

            var agent = await _context.Users.FindAsync(agentId);
            if (agent == null || agent.Role != "Admin") throw new Exception("Invalid agent");

            ticket.AssignedAgentID = agentId;
            ticket.Status = "InProgress";
            ticket.UpdatedAt = DateTime.UtcNow;
            await _context.SaveChangesAsync();

            return MapToAdminResponse(ticket);
        }

        public async Task<SupportTicketResponse> CloseTicket(int ticketId)
        {
            var ticket = await _context.SupportTickets.Include(t => t.User).Include(t => t.ChatMessages).ThenInclude(m => m.Sender).FirstOrDefaultAsync(t => t.TicketID == ticketId);
            if (ticket == null) throw new Exception("Ticket not found");

            ticket.Status = "Closed";
            ticket.UpdatedAt = DateTime.UtcNow;
            await _context.SaveChangesAsync();

            return MapToAdminResponse(ticket);
        }

        private SupportTicketResponse MapToAdminResponse(SupportTicket ticket)
        {
            return new SupportTicketResponse
            {
                TicketID = ticket.TicketID,
                UserName = ticket.User != null ? ticket.User.Username : "Unknown",
                Subject = ticket.User != null ? $"[{ticket.User.Username}] {ticket.Subject}" : $"[Unknown] {ticket.Subject}",
                Status = ticket.Status,
                CreatedAt = ticket.CreatedAt,
                Messages = ticket.ChatMessages.Select(m => new ChatMessageResponse
                {
                    MessageID = m.MessageID,
                    SenderName = m.IsAutoReply ? "[BOT]" : (m.Sender.Role == "Admin" ? "[AGENT]" : m.Sender.Username),
                    Message = m.Message,
                    IsAutoReply = m.IsAutoReply,
                    Timestamp = m.Timestamp
                }).OrderBy(m => m.Timestamp).ToList()
            };
        }

        private string? GetAutoReply(string message)
        {
            message = message.ToLower();
            if (message.Contains("balance") || message.Contains("check balance"))
                return "To check your balance, go to your wallet dashboard in the app.";
            if (message.Contains("top up") || message.Contains("topup") || message.Contains("add money"))
                return "To top up your wallet, click on the 'Top Up' button in your wallet dashboard.";
            if (message.Contains("send money") || message.Contains("transfer"))
                return "To send money, click on 'Send Money', enter the recipient's details and confirm.";
            if (message.Contains("payment code") || message.Contains("merchant"))
                return "To pay using a payment code, click on 'Pay Merchant' and enter the 4-digit code.";
            if (message.Contains("limit") || message.Contains("spending limit"))
                return "To set your spending limit, go to Settings > Spending Limit.";
            if (message.Contains("forgot password") || message.Contains("reset password"))
                return "To reset your password, click on 'Forgot Password' on the login page.";
            if (message.Contains("account") && message.Contains("inactive"))
                return "If your account is inactive, please contact our support team for assistance.";
            if (message.Contains("transaction") && message.Contains("history"))
                return "To view transaction history, go to your wallet dashboard and click 'Transaction History'.";
            return null;
        }
    }
}

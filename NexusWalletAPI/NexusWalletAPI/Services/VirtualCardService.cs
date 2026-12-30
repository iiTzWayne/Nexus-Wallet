using Microsoft.EntityFrameworkCore;
using NexusWalletAPI.Data;
using NexusWalletAPI.DTOs;
using NexusWalletAPI.Models;

namespace NexusWalletAPI.Services
{
    public class VirtualCardService : IVirtualCardService
    {
        private readonly AppDbContext _context;

        public VirtualCardService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<List<VirtualCardResponse>> GetCards(int userId)
        {
            var cards = await _context.VirtualCards
                .Where(c => c.UserID == userId)
                .OrderByDescending(c => c.CreatedAt)
                .ToListAsync();

            return cards.Select(MapToResponse).ToList();
        }

        public async Task<VirtualCardResponse> CreateCard(int userId, CreateVirtualCardRequest request)
        {
            // Optional: Limit number of cards per user
            var userCardCount = await _context.VirtualCards.CountAsync(c => c.UserID == userId);
            if (userCardCount >= 3)
            {
                throw new Exception("Maximum limit of 3 virtual cards reached.");
            }

            var card = new VirtualCard
            {
                UserID = userId,
                CardNumber = request.CardNumber,
                CardHolder = request.CardHolder,
                CardType = request.CardType,
                ExpiryDate = request.ExpiryDate,
                CVV = request.CVV,
                Status = "Active",
                DailyLimit = 5000m, // Default limit
                ColorClass = request.ColorClass,
                IsFrozen = false,
                CreatedAt = DateTime.UtcNow
            };

            _context.VirtualCards.Add(card);
            await _context.SaveChangesAsync();

            return MapToResponse(card);
        }

        public async Task<VirtualCardResponse> EditCard(int userId, int cardId, EditVirtualCardRequest request)
        {
            var card = await _context.VirtualCards.FirstOrDefaultAsync(c => c.UserID == userId && c.VirtualCardID == cardId);
            if (card == null)
            {
                throw new Exception("Card not found.");
            }

            card.CardNumber = request.CardNumber;
            card.CardHolder = request.CardHolder;
            card.CardType = request.CardType;
            card.ExpiryDate = request.ExpiryDate;
            card.CVV = request.CVV;
            card.ColorClass = request.ColorClass;

            await _context.SaveChangesAsync();

            return MapToResponse(card);
        }

        public async Task<bool> DeleteCard(int userId, int cardId)
        {
            var card = await _context.VirtualCards.FirstOrDefaultAsync(c => c.UserID == userId && c.VirtualCardID == cardId);
            if (card == null)
            {
                return false;
            }

            _context.VirtualCards.Remove(card);
            await _context.SaveChangesAsync();
            return true;
        }

        public async Task<VirtualCardResponse> ToggleFreezeCard(int userId, int cardId)
        {
            var card = await _context.VirtualCards.FirstOrDefaultAsync(c => c.UserID == userId && c.VirtualCardID == cardId);
            if (card == null)
            {
                throw new Exception("Card not found.");
            }

            card.IsFrozen = !card.IsFrozen;
            card.Status = card.IsFrozen ? "Frozen" : "Active";

            await _context.SaveChangesAsync();

            return MapToResponse(card);
        }

        public async Task<VirtualCardResponse> UpdateCardLimit(int userId, int cardId, decimal newLimit)
        {
            var card = await _context.VirtualCards.FirstOrDefaultAsync(c => c.UserID == userId && c.VirtualCardID == cardId);
            if (card == null)
            {
                throw new Exception("Card not found.");
            }

            if (newLimit < 0)
            {
                throw new Exception("Limit cannot be negative.");
            }

            card.DailyLimit = newLimit;

            await _context.SaveChangesAsync();

            return MapToResponse(card);
        }

        private VirtualCardResponse MapToResponse(VirtualCard card)
        {
            return new VirtualCardResponse
            {
                VirtualCardID = card.VirtualCardID,
                CardNumber = card.CardNumber,
                CardHolder = card.CardHolder,
                CardType = card.CardType,
                ExpiryDate = card.ExpiryDate,
                CVV = card.CVV,
                Status = card.Status,
                DailyLimit = card.DailyLimit,
                ColorClass = card.ColorClass,
                IsFrozen = card.IsFrozen,
                CreatedAt = card.CreatedAt
            };
        }
    }
}

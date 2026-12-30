using NexusWalletAPI.Data;
using NexusWalletAPI.DTOs;
using NexusWalletAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace NexusWalletAPI.Services
{
    public class WalletService : IWalletService
    {
        private readonly AppDbContext _context;

        public WalletService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<WalletBalanceResponse> GetBalance(int userId)
        {
            var wallet = await _context.Wallets.Include(w => w.User).FirstOrDefaultAsync(w => w.UserID == userId);

            if (wallet == null)
                throw new Exception("Wallet not found");

            return new WalletBalanceResponse
            {
                Balance = wallet.Balance,
                Currency = wallet.Currency,
                SpendingLimit = wallet.SpendingLimit,
                PhoneNumber = wallet.User?.PhoneNumber
            };
        }

        public async Task<WalletBalanceResponse> TopUp(int userId, decimal amount)
        {
            if (amount <= 0)
                throw new Exception("Amount must be greater than zero");

            var wallet = await _context.Wallets.Include(w => w.User).FirstOrDefaultAsync(w => w.UserID == userId);

            if (wallet == null)
                throw new Exception("Wallet not found");

            var hasFrozenCard = await _context.VirtualCards.AnyAsync(c => c.UserID == userId && c.IsFrozen);
            if (hasFrozenCard)
                throw new Exception("Cannot top up money while a virtual card is frozen");

            wallet.Balance += amount;
            wallet.UpdatedAt = DateTime.UtcNow;

            // Create transaction record
            var transaction = new Transaction
            {
                ReceiverWalletID = wallet.WalletID,
                Amount = amount,
                TransactionType = "TopUp",
                Status = "Completed",
                Description = "Wallet top-up",
                Timestamp = DateTime.UtcNow
            };

            _context.Transactions.Add(transaction);
            await _context.SaveChangesAsync();

            return new WalletBalanceResponse
            {
                Balance = wallet.Balance,
                Currency = wallet.Currency,
                SpendingLimit = wallet.SpendingLimit,
                PhoneNumber = wallet.User?.PhoneNumber
            };
        }

        public async Task<TransactionHistoryResponse> SendMoney(int userId, SendMoneyRequest request)
        {
            if (request.Amount <= 0)
                throw new Exception("Amount must be greater than zero");

            var senderWallet = await _context.Wallets
                .Include(w => w.User)
                .FirstOrDefaultAsync(w => w.UserID == userId);

            if (senderWallet == null)
                throw new Exception("Sender wallet not found");

            var hasFrozenCard = await _context.VirtualCards.AnyAsync(c => c.UserID == userId && c.IsFrozen);
            if (hasFrozenCard)
                throw new Exception("Cannot send money while a virtual card is frozen");

            // Check balance
            if (senderWallet.Balance < request.Amount)
                throw new Exception("Insufficient balance");

            // Check spending limit
            if (senderWallet.SpendingLimit.HasValue && request.Amount > senderWallet.SpendingLimit.Value)
                throw new Exception($"Amount exceeds spending limit of {senderWallet.SpendingLimit}");

            // Find receiver
            var receiver = await _context.Users
                .Include(u => u.Wallet)
                .FirstOrDefaultAsync(u =>
                    u.Username == request.RecipientIdentifier ||
                    u.Email == request.RecipientIdentifier ||
                    u.PhoneNumber == request.RecipientIdentifier);

            if (receiver == null || receiver.Wallet == null)
                throw new Exception("Recipient not found");

            if (!receiver.IsActive)
                throw new Exception("Recipient account is inactive");

            if (receiver.UserID == userId)
                throw new Exception("Cannot send money to yourself");

            // Perform transfer
            senderWallet.Balance -= request.Amount;
            senderWallet.UpdatedAt = DateTime.UtcNow;
            receiver.Wallet.Balance += request.Amount;
            receiver.Wallet.UpdatedAt = DateTime.UtcNow;

            // Create transaction record
            var transaction = new Transaction
            {
                SenderWalletID = senderWallet.WalletID,
                ReceiverWalletID = receiver.Wallet.WalletID,
                Amount = request.Amount,
                TransactionType = "Send",
                Status = "Completed",
                Description = request.Description ?? $"Money sent to {receiver.Username}",
                Timestamp = DateTime.UtcNow
            };

            _context.Transactions.Add(transaction);
            await _context.SaveChangesAsync();

            return new TransactionHistoryResponse
            {
                TransactionID = transaction.TransactionID,
                Type = "Send",
                Amount = request.Amount,
                Status = "Completed",
                Description = transaction.Description,
                Timestamp = transaction.Timestamp,
                OtherParty = receiver.Username
            };
        }

        public async Task<WalletBalanceResponse> SetSpendingLimit(int userId, decimal limit)
        {
            if (limit < 0)
                throw new Exception("Spending limit cannot be negative");

            var wallet = await _context.Wallets.Include(w => w.User).FirstOrDefaultAsync(w => w.UserID == userId);

            if (wallet == null)
                throw new Exception("Wallet not found");

            wallet.SpendingLimit = limit;
            wallet.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return new WalletBalanceResponse
            {
                Balance = wallet.Balance,
                Currency = wallet.Currency,
                SpendingLimit = wallet.SpendingLimit,
                PhoneNumber = wallet.User?.PhoneNumber
            };
        }

        public async Task<ConvertCurrencyResponse> ConvertCurrency(int userId, string toCurrency)
        {
            var wallet = await _context.Wallets.FirstOrDefaultAsync(w => w.UserID == userId);

            if (wallet == null)
                throw new Exception("Wallet not found");

            if (wallet.Currency == toCurrency)
            {
                return new ConvertCurrencyResponse
                {
                    OriginalBalance = wallet.Balance,
                    OriginalCurrency = wallet.Currency,
                    ConvertedBalance = wallet.Balance,
                    ConvertedCurrency = toCurrency,
                    ExchangeRate = 1
                };
            }

            var rate = await _context.CurrencyRates
                .FirstOrDefaultAsync(cr => cr.FromCurrency == wallet.Currency && cr.ToCurrency == toCurrency);

            if (rate == null)
                throw new Exception($"Currency conversion rate not available for {wallet.Currency} to {toCurrency}");

            var convertedAmount = wallet.Balance * rate.Rate;

            return new ConvertCurrencyResponse
            {
                OriginalBalance = wallet.Balance,
                OriginalCurrency = wallet.Currency,
                ConvertedBalance = convertedAmount,
                ConvertedCurrency = toCurrency,
                ExchangeRate = rate.Rate
            };
        }

        public async Task<List<TransactionHistoryResponse>> GetTransactionHistory(int userId)
        {
            var wallet = await _context.Wallets.FirstOrDefaultAsync(w => w.UserID == userId);

            if (wallet == null)
                throw new Exception("Wallet not found");

            var transactions = await _context.Transactions
                .Include(t => t.SenderWallet).ThenInclude(w => w.User)
                .Include(t => t.ReceiverWallet).ThenInclude(w => w.User)
                .Where(t => t.SenderWalletID == wallet.WalletID || t.ReceiverWalletID == wallet.WalletID)
                .OrderByDescending(t => t.Timestamp)
                .Select(t => new TransactionHistoryResponse
                {
                    TransactionID = t.TransactionID,
                    Type = (t.TransactionType == "TopUp" || t.TransactionType == "Payment")
                        ? t.TransactionType
                        : (t.SenderWalletID == wallet.WalletID ? "Send" : "Receive"),
                    Amount = t.Amount,
                    Status = t.Status,
                    Description = t.Description,
                    Timestamp = t.Timestamp,
                    OtherParty = t.SenderWalletID == wallet.WalletID
                        ? (t.ReceiverWallet != null ? t.ReceiverWallet.User.Username : "N/A")
                        : (t.SenderWallet != null ? t.SenderWallet.User.Username : "Top Up")
                })
                .ToListAsync();

            return transactions;
        }
    }
}

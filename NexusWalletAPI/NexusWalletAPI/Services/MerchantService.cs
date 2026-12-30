using NexusWalletAPI.Data;
using NexusWalletAPI.DTOs;
using NexusWalletAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace NexusWalletAPI.Services
{
    public class MerchantService : IMerchantService
    {
        private readonly AppDbContext _context;

        public MerchantService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<PaymentCodeResponse> CreatePaymentCode(int userId, CreatePaymentCodeRequest request)
        {
            var merchant = await _context.Merchants.FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null)
                throw new Exception("Merchant profile not found");

            if (!merchant.IsActive)
                throw new Exception("Merchant account is inactive");

            // Use custom code if provided, otherwise auto-generate
            string code;
            if (!string.IsNullOrEmpty(request.CustomCode))
            {
                // Check if custom code is already in use
                var existsActive = await _context.PaymentCodes.AnyAsync(pc => pc.Code == request.CustomCode && pc.IsActive);
                if (existsActive)
                    throw new Exception($"Payment code '{request.CustomCode}' is already in use. Please choose a different code.");
                code = request.CustomCode;
            }
            else
            {
                // Auto-generate random 4-digit code
                bool isUnique;
                do
                {
                    code = new Random().Next(1000, 9999).ToString();
                    isUnique = !await _context.PaymentCodes.AnyAsync(pc => pc.Code == code && pc.IsActive);
                } while (!isUnique);
            }

            var paymentCode = new PaymentCode
            {
                MerchantID = merchant.MerchantID,
                Code = code,
                Amount = request.Amount,
                Description = request.Description,
                IsActive = true,
                Status = "ACTIVE",
                IsOneTimeUse = request.IsOneTimeUse,
                IsUsed = false,
                CreatedAt = DateTime.UtcNow,
                ExpiresAt = request.ExpiryMinutes.HasValue
                    ? DateTime.UtcNow.AddMinutes(request.ExpiryMinutes.Value)
                    : null
            };

            _context.PaymentCodes.Add(paymentCode);
            await _context.SaveChangesAsync();

            return new PaymentCodeResponse
            {
                PaymentCodeID = paymentCode.PaymentCodeID,
                Code = paymentCode.Code,
                Amount = paymentCode.Amount,
                Description = paymentCode.Description,
                IsActive = paymentCode.IsActive,
                IsUsed = paymentCode.IsUsed,
                Status = paymentCode.Status,
                CreatedAt = paymentCode.CreatedAt,
                ExpiresAt = paymentCode.ExpiresAt
            };
        }

        public async Task<List<PaymentCodeResponse>> GetPaymentCodes(int userId)
        {
            var merchant = await _context.Merchants.FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null)
                throw new Exception("Merchant profile not found");

            var paymentCodes = await _context.PaymentCodes
                .Where(pc => pc.MerchantID == merchant.MerchantID)
                .OrderByDescending(pc => pc.CreatedAt)
                .Select(pc => new PaymentCodeResponse
                {
                    PaymentCodeID = pc.PaymentCodeID,
                    Code = pc.Code,
                    Amount = pc.Amount,
                    Description = pc.Description,
                    IsActive = pc.IsActive,
                    IsUsed = pc.IsUsed,
                    Status = pc.Status,
                    CreatedAt = pc.CreatedAt,
                    ExpiresAt = pc.ExpiresAt
                })
                .ToListAsync();

            return paymentCodes;
        }

        public async Task<TransactionHistoryResponse> ProcessPayment(int userId, string paymentCode)
        {
            // Find payment code
            var code = await _context.PaymentCodes
                .Include(pc => pc.Merchant).ThenInclude(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(pc => pc.Code == paymentCode && pc.IsActive);

            if (code == null)
                throw new Exception("Invalid payment code");

            if (code.ExpiresAt.HasValue && code.ExpiresAt.Value < DateTime.UtcNow)
                throw new Exception("Payment code has expired");

            if (code.IsOneTimeUse && code.IsUsed)
                throw new Exception("Payment code has already been used");

            // Get customer wallet
            var customerWallet = await _context.Wallets.FirstOrDefaultAsync(w => w.UserID == userId);

            if (customerWallet == null)
                throw new Exception("Customer wallet not found");

            // Check balance
            if (customerWallet.Balance < code.Amount)
                throw new Exception("Insufficient balance");

            // Check spending limit
            if (customerWallet.SpendingLimit.HasValue && code.Amount > customerWallet.SpendingLimit.Value)
                throw new Exception($"Amount exceeds spending limit of {customerWallet.SpendingLimit}");

            var merchantWallet = code.Merchant.User.Wallet;
            if (merchantWallet == null)
                throw new Exception("Merchant wallet not found");

            // Perform payment
            customerWallet.Balance -= code.Amount;
            customerWallet.UpdatedAt = DateTime.UtcNow;

            merchantWallet.Balance += code.Amount;
            merchantWallet.UpdatedAt = DateTime.UtcNow;

            // Always mark code as used
            code.IsUsed = true;
            code.Status = "USED";

            // Deactivate one-time-use codes
            if (code.IsOneTimeUse)
            {
                code.IsActive = false;
            }

            // Create transaction record
            var transaction = new Transaction
            {
                SenderWalletID = customerWallet.WalletID,
                ReceiverWalletID = merchantWallet.WalletID,
                Amount = code.Amount,
                TransactionType = "Payment",
                Status = "Completed",
                Description = $"Payment to {code.Merchant.BusinessName} - {code.Description}",
                Timestamp = DateTime.UtcNow
            };

            _context.Transactions.Add(transaction);
            await _context.SaveChangesAsync();

            return new TransactionHistoryResponse
            {
                TransactionID = transaction.TransactionID,
                Type = "Payment",
                Amount = code.Amount,
                Status = "Completed",
                Description = transaction.Description,
                Timestamp = transaction.Timestamp,
                OtherParty = code.Merchant.BusinessName
            };
        }

        public async Task<List<TransactionHistoryResponse>> GetMerchantTransactions(int userId)
        {
            var merchant = await _context.Merchants
                .Include(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null || merchant.User.Wallet == null)
                throw new Exception("Merchant wallet not found");

            var transactions = await _context.Transactions
                .Include(t => t.SenderWallet).ThenInclude(w => w.User)
                .Include(t => t.ReceiverWallet).ThenInclude(w => w.User)
                .Where(t => t.ReceiverWalletID == merchant.User.Wallet.WalletID || t.SenderWalletID == merchant.User.Wallet.WalletID)
                .OrderByDescending(t => t.Timestamp)
                .Select(t => new TransactionHistoryResponse
                {
                    TransactionID = t.TransactionID,
                    Type = t.TransactionType,
                    Amount = t.Amount,
                    Status = t.Status,
                    Description = t.Description,
                    Timestamp = t.Timestamp,
                    OtherParty = t.TransactionType == "Payment"
                        ? (t.SenderWallet != null ? t.SenderWallet.User.Username : "Customer")
                        : (t.TransactionType == "Withdrawal" ? "Bank" : "System")
                })
                .ToListAsync();

            return transactions;
        }

        public async Task<PaymentCodeDetailsResponse> GetPaymentCodeDetails(string code)
        {
            var paymentCode = await _context.PaymentCodes
                .Include(pc => pc.Merchant)
                .FirstOrDefaultAsync(pc => pc.Code == code && pc.IsActive);

            if (paymentCode == null)
                throw new Exception("Payment code not found");

            if (paymentCode.ExpiresAt.HasValue && paymentCode.ExpiresAt.Value < DateTime.UtcNow)
                throw new Exception("Payment code has expired");

            if (paymentCode.IsOneTimeUse && paymentCode.IsUsed)
                throw new Exception("Payment code has already been used");

            return new PaymentCodeDetailsResponse
            {
                Code = paymentCode.Code,
                Amount = paymentCode.Amount,
                Description = paymentCode.Description,
                MerchantName = paymentCode.Merchant.BusinessName,
                MerchantId = paymentCode.Merchant.MerchantID.ToString(),
                ExpiresAt = paymentCode.ExpiresAt
            };
        }

        public async Task<MerchantProfileResponse> GetMerchantProfile(int userId)
        {
            var merchant = await _context.Merchants
                .Include(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null)
                throw new Exception("Merchant profile not found");

            return new MerchantProfileResponse
            {
                UserId = merchant.UserID,
                Username = merchant.User.Username,
                BusinessName = merchant.BusinessName,
                Email = merchant.User.Email,
                PhoneNumber = merchant.User.PhoneNumber,
                WalletBalance = merchant.User.Wallet?.Balance ?? 0,
                Status = merchant.User.Status,
                IsActive = merchant.IsActive,
                ProfileImageUrl = merchant.ProfileImageUrl,
                BusinessAddress = merchant.BusinessAddress,
                RegistrationNumber = merchant.RegistrationNumber,
                MerchantCategoryCode = merchant.MerchantCategoryCode,
                BusinessPhone = merchant.BusinessPhone
            };
        }

        public async Task<MerchantProfileResponse> UpdateMerchantProfile(int userId, UpdateMerchantProfileRequest request)
        {
            var merchant = await _context.Merchants
                .Include(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null)
                throw new Exception("Merchant profile not found");

            // Update user details
            if (!string.IsNullOrEmpty(request.BusinessPhone))
            {
                merchant.User.PhoneNumber = request.BusinessPhone;
            }

            // Update merchant details
            merchant.BusinessName = request.BusinessName;
            // Only save ProfileImageUrl if it's a valid data URI or URL
            if (!string.IsNullOrWhiteSpace(request.ProfileImageUrl) &&
                (request.ProfileImageUrl.StartsWith("data:image/") ||
                 request.ProfileImageUrl.StartsWith("http://") ||
                 request.ProfileImageUrl.StartsWith("https://")))
            {
                merchant.ProfileImageUrl = request.ProfileImageUrl;
            }
            else if (string.IsNullOrWhiteSpace(request.ProfileImageUrl))
            {
                // Don't clear the existing image — keep what's already in the DB
            }
            else
            {
                // Invalid format — clear it
                merchant.ProfileImageUrl = null;
            }
            merchant.BusinessAddress = request.BusinessAddress;
            merchant.BusinessPhone = request.BusinessPhone;
            merchant.UpdatedAt = DateTime.UtcNow;
            merchant.User.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return await GetMerchantProfile(userId);
        }

        public async Task<WalletBalanceResponse> GetMerchantBalance(int userId)
        {
            var merchant = await _context.Merchants
                .Include(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null || merchant.User.Wallet == null)
                throw new Exception("Merchant wallet not found");

            return new WalletBalanceResponse
            {
                Balance = merchant.User.Wallet.Balance,
                Currency = merchant.User.Wallet.Currency,
                SpendingLimit = merchant.User.Wallet.SpendingLimit
            };
        }

        public async Task<TransactionHistoryResponse> Withdraw(int userId, WithdrawRequest request)
        {
            if (request.Amount <= 0)
                throw new Exception("Amount must be greater than zero");

            var merchant = await _context.Merchants
                .Include(m => m.User).ThenInclude(u => u.Wallet)
                .FirstOrDefaultAsync(m => m.UserID == userId);

            if (merchant == null || merchant.User.Wallet == null)
                throw new Exception("Merchant wallet not found");

            if (!merchant.IsActive)
                throw new Exception("Merchant account is inactive");

            var wallet = merchant.User.Wallet;

            if (wallet.Balance < request.Amount)
                throw new Exception("Insufficient balance");

            // Deduct from wallet
            wallet.Balance -= request.Amount;
            wallet.UpdatedAt = DateTime.UtcNow;

            // Create withdrawal transaction record
            var transaction = new Transaction
            {
                SenderWalletID = wallet.WalletID,
                Amount = request.Amount,
                TransactionType = "Withdrawal",
                Status = "Completed",
                Description = $"Withdrawal to bank account {request.BankAccount}",
                Timestamp = DateTime.UtcNow
            };

            _context.Transactions.Add(transaction);
            await _context.SaveChangesAsync();

            return new TransactionHistoryResponse
            {
                TransactionID = transaction.TransactionID,
                Type = "Withdrawal",
                Amount = request.Amount,
                Status = "Completed",
                Description = transaction.Description,
                Timestamp = transaction.Timestamp,
                OtherParty = request.BankAccount
            };
        }
    }
}

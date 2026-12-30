using NexusWalletAPI.Data;
using NexusWalletAPI.DTOs;
using Microsoft.EntityFrameworkCore;

namespace NexusWalletAPI.Services
{
    public class AdminService : IAdminService
    {
        private readonly AppDbContext _context;

        public AdminService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<DashboardStatsResponse> GetDashboardStats()
        {
            var totalUsers = await _context.Users.CountAsync(u => u.Role.Trim() != "Admin");
            var totalCustomers = await _context.Users.CountAsync(u => u.Role.Trim() == "Customer");
            var activeUsers = await _context.Users.CountAsync(u => u.IsActive && u.Role.Trim() != "Admin");
            var activeCustomers = await _context.Users.CountAsync(u => u.Role.Trim() == "Customer" && u.IsActive);
            var inactiveUsers = totalUsers - activeUsers;

            var totalMerchants = await _context.Users.CountAsync(u => u.Role == "Merchant");
            var activeMerchants = await _context.Users.CountAsync(u => u.Role == "Merchant" && u.Status == "ACTIVE");
            var pendingMerchants = await _context.Users.CountAsync(u => u.Role == "Merchant" && u.Status == "PENDING");

            var totalTransactions = await _context.Transactions.CountAsync();
            var totalVolume = await _context.Transactions
                .Where(t => t.Status == "Completed")
                .SumAsync(t => t.Amount);

            var today = DateTime.UtcNow.Date;
            var todayTransactions = await _context.Transactions
                .CountAsync(t => t.Timestamp >= today);

            var todayVolume = await _context.Transactions
                .Where(t => t.Status == "Completed" && t.Timestamp >= today)
                .SumAsync(t => t.Amount);

            var openTickets = await _context.SupportTickets.CountAsync(t => t.Status == "Open");
            var totalPaymentCode = await _context.PaymentCodes.CountAsync();
            var totalUsedPaymentCode = await _context.PaymentCodes.CountAsync(p => p.IsUsed);

            return new DashboardStatsResponse
            {
                TotalUsers = totalUsers,
                TotalCustomers = totalCustomers,
                ActiveUsers = activeUsers,
                ActiveCustomers = activeCustomers,
                InactiveUsers = inactiveUsers,
                TotalMerchants = totalMerchants,
                ActiveMerchants = activeMerchants,
                PendingMerchants = pendingMerchants,
                TotalPaymentCode = totalPaymentCode,
                TotalUsedPaymentCode = totalUsedPaymentCode,
                TotalTransactionVolume = totalVolume,
                TodayTransactionVolume = todayVolume,
                TotalTransactions = totalTransactions,
                TodayTransactions = todayTransactions,
                OpenSupportTickets = openTickets
            };
        }

        public async Task<List<UserManagementResponse>> GetAllUsers()
        {
            var users = await _context.Users
                .Include(u => u.Wallet)
                .Where(u => u.Role.Trim() == "Customer")
                .OrderByDescending(u => u.CreatedAt)
                .Select(u => new UserManagementResponse
                {
                    UserID = u.UserID,
                    Username = u.Username,
                    Email = u.Email,
                    PhoneNumber = u.PhoneNumber,
                    Role = u.Role,
                    Status = u.Status,
                    IsActive = u.IsActive,
                    WalletBalance = u.Wallet != null ? u.Wallet.Balance : 0,
                    CreatedAt = u.CreatedAt
                })
                .ToListAsync();

            return users;
        }

        public async Task<UserManagementResponse> GetUserById(int userId)
        {
            var user = await _context.Users
                .Include(u => u.Wallet)
                .FirstOrDefaultAsync(u => u.UserID == userId);

            if (user == null)
                throw new Exception("User not found");

            return new UserManagementResponse
            {
                UserID = user.UserID,
                Username = user.Username,
                Email = user.Email,
                PhoneNumber = user.PhoneNumber,
                Role = user.Role,
                Status = user.Status,
                IsActive = user.IsActive,
                WalletBalance = user.Wallet?.Balance ?? 0,
                CreatedAt = user.CreatedAt
            };
        }

        public async Task<UserManagementResponse> ToggleUserStatus(int userId)
        {
            var user = await _context.Users
                .Include(u => u.Wallet)
                .FirstOrDefaultAsync(u => u.UserID == userId);

            if (user == null)
                throw new Exception("User not found");

            if (user.Role == "Admin")
                throw new Exception("Cannot modify admin user status");

            user.IsActive = !user.IsActive;
            user.Status = user.IsActive ? "ACTIVE" : "INACTIVE";
            user.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return new UserManagementResponse
            {
                UserID = user.UserID,
                Username = user.Username,
                Email = user.Email,
                PhoneNumber = user.PhoneNumber,
                Role = user.Role,
                IsActive = user.IsActive,
                WalletBalance = user.Wallet?.Balance ?? 0,
                CreatedAt = user.CreatedAt
            };
        }

        public async Task<UserTransactionHistoryResponse> GetUserTransactions(int userId)
        {
            var user = await _context.Users
                .Include(u => u.Wallet)
                .FirstOrDefaultAsync(u => u.UserID == userId);

            if (user == null)
                throw new Exception("User not found");

            if (user.Wallet == null)
                throw new Exception("User wallet not found");

            var transactions = await _context.Transactions
                .Include(t => t.SenderWallet).ThenInclude(w => w.User)
                .Include(t => t.ReceiverWallet).ThenInclude(w => w.User)
                .Where(t => t.SenderWalletID == user.Wallet.WalletID || t.ReceiverWalletID == user.Wallet.WalletID)
                .OrderByDescending(t => t.Timestamp)
                .Select(t => new TransactionHistoryResponse
                {
                    TransactionID = t.TransactionID,
                    Type = (t.TransactionType == "TopUp" || t.TransactionType == "Payment" || t.TransactionType == "Withdrawal")
                        ? t.TransactionType
                        : (t.SenderWalletID == user.Wallet.WalletID ? "Send" : "Receive"),
                    Amount = t.Amount,
                    Status = t.Status,
                    Description = t.Description,
                    Timestamp = t.Timestamp,
                    OtherParty = t.SenderWalletID == user.Wallet.WalletID
                        ? (t.ReceiverWallet != null ? t.ReceiverWallet.User.Username : "N/A")
                        : (t.SenderWallet != null ? t.SenderWallet.User.Username : "Top Up")
                })
                .ToListAsync();

            return new UserTransactionHistoryResponse
            {
                UserID = user.UserID,
                Username = user.Username,
                Transactions = transactions
            };
        }

        public async Task<List<UserManagementResponse>> GetAllMerchants()
        {
            var merchants = await _context.Users
                .Include(u => u.Wallet)
                .Include(u => u.Merchant)
                .Where(u => u.Role == "Merchant")
                .OrderByDescending(u => u.CreatedAt)
                .Select(u => new UserManagementResponse
                {
                    UserID = u.UserID,
                    Username = u.Username,
                    Email = u.Email,
                    PhoneNumber = u.PhoneNumber,
                    Role = u.Role,
                    IsActive = u.IsActive && (u.Merchant != null && u.Merchant.IsActive),
                    WalletBalance = u.Wallet != null ? u.Wallet.Balance : 0,
                    CreatedAt = u.CreatedAt,
                    TransactionCount = u.Wallet != null ? _context.Transactions.Count(t => t.SenderWalletID == u.Wallet.WalletID || t.ReceiverWalletID == u.Wallet.WalletID) : 0
                })
                .ToListAsync();

            return merchants;
        }

        public async Task<UserManagementResponse> ToggleMerchantStatus(int userId)
        {
            var user = await _context.Users
                .Include(u => u.Wallet)
                .Include(u => u.Merchant)
                .FirstOrDefaultAsync(u => u.UserID == userId && u.Role == "Merchant");

            if (user == null)
                throw new Exception("Merchant not found");

            if (user.Merchant == null)
            {
                // Self-heal: Create missing merchant profile
                user.Merchant = new Models.Merchant
                {
                    UserID = user.UserID,
                    BusinessName = user.Username,
                    BusinessDescription = "Restored Profile",
                    IsActive = true,
                    CreatedAt = DateTime.UtcNow
                };
                _context.Merchants.Add(user.Merchant);

                user.Status = "ACTIVE";
                user.IsActive = true;
            }
            else
            {
                // For PENDING Merchants: Force Activate instead of Toggle
                if (string.Equals(user.Status, "PENDING", StringComparison.OrdinalIgnoreCase))
                {
                    user.Merchant.IsActive = true;
                    user.Status = "ACTIVE";
                    user.IsActive = true;
                }
                else
                {
                    // Regular toggle
                    bool currentlyActive = user.Merchant.IsActive;

                    user.Merchant.IsActive = !currentlyActive;
                    user.Status = user.Merchant.IsActive ? "ACTIVE" : "INACTIVE";
                    user.IsActive = user.Merchant.IsActive;
                }
            }

            user.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return new UserManagementResponse
            {
                UserID = user.UserID,
                Username = user.Username,
                Email = user.Email,
                PhoneNumber = user.PhoneNumber,
                Role = user.Role,
                Status = user.Status,
                IsActive = user.IsActive && user.Merchant.IsActive,
                WalletBalance = user.Wallet?.Balance ?? 0,
                CreatedAt = user.CreatedAt
            };
        }

        public async Task<List<AdminTransactionResponse>> GetAllTransactions()
        {
            var transactions = await _context.Transactions
                .Include(t => t.SenderWallet).ThenInclude(w => w.User)
                .Include(t => t.ReceiverWallet).ThenInclude(w => w.User)
                .OrderByDescending(t => t.Timestamp)
                .Select(t => new AdminTransactionResponse
                {
                    TransactionID = t.TransactionID,
                    FromUserId = t.SenderWallet != null ? t.SenderWallet.UserID : (int?)null,
                    FromUsername = t.SenderWallet != null ? t.SenderWallet.User.Username : "System/TopUp",
                    ToUserId = t.ReceiverWallet != null ? t.ReceiverWallet.UserID : (int?)null,
                    ToUsername = t.ReceiverWallet != null ? t.ReceiverWallet.User.Username : "System",
                    Type = t.TransactionType,
                    Amount = t.Amount,
                    Status = t.Status,
                    Description = t.Description,
                    Timestamp = t.Timestamp
                })
                .ToListAsync();

            return transactions;
        }
    }
}

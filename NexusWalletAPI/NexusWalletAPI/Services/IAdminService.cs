using NexusWalletAPI.DTOs;

namespace NexusWalletAPI.Services
{
    public interface IAdminService
    {
        Task<DashboardStatsResponse> GetDashboardStats();
        Task<List<UserManagementResponse>> GetAllUsers();
        Task<UserManagementResponse> GetUserById(int userId);
        Task<UserManagementResponse> ToggleUserStatus(int userId);
        Task<UserTransactionHistoryResponse> GetUserTransactions(int userId);
        Task<List<UserManagementResponse>> GetAllMerchants();
        Task<UserManagementResponse> ToggleMerchantStatus(int userId);
        Task<List<AdminTransactionResponse>> GetAllTransactions();
    }
}

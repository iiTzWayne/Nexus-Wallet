namespace NexusWalletAPI.DTOs
{
    public class UserManagementResponse
    {
        public int UserID { get; set; }
        public string Username { get; set; }
        public string Email { get; set; }
        public string PhoneNumber { get; set; }
        public string Role { get; set; }
        public string Status { get; set; }
        public bool IsActive { get; set; }
        public decimal WalletBalance { get; set; }
        public DateTime CreatedAt { get; set; }
        public int TransactionCount { get; set; }
    }

    public class UserTransactionHistoryResponse
    {
        public int UserID { get; set; }
        public string Username { get; set; }
        public List<TransactionHistoryResponse> Transactions { get; set; }
    }

    public class DashboardStatsResponse
    {
        public int TotalUsers { get; set; }
        public int TotalCustomers { get; set; }
        public int ActiveUsers { get; set; }
        public int ActiveCustomers { get; set; }
        public int InactiveUsers { get; set; }
        public int TotalMerchants { get; set; }
        public int ActiveMerchants { get; set; }
        public int PendingMerchants { get; set; }
        public int TotalPaymentCode { get; set; }
        public int TotalUsedPaymentCode { get; set; }
        public decimal TotalTransactionVolume { get; set; }
        public decimal TodayTransactionVolume { get; set; }
        public int TotalTransactions { get; set; }
        public int TodayTransactions { get; set; }
        public int OpenSupportTickets { get; set; }
    }

    public class AdminTransactionResponse
    {
        public int TransactionID { get; set; }
        public int? FromUserId { get; set; }
        public string? FromUsername { get; set; }
        public int? ToUserId { get; set; }
        public string? ToUsername { get; set; }
        public string Type { get; set; }
        public decimal Amount { get; set; }
        public string Status { get; set; }
        public string? Description { get; set; }
        public DateTime Timestamp { get; set; }
    }
}

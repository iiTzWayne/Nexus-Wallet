using NexusWalletAPI.DTOs;

namespace NexusWalletAPI.Services
{
    public interface IMerchantService
    {
        Task<PaymentCodeResponse> CreatePaymentCode(int userId, CreatePaymentCodeRequest request);
        Task<List<PaymentCodeResponse>> GetPaymentCodes(int userId);
        Task<TransactionHistoryResponse> ProcessPayment(int userId, string paymentCode);
        Task<List<TransactionHistoryResponse>> GetMerchantTransactions(int userId);
        Task<PaymentCodeDetailsResponse> GetPaymentCodeDetails(string code);
        Task<MerchantProfileResponse> GetMerchantProfile(int userId);
        Task<MerchantProfileResponse> UpdateMerchantProfile(int userId, UpdateMerchantProfileRequest request);
        Task<WalletBalanceResponse> GetMerchantBalance(int userId);
        Task<TransactionHistoryResponse> Withdraw(int userId, WithdrawRequest request);
    }
}

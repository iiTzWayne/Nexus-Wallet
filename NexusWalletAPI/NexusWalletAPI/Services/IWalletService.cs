using NexusWalletAPI.DTOs;

namespace NexusWalletAPI.Services
{
    public interface IWalletService
    {
        Task<WalletBalanceResponse> GetBalance(int userId);
        Task<WalletBalanceResponse> TopUp(int userId, decimal amount);
        Task<TransactionHistoryResponse> SendMoney(int userId, SendMoneyRequest request);
        Task<WalletBalanceResponse> SetSpendingLimit(int userId, decimal limit);
        Task<ConvertCurrencyResponse> ConvertCurrency(int userId, string toCurrency);
        Task<List<TransactionHistoryResponse>> GetTransactionHistory(int userId);
    }
}

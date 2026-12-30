using System.ComponentModel.DataAnnotations;

namespace NexusWalletAPI.DTOs
{
    public class TopUpRequest
    {
        [Required]
        [Range(1, double.MaxValue)]
        public decimal Amount { get; set; }
    }

    public class SendMoneyRequest
    {
        [Required]
        public string RecipientIdentifier { get; set; } // Username, Email, or Phone

        [Required]
        [Range(0.01, double.MaxValue)]
        public decimal Amount { get; set; }

        public string? Description { get; set; }
    }

    public class SetSpendingLimitRequest
    {
        [Required]
        [Range(0, double.MaxValue)]
        public decimal Limit { get; set; }
    }

    public class WalletBalanceResponse
    {
        public decimal Balance { get; set; }
        public string Currency { get; set; }
        public decimal? SpendingLimit { get; set; }
        public string PhoneNumber { get; set; }
    }

    public class ConvertCurrencyRequest
    {
        [Required]
        public string ToCurrency { get; set; }
    }

    public class ConvertCurrencyResponse
    {
        public decimal OriginalBalance { get; set; }
        public string OriginalCurrency { get; set; }
        public decimal ConvertedBalance { get; set; }
        public string ConvertedCurrency { get; set; }
        public decimal ExchangeRate { get; set; }
    }
}

namespace NexusWalletAPI.DTOs
{
    public class TransactionHistoryResponse
    {
        public int TransactionID { get; set; }
        public string Type { get; set; }
        public decimal Amount { get; set; }
        public string Status { get; set; }
        public string? Description { get; set; }
        public DateTime Timestamp { get; set; }
        public string? OtherParty { get; set; }
    }
}

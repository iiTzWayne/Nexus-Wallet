using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NexusWalletAPI.Models
{
    public class CurrencyRate
    {
        [Key]
        public int CurrencyRateID { get; set; }

        [Required]
        [StringLength(10)]
        public string FromCurrency { get; set; }

        [Required]
        [StringLength(10)]
        public string ToCurrency { get; set; }

        [Required]
        [Column(TypeName = "decimal(18,6)")]
        public decimal Rate { get; set; }

        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
    }
}

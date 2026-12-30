using NexusWalletAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace NexusWalletAPI.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Wallet> Wallets { get; set; }
        public DbSet<Transaction> Transactions { get; set; }
        public DbSet<Merchant> Merchants { get; set; }
        public DbSet<PaymentCode> PaymentCodes { get; set; }
        public DbSet<SupportTicket> SupportTickets { get; set; }
        public DbSet<ChatMessage> ChatMessages { get; set; }
        public DbSet<CurrencyRate> CurrencyRates { get; set; }
        public DbSet<VirtualCard> VirtualCards { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Configure User - Wallet (One-to-One)
            modelBuilder.Entity<User>()
                .HasOne(u => u.Wallet)
                .WithOne(w => w.User)
                .HasForeignKey<Wallet>(w => w.UserID)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure User - VirtualCards (One-to-Many)
            modelBuilder.Entity<User>()
                .HasMany(u => u.VirtualCards)
                .WithOne(vc => vc.User)
                .HasForeignKey(vc => vc.UserID)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure User - Merchant (One-to-One)
            modelBuilder.Entity<User>()
                .HasOne(u => u.Merchant)
                .WithOne(m => m.User)
                .HasForeignKey<Merchant>(m => m.UserID)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure Transaction - Sender Wallet
            modelBuilder.Entity<Transaction>()
                .HasOne(t => t.SenderWallet)
                .WithMany(w => w.SentTransactions)
                .HasForeignKey(t => t.SenderWalletID)
                .OnDelete(DeleteBehavior.NoAction);

            // Configure Transaction - Receiver Wallet
            modelBuilder.Entity<Transaction>()
                .HasOne(t => t.ReceiverWallet)
                .WithMany(w => w.ReceivedTransactions)
                .HasForeignKey(t => t.ReceiverWalletID)
                .OnDelete(DeleteBehavior.NoAction);

            // Configure Merchant - PaymentCodes
            modelBuilder.Entity<Merchant>()
                .HasMany(m => m.PaymentCodes)
                .WithOne(pc => pc.Merchant)
                .HasForeignKey(pc => pc.MerchantID)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure SupportTicket - User (Creator)
            modelBuilder.Entity<SupportTicket>()
                .HasOne(st => st.User)
                .WithMany(u => u.SupportTickets)
                .HasForeignKey(st => st.UserID)
                .OnDelete(DeleteBehavior.Cascade);

            // Configure SupportTicket - ChatMessages
            modelBuilder.Entity<SupportTicket>()
                .HasMany(st => st.ChatMessages)
                .WithOne(cm => cm.SupportTicket)
                .HasForeignKey(cm => cm.TicketID)
                .OnDelete(DeleteBehavior.NoAction);

            // Configure ChatMessage - Sender
            modelBuilder.Entity<ChatMessage>()
                .HasOne(cm => cm.Sender)
                .WithMany()
                .HasForeignKey(cm => cm.SenderID)
                .OnDelete(DeleteBehavior.NoAction);

            // Configure SupportTicket - AssignedAgent (Self-referencing)
            modelBuilder.Entity<SupportTicket>()
                .HasOne(st => st.AssignedAgent)
                .WithMany()
                .HasForeignKey(st => st.AssignedAgentID)
                .OnDelete(DeleteBehavior.NoAction);

            // Seed Admin User (password: admin123, SHA256 hashed)
            modelBuilder.Entity<User>().HasData(
                new User
                {
                    UserID = 1,
                    Username = "admin",
                    Email = "admin@nexuswallet.com",
                    PasswordHash = "JAvlGPq9JyTdtvBO6x2llnRI1+gwIyPqCKAn3THIKk=", // SHA256 of "admin123" in Base64
                    PhoneNumber = "0123456789",
                    Role = "Admin",
                    IsActive = true,
                    Status = "ACTIVE",
                    CreatedAt = new DateTime(2024, 1, 1, 0, 0, 0, DateTimeKind.Utc)
                }
            );

            // Seed Currency Rates
            modelBuilder.Entity<CurrencyRate>().HasData(
                new CurrencyRate { CurrencyRateID = 1, FromCurrency = "MYR", ToCurrency = "USD", Rate = 0.22m },
                new CurrencyRate { CurrencyRateID = 2, FromCurrency = "MYR", ToCurrency = "EUR", Rate = 0.20m },
                new CurrencyRate { CurrencyRateID = 3, FromCurrency = "MYR", ToCurrency = "GBP", Rate = 0.17m },
                new CurrencyRate { CurrencyRateID = 4, FromCurrency = "MYR", ToCurrency = "SGD", Rate = 0.29m }
            );
        }
    }
}

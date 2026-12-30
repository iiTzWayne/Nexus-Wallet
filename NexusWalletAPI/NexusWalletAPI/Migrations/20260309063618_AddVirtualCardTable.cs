using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace NexusWalletAPI.Migrations
{
    /// <inheritdoc />
    public partial class AddVirtualCardTable : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "VirtualCards",
                columns: table => new
                {
                    VirtualCardID = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    UserID = table.Column<int>(type: "int", nullable: false),
                    CardNumber = table.Column<string>(type: "nvarchar(20)", maxLength: 20, nullable: false),
                    CardHolder = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    CardType = table.Column<string>(type: "nvarchar(20)", maxLength: 20, nullable: false),
                    ExpiryDate = table.Column<string>(type: "nvarchar(5)", maxLength: 5, nullable: false),
                    CVV = table.Column<string>(type: "nvarchar(4)", maxLength: 4, nullable: false),
                    Status = table.Column<string>(type: "nvarchar(20)", maxLength: 20, nullable: false),
                    DailyLimit = table.Column<decimal>(type: "decimal(18,2)", nullable: false),
                    ColorClass = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    IsFrozen = table.Column<bool>(type: "bit", nullable: false),
                    CreatedAt = table.Column<DateTime>(type: "datetime2", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_VirtualCards", x => x.VirtualCardID);
                    table.ForeignKey(
                        name: "FK_VirtualCards_Users_UserID",
                        column: x => x.UserID,
                        principalTable: "Users",
                        principalColumn: "UserID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 1,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 9, 6, 36, 18, 59, DateTimeKind.Utc).AddTicks(8224));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 2,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 9, 6, 36, 18, 59, DateTimeKind.Utc).AddTicks(8232));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 3,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 9, 6, 36, 18, 59, DateTimeKind.Utc).AddTicks(8233));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 4,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 9, 6, 36, 18, 59, DateTimeKind.Utc).AddTicks(8235));

            migrationBuilder.CreateIndex(
                name: "IX_VirtualCards_UserID",
                table: "VirtualCards",
                column: "UserID");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "VirtualCards");

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 1,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 2, 8, 6, 11, 306, DateTimeKind.Utc).AddTicks(3416));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 2,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 2, 8, 6, 11, 306, DateTimeKind.Utc).AddTicks(3428));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 3,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 2, 8, 6, 11, 306, DateTimeKind.Utc).AddTicks(3430));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 4,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 2, 8, 6, 11, 306, DateTimeKind.Utc).AddTicks(3431));
        }
    }
}

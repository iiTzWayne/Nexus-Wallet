using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace NexusWalletAPI.Migrations
{
    /// <inheritdoc />
    public partial class AddPaymentCodeStatus2 : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "Status",
                table: "PaymentCodes",
                type: "nvarchar(20)",
                maxLength: 20,
                nullable: false,
                defaultValue: "");

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 1,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 3, 47, 28, 268, DateTimeKind.Utc).AddTicks(3663));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 2,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 3, 47, 28, 268, DateTimeKind.Utc).AddTicks(3715));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 3,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 3, 47, 28, 268, DateTimeKind.Utc).AddTicks(3717));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 4,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 3, 47, 28, 268, DateTimeKind.Utc).AddTicks(3718));
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Status",
                table: "PaymentCodes");

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 1,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 2, 14, 1, 575, DateTimeKind.Utc).AddTicks(2260));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 2,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 2, 14, 1, 575, DateTimeKind.Utc).AddTicks(2268));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 3,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 2, 14, 1, 575, DateTimeKind.Utc).AddTicks(2269));

            migrationBuilder.UpdateData(
                table: "CurrencyRates",
                keyColumn: "CurrencyRateID",
                keyValue: 4,
                column: "UpdatedAt",
                value: new DateTime(2026, 3, 11, 2, 14, 1, 575, DateTimeKind.Utc).AddTicks(2270));
        }
    }
}

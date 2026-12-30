using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace NexusWalletAPI.Migrations
{
    /// <inheritdoc />
    public partial class AddMerchantProfileFields : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "BusinessAddress",
                table: "Merchants",
                type: "nvarchar(200)",
                maxLength: 200,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "BusinessPhone",
                table: "Merchants",
                type: "nvarchar(20)",
                maxLength: 20,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "MerchantCategoryCode",
                table: "Merchants",
                type: "nvarchar(10)",
                maxLength: 10,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "ProfileImageUrl",
                table: "Merchants",
                type: "nvarchar(500)",
                maxLength: 500,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "RegistrationNumber",
                table: "Merchants",
                type: "nvarchar(50)",
                maxLength: 50,
                nullable: true);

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

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "BusinessAddress",
                table: "Merchants");

            migrationBuilder.DropColumn(
                name: "BusinessPhone",
                table: "Merchants");

            migrationBuilder.DropColumn(
                name: "MerchantCategoryCode",
                table: "Merchants");

            migrationBuilder.DropColumn(
                name: "ProfileImageUrl",
                table: "Merchants");

            migrationBuilder.DropColumn(
                name: "RegistrationNumber",
                table: "Merchants");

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
        }
    }
}

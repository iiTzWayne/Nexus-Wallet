# Nexus Wallet

**Nexus Wallet** is a full-stack E-Wallet and Banking web application featuring Customer, Merchant, and Admin portals. It consists of a Java Jakarta Servlet/JSP web portal (`Nexus-Ewallet_BankingApp`) backed by an ASP.NET Core REST API (`NexusWalletAPI`).

## Architecture

| Component | Tech Stack | Role |
| :--- | :--- | :--- |
| **`Nexus-Ewallet_BankingApp`** | Java 21, Jakarta Servlet 6.0 / JSP 3.1, Maven (`war`), Tomcat | Frontend web portal (Customer, Merchant, and Admin portals) |
| **`NexusWalletAPI`** | ASP.NET Core (.NET 8.0), Entity Framework Core, SQL Server, JWT Bearer, MailKit, Swagger | Backend REST API for auth, wallets, payments, virtual cards, merchants, admin, and support |

## Features

- **Authentication & Security**: User and merchant registration, login, email OTP verification, password reset (`AuthController`, MailKit SMTP), and JWT Bearer authentication.
- **Customer Portal** (`customer/`): Wallet balance & transactions, virtual cards (`VirtualCardController`), payments, and support tickets.
- **Merchant Portal** (`merchant/`): Merchant onboarding, payment codes (`PaymentController`), transaction history, and withdrawals.
- **Admin Portal** (`admin/`): User and merchant management (`AdminController`), system oversight, and support ticket handling (`SupportController`).
- **UI Design Prototypes** (`Nexus-Ewallet_BankingApp/Design/`): Vite/React/TypeScript reference designs for the Admin, Customer, and Merchant portals.

## Project Structure

```text
Nexus Wallet/
├── Nexus-Ewallet_BankingApp/     # Java 21 Maven WAR web application (Servlet/JSP)
│   ├── Design/                   # React/Vite UI prototypes (Admin, Customer, Merchant)
│   ├── src/main/webapp/          # JSP pages (admin/, customer/, merchant/, auth flows)
│   └── pom.xml
├── NexusWalletAPI/               # .NET 8 ASP.NET Core Web API
│   ├── NexusWalletAPI.sln
│   └── NexusWalletAPI/
│       ├── Controllers/          # Admin, Auth, Merchant, Payment, Support, VirtualCard, Wallet
│       ├── Data/                 # AppDbContext
│       ├── Migrations/           # EF Core migrations
│       ├── Models/ & DTOs/       # Domain models and data transfer objects
│       ├── Services/             # Business logic & email service
│       └── appsettings.example.json
└── .gitignore
```

## Getting Started

### 1. Backend (`NexusWalletAPI`)

1. Ensure you have **.NET 8 SDK** and **SQL Server** (e.g., `SQLEXPRESS`) installed.
2. Copy `NexusWalletAPI/NexusWalletAPI/appsettings.example.json` to `NexusWalletAPI/NexusWalletAPI/appsettings.json` and update:
   - `ConnectionStrings:DefaultConnection` with your SQL Server instance
   - `Jwt:Key` with a secure secret key
   - `Email` with your SMTP credentials
3. Apply EF Core migrations and run the API:
   ```powershell
   cd NexusWalletAPI\NexusWalletAPI
   dotnet ef database update
   dotnet run
   ```
   By default, the API runs on `http://localhost:5041` with Swagger UI at `/swagger`.

### 2. Frontend (`Nexus-Ewallet_BankingApp`)

1. Ensure you have **Java 21**, **Maven**, and **Apache Tomcat** (Jakarta EE 10 compatible, e.g., Tomcat 10.1+).
2. Build the WAR package:
   ```powershell
   cd Nexus-Ewallet_BankingApp
   mvn clean package
   ```
3. Deploy the generated `target/Nexus-Ewallet_BankingApp.war` to Tomcat and start the server.

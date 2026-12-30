using NexusWalletAPI.Data;
using NexusWalletAPI.Services;
using NexusWalletAPI.Models;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;
using System.Text;

var builder = WebApplication.CreateBuilder(args);

// Add CORS
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy
            .AllowAnyOrigin()
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});

// Add services to the container.
builder.Services.AddControllers();

// Swagger/OpenAPI
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "Nexus Wallet API",
        Version = "v1",
        Description = "API for Nexus Wallet Application - Customer, Merchant & Admin Portals"
    });

    // Add JWT Authentication to Swagger
    c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Description = "JWT Authorization header using the Bearer scheme. Enter 'Bearer' [space] and then your token.",
        Name = "Authorization",
        In = ParameterLocation.Header,
        Type = SecuritySchemeType.ApiKey,
        Scheme = "Bearer"
    });

    c.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme
            {
                Reference = new OpenApiReference
                {
                    Type = ReferenceType.SecurityScheme,
                    Id = "Bearer"
                }
            },
            new string[] {}
        }
    });
});

// Database Context
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));

// JWT Authentication - Relaxed Mode (Open API)
var jwtSettings = builder.Configuration.GetSection("Jwt");
var key = Encoding.UTF8.GetBytes(jwtSettings["Key"]);

builder.Services.AddAuthentication(options =>
{
    options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
    options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
})
.AddJwtBearer(options =>
{
    options.TokenValidationParameters = new TokenValidationParameters
    {
        ValidateIssuer = false,
        ValidateAudience = false,
        ValidateLifetime = false,
        ValidateIssuerSigningKey = false,
        ValidIssuer = jwtSettings["Issuer"],
        ValidAudience = jwtSettings["Audience"],
        IssuerSigningKey = new SymmetricSecurityKey(key)
    };
});

// Register Services
builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddScoped<IWalletService, WalletService>();
builder.Services.AddScoped<IMerchantService, MerchantService>();
builder.Services.AddScoped<ISupportService, SupportService>();
builder.Services.AddScoped<IAdminService, AdminService>();
builder.Services.AddScoped<IVirtualCardService, VirtualCardService>();
builder.Services.AddSingleton<IEmailService, EmailService>();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(c =>
    {
        c.SwaggerEndpoint("/swagger/v1/swagger.json", "Nexus Wallet API v1");
    });
}

app.UseCors("AllowAll");

// app.UseHttpsRedirection(); // Disabled — API runs on HTTP only

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

// Seed Database on Startup
using (var scope = app.Services.CreateScope())
{
    var services = scope.ServiceProvider;
    try
    {
        var context = services.GetRequiredService<AppDbContext>();
        context.Database.EnsureCreated();

        var admin = context.Users.FirstOrDefault(u => u.Username == "admin");
        if (admin != null)
        {
            admin.PasswordHash = "JAvlGPq9JyTdtvBO6x2llnRI1+gwIyPqCKAn3THIKk=";
            context.SaveChanges();
            Console.WriteLine("✅ Admin password updated successfully on startup.");
        }
        else
        {
            var newAdmin = new User
            {
                Username = "admin",
                Email = "admin@nexuswallet.com",
                PasswordHash = "JAvlGPq9JyTdtvBO6x2llnRI1+gwIyPqCKAn3THIKk=",
                PhoneNumber = "0123456789",
                Role = "Admin",
                IsActive = true,
                Status = "ACTIVE",
                CreatedAt = DateTime.UtcNow
            };
            context.Users.Add(newAdmin);
            context.SaveChanges();
            Console.WriteLine("✅ Admin user created successfully on startup.");
        }
    }
    catch (Exception ex)
    {
        Console.WriteLine("⚠️ An error occurred seeding the DB: " + ex.Message);
    }
}

app.Run();

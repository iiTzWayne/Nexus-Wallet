using NexusWalletAPI.DTOs;
using NexusWalletAPI.Models;

namespace NexusWalletAPI.Services
{
    public interface IAuthService
    {
        Task<LoginResponse> Register(RegisterRequest request);
        Task<LoginResponse> RegisterMerchant(MerchantRegistrationRequest request);
        Task<LoginResponse> Login(LoginRequest request);
        string GenerateJwtToken(int userId, string username, string role);
        Task<User?> GetUserByEmail(string email);
        Task<bool> ResetPassword(string email, string newPassword);
        Task<LoginResponse> UpdateProfile(int userId, UpdateProfileRequest request);
    }
}

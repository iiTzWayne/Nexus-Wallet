namespace NexusWalletAPI.Services
{
    public interface IEmailService
    {
        Task<bool> SendRegistrationOTP(string email, string username);
        Task<bool> SendPasswordResetOTP(string email, string username);
        bool VerifyOTP(string email, string otp, bool consume = true);
        bool HasValidOTP(string email);
        long GetRemainingTimeSeconds(string email);
    }
}

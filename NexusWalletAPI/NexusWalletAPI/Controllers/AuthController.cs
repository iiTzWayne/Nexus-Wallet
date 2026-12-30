using NexusWalletAPI.DTOs;
using NexusWalletAPI.Services;
using Microsoft.AspNetCore.Mvc;

namespace NexusWalletAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;
        private readonly IEmailService _emailService;

        public AuthController(IAuthService authService, IEmailService emailService)
        {
            _authService = authService;
            _emailService = emailService;
        }

        [HttpPost("register")]
        public async Task<ActionResult<LoginResponse>> Register([FromBody] RegisterRequest request)
        {
            try
            {
                var response = await _authService.Register(request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("register-merchant")]
        public async Task<ActionResult<LoginResponse>> RegisterMerchant([FromBody] MerchantRegistrationRequest request)
        {
            try
            {
                var response = await _authService.RegisterMerchant(request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("login")]
        public async Task<ActionResult<LoginResponse>> Login([FromBody] LoginRequest request)
        {
            try
            {
                var response = await _authService.Login(request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return Unauthorized(new { message = ex.Message });
            }
        }

        [HttpPost("send-otp")]
        public async Task<ActionResult> SendOTP([FromBody] SendOTPRequest request)
        {
            try
            {
                bool sent = false;

                if (request.Purpose == "Registration")
                {
                    var existingUser = await _authService.GetUserByEmail(request.Email);
                    if (existingUser != null)
                        return BadRequest(new { message = "Email already registered" });

                    sent = await _emailService.SendRegistrationOTP(request.Email, "New User");
                }
                else if (request.Purpose == "PasswordReset")
                {
                    var user = await _authService.GetUserByEmail(request.Email);
                    if (user == null)
                        return Ok(new { message = "If the email exists, an OTP has been sent" });

                    sent = await _emailService.SendPasswordResetOTP(request.Email, user.Username);
                }
                else
                {
                    return BadRequest(new { message = "Invalid purpose" });
                }

                if (sent)
                    return Ok(new { message = "OTP sent successfully" });
                else
                    return StatusCode(500, new { message = "Failed to send OTP" });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("verify-otp")]
        public ActionResult<VerifyOTPResponse> VerifyOTP([FromBody] VerifyOTPRequest request)
        {
            try
            {
                var isValid = _emailService.VerifyOTP(request.Email, request.OTP, consume: false);

                return Ok(new VerifyOTPResponse
                {
                    IsValid = isValid,
                    Message = isValid ? "OTP verified successfully" : "Invalid or expired OTP"
                });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("reset-password")]
        public async Task<ActionResult> ResetPassword([FromBody] ResetPasswordRequest request)
        {
            try
            {
                var isValidOTP = _emailService.VerifyOTP(request.Email, request.OTP);
                if (!isValidOTP)
                    return BadRequest(new { message = "Invalid or expired OTP" });

                var success = await _authService.ResetPassword(request.Email, request.NewPassword);

                if (success)
                    return Ok(new { message = "Password reset successfully" });
                else
                    return BadRequest(new { message = "Failed to reset password" });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [Microsoft.AspNetCore.Authorization.Authorize]
        [HttpPut("update-profile")]
        public async Task<ActionResult<LoginResponse>> UpdateProfile([FromBody] UpdateProfileRequest request)
        {
            try
            {
                var userIdClaim = User.FindFirst(System.Security.Claims.ClaimTypes.NameIdentifier);
                if (userIdClaim == null)
                    return Unauthorized(new { message = "Invalid token" });

                int userId = int.Parse(userIdClaim.Value);
                var response = await _authService.UpdateProfile(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

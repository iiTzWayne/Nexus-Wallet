using NexusWalletAPI.DTOs;
using NexusWalletAPI.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;

namespace NexusWalletAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    // [Authorize(Roles = "Merchant")]
    public class MerchantController : ControllerBase
    {
        private readonly IMerchantService _merchantService;

        public MerchantController(IMerchantService merchantService)
        {
            _merchantService = merchantService;
        }

        private int GetUserId()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            return int.Parse(userIdClaim ?? "0");
        }

        [HttpPost("create-payment-code")]
        public async Task<ActionResult<PaymentCodeResponse>> CreatePaymentCode([FromBody] CreatePaymentCodeRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.CreatePaymentCode(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("payment-codes")]
        public async Task<ActionResult<List<PaymentCodeResponse>>> GetPaymentCodes()
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.GetPaymentCodes(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("transactions")]
        public async Task<ActionResult<List<TransactionHistoryResponse>>> GetMerchantTransactions()
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.GetMerchantTransactions(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("profile")]
        public async Task<ActionResult<MerchantProfileResponse>> GetProfile()
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.GetMerchantProfile(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPut("profile")]
        public async Task<ActionResult<MerchantProfileResponse>> UpdateProfile([FromBody] UpdateMerchantProfileRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.UpdateMerchantProfile(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("balance")]
        public async Task<ActionResult<WalletBalanceResponse>> GetBalance()
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.GetMerchantBalance(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("withdraw")]
        public async Task<ActionResult<TransactionHistoryResponse>> Withdraw([FromBody] WithdrawRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _merchantService.Withdraw(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

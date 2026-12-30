using NexusWalletAPI.DTOs;
using NexusWalletAPI.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;

namespace NexusWalletAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    // [Authorize]
    public class WalletController : ControllerBase
    {
        private readonly IWalletService _walletService;

        public WalletController(IWalletService walletService)
        {
            _walletService = walletService;
        }

        private int GetUserId()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            return int.Parse(userIdClaim ?? "0");
        }

        [HttpGet("balance")]
        public async Task<ActionResult<WalletBalanceResponse>> GetBalance()
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.GetBalance(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("topup")]
        public async Task<ActionResult<WalletBalanceResponse>> TopUp([FromBody] TopUpRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.TopUp(userId, request.Amount);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("send")]
        public async Task<ActionResult<TransactionHistoryResponse>> SendMoney([FromBody] SendMoneyRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.SendMoney(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("set-spending-limit")]
        public async Task<ActionResult<WalletBalanceResponse>> SetSpendingLimit([FromBody] SetSpendingLimitRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.SetSpendingLimit(userId, request.Limit);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("convert-currency")]
        public async Task<ActionResult<ConvertCurrencyResponse>> ConvertCurrency([FromBody] ConvertCurrencyRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.ConvertCurrency(userId, request.ToCurrency);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("transactions")]
        public async Task<ActionResult<List<TransactionHistoryResponse>>> GetTransactionHistory()
        {
            try
            {
                var userId = GetUserId();
                var response = await _walletService.GetTransactionHistory(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

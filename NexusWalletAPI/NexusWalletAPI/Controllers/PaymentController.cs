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
    public class PaymentController : ControllerBase
    {
        private readonly IMerchantService _merchantService;

        public PaymentController(IMerchantService merchantService)
        {
            _merchantService = merchantService;
        }

        private int GetUserId()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            return int.Parse(userIdClaim ?? "0");
        }

        [HttpGet("{code}")]
        public async Task<ActionResult<PaymentCodeDetailsResponse>> GetPaymentCode(string code)
        {
            try
            {
                var response = await _merchantService.GetPaymentCodeDetails(code);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("process")]
        public async Task<ActionResult<TransactionHistoryResponse>> ProcessPayment([FromBody] ProcessPaymentRequest request)
        {
            try
            {
                var userId = request.UserId > 0 ? request.UserId : GetUserId();
                var response = await _merchantService.ProcessPayment(userId, request.PaymentCode);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

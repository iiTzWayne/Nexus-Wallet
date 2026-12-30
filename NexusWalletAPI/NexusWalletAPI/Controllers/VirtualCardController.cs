using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using NexusWalletAPI.DTOs;
using NexusWalletAPI.Services;
using System.Security.Claims;

namespace NexusWalletAPI.Controllers
{
    [Route("api/Customer/cards")]
    [ApiController]
    // [Authorize]
    public class VirtualCardController : ControllerBase
    {
        private readonly IVirtualCardService _cardService;

        public VirtualCardController(IVirtualCardService cardService)
        {
            _cardService = cardService;
        }

        private int GetUserId()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            return int.Parse(userIdClaim ?? "0");
        }

        [HttpGet]
        public async Task<ActionResult<List<VirtualCardResponse>>> GetCards()
        {
            try
            {
                var userId = GetUserId();
                var cards = await _cardService.GetCards(userId);
                return Ok(cards);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost]
        public async Task<ActionResult<VirtualCardResponse>> CreateCard([FromBody] CreateVirtualCardRequest request)
        {
            try
            {
                var userId = GetUserId();
                var card = await _cardService.CreateCard(userId, request);
                return Ok(card);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPut("{id}")]
        public async Task<ActionResult<VirtualCardResponse>> EditCard(int id, [FromBody] EditVirtualCardRequest request)
        {
            try
            {
                var userId = GetUserId();
                var card = await _cardService.EditCard(userId, id, request);
                return Ok(card);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteCard(int id)
        {
            try
            {
                var userId = GetUserId();
                var result = await _cardService.DeleteCard(userId, id);
                if (result)
                {
                    return Ok(new { message = "Card deleted successfully." });
                }
                return NotFound(new { message = "Card not found." });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("{id}/freeze")]
        public async Task<ActionResult<VirtualCardResponse>> ToggleFreezeCard(int id)
        {
            try
            {
                var userId = GetUserId();
                var card = await _cardService.ToggleFreezeCard(userId, id);
                return Ok(card);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("{id}/limit")]
        public async Task<ActionResult<VirtualCardResponse>> UpdateCardLimit(int id, [FromBody] UpdateCardLimitRequest request)
        {
            try
            {
                var userId = GetUserId();
                var card = await _cardService.UpdateCardLimit(userId, id, request.DailyLimit);
                return Ok(card);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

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
    public class SupportController : ControllerBase
    {
        private readonly ISupportService _supportService;

        public SupportController(ISupportService supportService)
        {
            _supportService = supportService;
        }

        private int GetUserId()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            return int.Parse(userIdClaim ?? "0");
        }

        [HttpPost("create-ticket")]
        public async Task<ActionResult<SupportTicketResponse>> CreateTicket([FromBody] CreateSupportTicketRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _supportService.CreateTicket(userId, request);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("my-tickets")]
        public async Task<ActionResult<List<SupportTicketResponse>>> GetMyTickets()
        {
            try
            {
                var userId = GetUserId();
                var response = await _supportService.GetUserTickets(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("ticket/{ticketId}")]
        public async Task<ActionResult<SupportTicketResponse>> GetTicket(int ticketId)
        {
            try
            {
                var userId = GetUserId();
                var response = await _supportService.GetTicketById(ticketId, userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("ticket/{ticketId}/message")]
        public async Task<ActionResult<ChatMessageResponse>> SendMessage(int ticketId, [FromBody] SendChatMessageRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _supportService.SendMessage(ticketId, userId, request.Message);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("ticket/{ticketId}/auto-reply")]
        public async Task<ActionResult<ChatMessageResponse>> SendAutoReply(int ticketId, [FromBody] SendChatMessageRequest request)
        {
            try
            {
                var userId = GetUserId();
                var response = await _supportService.SendAutoReply(ticketId, userId, request.Message);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

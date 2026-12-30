using NexusWalletAPI.DTOs;
using NexusWalletAPI.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace NexusWalletAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    // [Authorize(Roles = "Admin")]
    public class AdminController : ControllerBase
    {
        private readonly IAdminService _adminService;
        private readonly ISupportService _supportService;

        public AdminController(IAdminService adminService, ISupportService supportService)
        {
            _adminService = adminService;
            _supportService = supportService;
        }

        [HttpGet("dashboard")]
        public async Task<ActionResult<DashboardStatsResponse>> GetDashboard()
        {
            try
            {
                var response = await _adminService.GetDashboardStats();
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("users")]
        public async Task<ActionResult<List<UserManagementResponse>>> GetAllUsers()
        {
            try
            {
                var response = await _adminService.GetAllUsers();
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("users/{userId}")]
        public async Task<ActionResult<UserManagementResponse>> GetUser(int userId)
        {
            try
            {
                var response = await _adminService.GetUserById(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("users/{userId}/toggle-status")]
        public async Task<ActionResult<UserManagementResponse>> ToggleUserStatus(int userId)
        {
            try
            {
                var response = await _adminService.ToggleUserStatus(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("users/{userId}/transactions")]
        public async Task<ActionResult<UserTransactionHistoryResponse>> GetUserTransactions(int userId)
        {
            try
            {
                var response = await _adminService.GetUserTransactions(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("merchants")]
        public async Task<ActionResult<List<UserManagementResponse>>> GetAllMerchants()
        {
            try
            {
                var response = await _adminService.GetAllMerchants();
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("merchants/{userId}/toggle-status")]
        public async Task<ActionResult<UserManagementResponse>> ToggleMerchantStatus(int userId)
        {
            try
            {
                var response = await _adminService.ToggleMerchantStatus(userId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("support/tickets")]
        public async Task<ActionResult<List<SupportTicketResponse>>> GetAllTickets()
        {
            try
            {
                var response = await _supportService.GetAllTickets();
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("support/tickets/{ticketId}")]
        public async Task<ActionResult<SupportTicketResponse>> GetTicketById(int ticketId)
        {
            try
            {
                var response = await _supportService.GetTicketById(ticketId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("support/tickets/{ticketId}/assign/{agentId}")]
        public async Task<ActionResult<SupportTicketResponse>> AssignTicket(int ticketId, int agentId)
        {
            try
            {
                var response = await _supportService.AssignTicket(ticketId, agentId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("support/tickets/{ticketId}/close")]
        public async Task<ActionResult<SupportTicketResponse>> CloseTicket(int ticketId)
        {
            try
            {
                var response = await _supportService.CloseTicket(ticketId);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpPost("support/tickets/{ticketId}/message")]
        public async Task<ActionResult<ChatMessageResponse>> AdminSendMessage(int ticketId, [FromBody] AdminSendMessageRequest request)
        {
            try
            {
                var response = await _supportService.SendMessage(ticketId, request.SenderID, request.Message);
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        [HttpGet("transactions")]
        public async Task<ActionResult<List<AdminTransactionResponse>>> GetAllTransactions()
        {
            try
            {
                var response = await _adminService.GetAllTransactions();
                return Ok(response);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}

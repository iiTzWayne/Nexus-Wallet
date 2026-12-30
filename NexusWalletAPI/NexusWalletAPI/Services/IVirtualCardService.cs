using NexusWalletAPI.DTOs;

namespace NexusWalletAPI.Services
{
    public interface IVirtualCardService
    {
        Task<List<VirtualCardResponse>> GetCards(int userId);
        Task<VirtualCardResponse> CreateCard(int userId, CreateVirtualCardRequest request);
        Task<VirtualCardResponse> EditCard(int userId, int cardId, EditVirtualCardRequest request);
        Task<bool> DeleteCard(int userId, int cardId);
        Task<VirtualCardResponse> ToggleFreezeCard(int userId, int cardId);
        Task<VirtualCardResponse> UpdateCardLimit(int userId, int cardId, decimal newLimit);
    }
}

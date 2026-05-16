using LibraryManagement.Application.ViewModels;

namespace LibraryManagement.Application.Services
{
  public interface IHomePageServices
  {
    public Task<HomePageViewModel> GetHomePageViewModelAsync(Guid LibId);
  }
}

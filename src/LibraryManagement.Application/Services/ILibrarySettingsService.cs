
using LibraryManagement.Application.ViewModels;

namespace LibraryManagement.Application.Services
{
  public interface ILibrarySettingsService
  {
    Task<LibrarySettingsViewModel> GetLibrarySettings(Guid Id);
  }

}

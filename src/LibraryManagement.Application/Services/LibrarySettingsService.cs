using LibraryManagement.Application.ViewModels;
using LibraryManagement.Data;
using Microsoft.EntityFrameworkCore;

namespace LibraryManagement.Application.Services
{
  public class LibrarySettingsService : ILibrarySettingsService
  {
    private readonly LibraryDbContext _context;

    public LibrarySettingsService(LibraryDbContext context)
    {
      _context = context;
    }

    public async Task<LibrarySettingsViewModel> GetLibrarySettings(Guid Id)
    {
      return await _context.Libraries
        .AsNoTracking()
        .Where(l => l.Id == Id)
        .Select(l => new LibrarySettingsViewModel
        {
          Id = l.Id,
          LibraryName = l.Name,
          Address = l.Address ?? "Address is not registered",
          Email = l.Email == string.Empty ? "N/A" : l.Email,
          OpeningHours = l.OpeningHours ?? "N/A",
        }).FirstOrDefaultAsync() ?? new LibrarySettingsViewModel();
    }
  }
}

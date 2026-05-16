using LibraryManagement.Application.ViewModels;
using LibraryManagement.Data;

namespace LibraryManagement.Application.Services
{
  public class HomePageServices : IHomePageServices
  {
    private readonly LibraryDbContext _context;
    private readonly ListBooksViewModel books;

    public HomePageServices(LibraryDbContext context)
    {
      _context = context;
    }

    public Task<HomePageViewModel> GetHomePageViewModelAsync(Guid LibId)
    {
      throw new NotImplementedException();
    }
  }
}

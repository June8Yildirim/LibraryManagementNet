using LibraryManagement.Application.ViewModels;

namespace LibraryManagement.Application.Services
{
  public interface IBookService
  {
    Task<List<ListBooksViewModel>> ListBooks();
    Task<BookDetailsViewModel> BookDetails(Guid id);
  }
}

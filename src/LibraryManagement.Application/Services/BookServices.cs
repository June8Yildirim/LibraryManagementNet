using LibraryManagement.Application.ViewModels;
using Microsoft.EntityFrameworkCore;
using LibraryManagement.Data;

namespace LibraryManagement.Application.Services
{
  public class BookService : IBookService
  {
    private readonly LibraryDbContext _context;

    public BookService(LibraryDbContext context)
    {
      _context = context;
    }

    public async Task<List<ListBooksViewModel>> ListBooks()
    {
      return await _context.Books
        .AsNoTracking()
        .Select(b => new ListBooksViewModel
        {
          Id = b.Id,
          Title = b.Title,
          LibraryId = b.LibraryId ?? Guid.Empty,
          CoverImageUrl = b.CoverImageUrl,
          Author = b.Author,
          Publisher = b.Publisher != null ? b.Publisher.Name : string.Empty
        }).ToListAsync();
    }

    public async Task<BookDetailsViewModel> BookDetails(Guid id)
    {
      var book = await _context.Books
          .Include(b => b.Publisher)
          .Include(b => b.Categories)
          .Include(b => b.BorrowRecords)
          .FirstOrDefaultAsync(b => b.Id == id);

      if (book == null) return null!;

      return new BookDetailsViewModel
      {
        Title = book.Title,
        LibraryId = book.LibraryId ?? Guid.Empty,
        CoverImageUrl = book.CoverImageUrl,
        Author = book.Author,
        Publisher = book.Publisher?.Name ?? string.Empty,
        PublicationYear = book.PublicationYear,
        TotalCopies = book.TotalCopies,
        AvailableCopies = book.AvailableCopies,
        LocationShelf = book.LocationShelf,
        Description = book.Description,
        ListBorrowRecords = book.BorrowRecords,
        ListCategories = book.Categories
      };
    }
  }
}

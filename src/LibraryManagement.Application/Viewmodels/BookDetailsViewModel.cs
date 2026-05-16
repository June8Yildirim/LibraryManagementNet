using LibraryManagement.Core.Models;

namespace LibraryManagement.Application.ViewModels
{

  public class BookDetailsViewModel
  {

    public string Title { get; set; } = string.Empty;
    public Guid LibraryId { get; set; }
    public string? CoverImageUrl { get; set; } = string.Empty;
    public string Author { get; set; } = string.Empty;
    public string Publisher { get; set; } = string.Empty;
    public int? PublicationYear { get; set; }
    public int? TotalCopies { get; set; }
    public int? AvailableCopies { get; set; }
    public string? LocationShelf { get; set; }
    public string? Description { get; set; }
    public ICollection<BorrowRecord> ListBorrowRecords { get; set; } = [];
    public ICollection<Category> ListCategories { get; set; } = [];
  }

}

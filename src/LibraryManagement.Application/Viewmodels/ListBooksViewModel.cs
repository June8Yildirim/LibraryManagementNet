namespace LibraryManagement.Application.ViewModels
{

  public class ListBooksViewModel
  {
    public Guid Id { get; set; }
    public string Title { get; set; } = string.Empty;
    public Guid LibraryId { get; set; }
    public string? CoverImageUrl { get; set; } = string.Empty;
    public string Author { get; set; } = string.Empty;
    public string Publisher { get; set; } = string.Empty;
  }
}

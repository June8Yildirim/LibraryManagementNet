using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;



namespace LibraryManagement.Core.Models
{
  [Table("books")]
  public class Book
  {
    [Key]
    public Guid Id { get; set; } = Guid.NewGuid();

    [Required]
    [StringLength(20)]
    public string Isbn { get; set; } = string.Empty;

    [Required]
    [StringLength(255)]
    public string Title { get; set; } = string.Empty;

    [Required]
    [StringLength(150)]
    public string Author { get; set; } = string.Empty;

    [Column("publication_year")]
    public int? PublicationYear { get; set; }

    [Column("publisher_id")]
    public Guid? PublisherId { get; set; }

    [Column("library_id")]
    public Guid? LibraryId { get; set; }

    [Column("total_copies")]
    public int TotalCopies { get; set; } = 1;

    [Column("available_copies")]
    public int AvailableCopies { get; set; } = 1;

    [Column("location_shelf")]
    [StringLength(20)]
    public string? LocationShelf { get; set; }

    [Column("cover_image_url")]
    public string? CoverImageUrl { get; set; }

    public string? Description { get; set; }

    [Column("created_at")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Navigation properties
    [ForeignKey("PublisherId")]
    public virtual Publisher? Publisher { get; set; }

    [ForeignKey("LibraryId")]
    public virtual Library? Library { get; set; }
    public virtual ICollection<BorrowRecord> BorrowRecords { get; set; } = new List<BorrowRecord>();
    public virtual ICollection<Category> Categories { get; set; } = new List<Category>();

    // Business logic
    public bool IsAvailable => AvailableCopies > 0;

    public void DecrementAvailableCopies()
    {
      if (AvailableCopies > 0)
        AvailableCopies--;
    }

    public void IncrementAvailableCopies()
    {
      if (AvailableCopies < TotalCopies)
        AvailableCopies++;
    }
  }
}

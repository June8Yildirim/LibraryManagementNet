using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;


namespace LibraryManagement.Core.Models
{

  [Table("borrow_records")]
  public class BorrowRecord
  {
    [Key]
    public Guid Id { get; set; } = Guid.NewGuid();

    [Required]
    [Column("user_id")]
    public Guid UserId { get; set; }

    [Required]
    [Column("book_id")]
    public Guid BookId { get; set; }

    [Required]
    [Column("borrow_date")]
    public DateTime BorrowDate { get; set; } = DateTime.UtcNow;

    [Required]
    [Column("due_date")]
    public DateTime DueDate { get; set; }

    [Column("return_date")]
    public DateTime? ReturnDate { get; set; }

    public BorrowStatus Status { get; set; } = BorrowStatus.BORROWED;

    [Column("created_at")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Navigation properties
    [ForeignKey("UserId")]
    public virtual User User { get; set; } = null!;

    [ForeignKey("BookId")]
    public virtual Book Book { get; set; } = null!;

    public virtual Fine? Fine { get; set; }

    // Business logic
    public bool IsOverdue => ReturnDate == null && DateTime.UtcNow > DueDate;

    public int CalculateDaysOverdue()
    {
      if (ReturnDate.HasValue) return 0;
      var days = (DateTime.UtcNow - DueDate).Days;
      return days > 0 ? days : 0;
    }
  }
}

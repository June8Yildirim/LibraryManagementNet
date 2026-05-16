using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;


namespace LibraryManagement.Core.Models
{
  [Table("fines")]
  public class Fine
  {
    [Key]
    public Guid Id { get; set; } = Guid.NewGuid();

    [Required]
    [Column("borrow_record_id")]
    public Guid BorrowRecordId { get; set; }

    [Required]
    [Column("user_id")]
    public Guid UserId { get; set; }

    [Required]
    [Column(TypeName = "decimal(10,2)")]
    public decimal Amount { get; set; }

    [Required]
    [Column("days_overdue")]
    public int DaysOverdue { get; set; }

    public bool Paid { get; set; } = false;

    [Column("paid_date")]
    public DateTime? PaidDate { get; set; }

    [Column("created_at")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Navigation properties
    [ForeignKey("BorrowRecordId")]
    public virtual BorrowRecord BorrowRecord { get; set; } = null!;

    [ForeignKey("UserId")]
    public virtual User User { get; set; } = null!;
  }
}

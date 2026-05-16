using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManagement.Core.Models
{
  [Table("libraries")]
  public class Library
  {
    [Key]
    public Guid Id { get; set; } = Guid.NewGuid();

    [Required]
    [StringLength(150)]
    public string Name { get; set; } = string.Empty;

    [StringLength(255)]
    public string? Address { get; set; }

    [Phone]
    [StringLength(20)]
    public string? Phone { get; set; }

    [EmailAddress]
    [StringLength(100)]
    public string? Email { get; set; }

    [Column("opening_hours")]
    public string? OpeningHours { get; set; }

    [Column("created_at")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Navigation properties
    public virtual ICollection<Book> Books { get; set; } = new List<Book>();
    public virtual ICollection<User> Patrons { get; set; } = new List<User>();
    public virtual ICollection<Employee> Employees { get; set; } = new List<Employee>();
  }
}

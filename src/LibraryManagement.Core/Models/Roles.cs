using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManagement.Core.Models
{
  [Table("roles")]
  public class Role
  {
    [Key]
    public Guid Id { get; set; } = Guid.NewGuid();

    [Required]
    [StringLength(50)]
    public string Name { get; set; } = string.Empty; // ADMIN, LIBRARIAN, MEMBER

    public virtual ICollection<User> Users { get; set; } = new List<User>();
  }
}

// Join table configuration in DbContext (Fluent API)

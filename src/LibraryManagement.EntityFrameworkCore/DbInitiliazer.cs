
using Microsoft.EntityFrameworkCore;
using LibraryManagement.Core.Models;

namespace LibraryManagement.Data
{
  public class LibraryDbContext : DbContext
  {
    public LibraryDbContext(DbContextOptions<LibraryDbContext> options)
        : base(options)
    {
    }

    public DbSet<User> Users { get; set; }
    public DbSet<Role> Roles { get; set; }
    public DbSet<Publisher> Publishers { get; set; }
    public DbSet<Category> Categories { get; set; }
    public DbSet<Book> Books { get; set; }
    public DbSet<BorrowRecord> BorrowRecords { get; set; }
    public DbSet<Fine> Fines { get; set; }
    public DbSet<Library> Libraries { get; set; }
    public DbSet<Employee> Employees { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
      base.OnModelCreating(modelBuilder);

      // User - Employee One-to-One relationship
      modelBuilder.Entity<User>()
          .HasOne(u => u.Employee)
          .WithOne(e => e.User)
          .HasForeignKey<Employee>(e => e.UserId);

      // User - Role Many-to-Many relationship
      modelBuilder.Entity<User>()
          .HasMany(u => u.Roles)
          .WithMany(r => r.Users)
          .UsingEntity(j => j.ToTable("user_roles"));

      // Book - Category Many-to-Many relationship
      modelBuilder.Entity<Book>()
          .HasMany(b => b.Categories)
          .WithMany(c => c.Books)
          .UsingEntity(j => j.ToTable("book_categories"));

      // Unique constraints
      modelBuilder.Entity<User>()
          .HasIndex(u => u.Email)
          .IsUnique();

      // User - HomeLibrary relationship
      modelBuilder.Entity<User>()
          .HasOne(u => u.HomeLibrary)
          .WithMany(l => l.Patrons)
          .HasForeignKey(u => u.HomeLibraryId)
          .OnDelete(DeleteBehavior.SetNull);

      modelBuilder.Entity<Book>()
          .HasIndex(b => b.Isbn)
          .IsUnique();

      modelBuilder.Entity<Role>()
          .HasIndex(r => r.Name)
          .IsUnique();

      modelBuilder.Entity<Publisher>()
          .HasIndex(p => p.Name)
          .IsUnique();

      modelBuilder.Entity<Category>()
          .HasIndex(c => c.Name)
          .IsUnique();

      modelBuilder.Entity<Library>()
          .HasIndex(l => l.Name)
          .IsUnique();

      // Indexes for performance
      modelBuilder.Entity<BorrowRecord>()
          .HasIndex(br => new { br.UserId, br.Status });

      modelBuilder.Entity<BorrowRecord>()
          .HasIndex(br => br.DueDate);

      // Seed data
      SeedData(modelBuilder);
    }

    private void SeedData(ModelBuilder modelBuilder)
    {
      // Static IDs for consistent seeding
      var adminRoleId = Guid.Parse("55555555-5555-5555-5555-555555555555");
      var librarianRoleId = Guid.Parse("66666666-6666-6666-6666-666666666666");
      var memberRoleId = Guid.Parse("77777777-7777-7777-7777-777777777777");

      var fictionCategoryId = Guid.Parse("a1111111-a111-a111-a111-a11111111111");
      var scienceCategoryId = Guid.Parse("b2222222-b222-b222-b222-b22222222222");
      var historyCategoryId = Guid.Parse("c3333333-c333-c333-c333-c33333333333");
      var techCategoryId = Guid.Parse("d4444444-d444-d444-d444-d44444444444");

      var adminUserId = Guid.Parse("11111111-1111-1111-1111-111111111111");
      var mainLibraryId = Guid.Parse("99999999-9999-9999-9999-999999999999");

      // Seed Roles
      modelBuilder.Entity<Role>().HasData(
          new Role { Id = adminRoleId, Name = "ADMIN" },
          new Role { Id = librarianRoleId, Name = "LIBRARIAN" },
          new Role { Id = memberRoleId, Name = "MEMBER" }
      );

      // Seed sample user
      modelBuilder.Entity<User>().HasData(
          new User
          {
            Id = adminUserId,
            Email = "admin@library.com",
            FirstName = "Admin",
            LastName = "User",
            PasswordHash = "AQAAAAIAAYagAAAAEKDqQJYGgH7RqKq0XpHWp/8nqG3xJw=...", 
            MembershipDate = DateTime.UtcNow,
            IsActive = true,
            HomeLibraryId = mainLibraryId
          }
      );

      // Seed Categories
      modelBuilder.Entity<Category>().HasData(
          new Category { Id = fictionCategoryId, Name = "Fiction", Description = "Fictional stories" },
          new Category { Id = scienceCategoryId, Name = "Science", Description = "Scientific works" },
          new Category { Id = historyCategoryId, Name = "History", Description = "Historical books" },
          new Category { Id = techCategoryId, Name = "Technology", Description = "Tech and programming" }
      );

      // Seed Default Library
      modelBuilder.Entity<Library>().HasData(
          new Library
          {
            Id = mainLibraryId,
            Name = "Main Central Library",
            Address = "123 Library Lane, Booktown",
            Phone = "+1-555-0199",
            Email = "info@central-library.com",
            OpeningHours = "Mon-Fri: 9AM-8PM, Sat-Sun: 10AM-4PM",
            CreatedAt = DateTime.UtcNow
          }
      );
    }
  }
}

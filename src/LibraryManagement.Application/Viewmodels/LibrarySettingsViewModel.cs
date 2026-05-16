
namespace LibraryManagement.Application.ViewModels
{
  public class LibrarySettingsViewModel
  {

    public Guid Id { get; set; }
    public string LibraryName { get; set; } = "General";
    public string Address { get; set; } = "N/A";
    public string Email { get; set; } = string.Empty;
    public string OpeningHours { get; set; } = string.Empty;
  }

}

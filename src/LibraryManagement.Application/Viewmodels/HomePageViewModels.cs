namespace LibraryManagement.Application.ViewModels
{
  public class HomePageViewModel
  {

    public LibrarySettingsViewModel LibrarySettingsViewModel { get; set; }
    public List<ListBooksViewModel> ListBooksViewModel { get; set; } = [];
  }

}

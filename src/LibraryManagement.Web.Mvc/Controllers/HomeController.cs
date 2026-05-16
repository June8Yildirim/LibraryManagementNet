using System.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using LibraryManagement.Web.Mvc.Models;
using LibraryManagement.Application.Services;
using LibraryManagement.Application.ViewModels;

namespace LibraryManagement.Web.Mvc.Controllers;

public class HomeController : Controller
{
  private readonly IBookService _bookService;
  private readonly ILibrarySettingsService _librarySettings;

  public HomeController(IBookService bookService, ILibrarySettingsService librarySettings)
  {
    _bookService = bookService;
    _librarySettings = librarySettings;
  }

  public async Task<IActionResult> Index()
  {
    var books = await _bookService.ListBooks();
    var Id = Guid.Parse("10000000-0000-0000-0000-000000000003");
    var library = await _librarySettings.GetLibrarySettings(Id);

    var viewModel = new HomePageViewModel
    {
      ListBooksViewModel = books,
      LibrarySettingsViewModel = library,
    };
    return View(viewModel);
  }

  public IActionResult Privacy()
  {
    return View();
  }

  [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
  public IActionResult Error()
  {
    return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
  }
}

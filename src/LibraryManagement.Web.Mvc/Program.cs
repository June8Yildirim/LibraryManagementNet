using Microsoft.EntityFrameworkCore;
using LibraryManagement.Data;
using LibraryManagement.Application.Services;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllersWithViews();

builder.Services.AddScoped<IBookService, BookService>();
builder.Services.AddScoped<ILibrarySettingsService, LibrarySettingsService>();

builder.Services.AddDbContext<LibraryDbContext>(options =>
{
  var connectionString = builder.Configuration.GetConnectionString("MySqlConnection")
      ?? throw new InvalidOperationException("Connection string 'MySqlConnection' not found.");
  options.UseMySQL(connectionString);
});

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
  app.UseExceptionHandler("/Home/Error");
  // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
  app.UseHsts();
}

app.UseHttpsRedirection();
app.UseRouting();

app.UseAuthorization();

app.MapStaticAssets();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}")
    .WithStaticAssets();


app.Run();

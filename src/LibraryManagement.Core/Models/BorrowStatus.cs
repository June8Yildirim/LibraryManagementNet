using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;


namespace LibraryManagement.Core.Models
{
  public enum BorrowStatus
  {
    BORROWED,
    RETURNED,
    OVERDUE
  }

}

using System;
using System.Collections.Generic;

namespace ShoeCenterLibrary.Models;

public partial class CustomerOrder
{
    public int Id { get; set; }

    public DateOnly OrderDate { get; set; }

    public int UserId { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual User User { get; set; } = null!;
}

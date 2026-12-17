using System;
using System.Collections.Generic;

namespace ShoeCenterLibrary.Models;

public partial class ProductItem
{
    public int Id { get; set; }

    public int ProductId { get; set; }

    public int ShoeSizeId { get; set; }

    public int Amount { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual Product Product { get; set; } = null!;

    public virtual ShoeSize ShoeSize { get; set; } = null!;
}

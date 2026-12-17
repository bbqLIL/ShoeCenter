using System;
using System.Collections.Generic;

namespace ShoeCenterLibrary.Models;

public partial class ShoeSize
{
    public int Id { get; set; }

    public decimal Size { get; set; }

    public virtual ICollection<ProductItem> ProductItems { get; set; } = new List<ProductItem>();
}

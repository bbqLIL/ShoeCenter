using System;
using System.Collections.Generic;

namespace ShoeCenterLibrary.Models;

public partial class Order
{
    public int Id { get; set; }

    public int CustomerOrderId { get; set; }

    public int ProductItemId { get; set; }

    public int Amount { get; set; }

    public decimal UnitPrice { get; set; }

    public virtual CustomerOrder CustomerOrder { get; set; } = null!;

    public virtual ProductItem ProductItem { get; set; } = null!;
}

using System;
using System.Collections.Generic;

namespace ShoeCenterLibrary.Models;

public partial class Product
{
    public int Id { get; set; }

    public int CategoryId { get; set; }

    public int SubcategoryId { get; set; }

    public int ManufacturerId { get; set; }

    public string Name { get; set; } = null!;

    public string? Image { get; set; }

    public string? Composition { get; set; }

    public string? Description { get; set; }

    public decimal Price { get; set; }

    public virtual Category Category { get; set; } = null!;

    public virtual Manufacturer Manufacturer { get; set; } = null!;

    public virtual ICollection<ProductItem> ProductItems { get; set; } = new List<ProductItem>();

    public virtual Subcategory Subcategory { get; set; } = null!;
}

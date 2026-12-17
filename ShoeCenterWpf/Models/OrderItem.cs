using ShoeCenterLibrary.Models;

namespace ShoeCenterWpf.ViewModels;

public class OrderItem
{
    public ProductItem ProductItem { get; set; } = null!;

    public int Amount { get; set; }

    public decimal Price { get; set; }
}
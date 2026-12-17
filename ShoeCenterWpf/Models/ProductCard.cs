using System.Globalization;

namespace ShoeCenterWpf.ViewModels;

public class ProductCard
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public string CategoryName { get; set; } = null!;

    public string ManufacturerName { get; set; } = null!;

    public string? Composition { get; set; }

    public string ImagePath { get; set; } = "pack://application:,,,/Images/picture.png";

    public decimal DiscountedPrice { get; set; }

    public int TotalAmount { get; set; }

    public string PriceText =>
        DiscountedPrice.ToString("N2", CultureInfo.GetCultureInfo("ru-RU")) + " ₽";

    public string TotalAmountText => TotalAmount > 5 ? "много" : "мало";

    public bool IsLowStock => TotalAmount < 5;
}
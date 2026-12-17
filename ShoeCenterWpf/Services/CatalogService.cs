using Microsoft.EntityFrameworkCore;
using ShoeCenterLibrary.Data;
using ShoeCenterLibrary.Models;
using ShoeCenterWpf.ViewModels;
using System.Windows;

namespace ShoeCenterWpf.Services;

public static class CatalogService
{
    private const decimal DiscountMultiplier = 0.75m;
    private const string PlaceholderPath = "/Images/picture.png";

    public static List<ProductCard> GetCatalog(string? searchQuery = null, int? categoryId = null, string? sortMode = null)
    {
        using ShoeCenterDb context = new();

        var currentDate = DateOnly.FromDateTime(DateTime.Today);
        var firstDayOfCurrentMonth = new DateOnly(currentDate.Year, currentDate.Month, 1);
        var previousMonthFirstDay = firstDayOfCurrentMonth.AddMonths(-1);
        var previousMonthLastDay = firstDayOfCurrentMonth.AddDays(-1);

        var productIdsWithOrdersInPreviousMonth = context.CustomerOrders
            .Where(co => co.OrderDate >= previousMonthFirstDay &&
                         co.OrderDate <= previousMonthLastDay)
            .SelectMany(co => co.Orders)
            .Select(o => o.ProductItem.ProductId)
            .Distinct()
            .ToHashSet();

        var products = context.Products
            .Include(p => p.Category)
            .Include(p => p.Manufacturer)
            .Include(p => p.ProductItems)
            .AsNoTracking();

        if (categoryId.HasValue && categoryId.Value > 0)
            products = products.Where(p => p.CategoryId == categoryId.Value);

        if (!string.IsNullOrWhiteSpace(searchQuery))
        {
            var query = searchQuery.ToLower();
            products = products.Where(p =>
                p.Name.ToLower().Contains(query) ||
                (p.Description != null && p.Description.ToLower().Contains(query)));
        }

        products = sortMode switch
        {
            "PriceAscending" => products.OrderBy(p => p.Price),
            "PriceDescending" => products.OrderByDescending(p => p.Price),
            _ => products.OrderBy(p => p.Name)
        };

        var productList = products.ToList();

        return productList.Select(p =>
        {
            bool hasDiscount = !productIdsWithOrdersInPreviousMonth.Contains(p.Id);
            decimal discountedPrice = hasDiscount ? p.Price * DiscountMultiplier : p.Price;
            int totalAmount = p.ProductItems.Sum(pi => pi.Amount);

            string imagePath = PlaceholderPath;

            if (!string.IsNullOrWhiteSpace(p.Image))
            {
                string resourceUri = $"pack://application:,,,/Images/{p.Image}";
                try
                {
                    var streamInfo = Application.GetResourceStream(new Uri(resourceUri));
                    if (streamInfo != null)
                        imagePath = resourceUri;
                }
                catch { }
            }

            return new ProductCard
            {
                Id = p.Id,
                Name = p.Name,
                CategoryName = p.Category.Name,
                ManufacturerName = p.Manufacturer.Name,
                Composition = p.Composition,
                ImagePath = imagePath,
                DiscountedPrice = discountedPrice,
                TotalAmount = totalAmount
            };
        }).ToList();
    }

    public static List<Category> GetCategories()
    {
        using ShoeCenterDb context = new();
        return context.Categories.OrderBy(c => c.Name).ToList();
    }

    public static Product? GetProductById(int productId)
    {
        using ShoeCenterDb context = new();
        return context.Products
            .Include(p => p.Category)
            .Include(p => p.Manufacturer)
            .Include(p => p.Subcategory)
            .Include(p => p.ProductItems)
                .ThenInclude(pi => pi.ShoeSize)
            .AsNoTracking()
            .FirstOrDefault(p => p.Id == productId);
    }
}
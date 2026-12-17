using ShoeCenterWpf.ViewModels;

namespace ShoeCenterWpf.Services;

public static class CurrentOrder
{
    public static List<OrderItem> Items { get; set; } = [];

    public static void AddItem(OrderItem item)
    {
        Items.Add(item);
    }

    public static void Clear()
    {
        Items.Clear();
    }

    public static decimal GetTotalAmount()
    {
        return Items.Sum(item => item.Price * item.Amount);
    }
}
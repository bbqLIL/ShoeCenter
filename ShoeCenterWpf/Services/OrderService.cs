using ShoeCenterLibrary.Data;
using ShoeCenterLibrary.Models;
using ShoeCenterWpf.ViewModels;

namespace ShoeCenterWpf.Services;

public static class OrderService
{
    public static void PlaceOrder(User user, List<OrderItem> items)
    {
        using ShoeCenterDb context = new();

        var customerOrder = new CustomerOrder
        {
            OrderDate = DateOnly.FromDateTime(DateTime.Today),
            UserId = user.Id
        };

        context.CustomerOrders.Add(customerOrder);

        context.SaveChanges();

        foreach (var item in items)
        {
            var productItemInDb = context.ProductItems
                .FirstOrDefault(pi => pi.Id == item.ProductItem.Id) ?? throw new Exception($"Товарная позиция ID={item.ProductItem.Id} не найдена в базе.");

            if (productItemInDb.Amount < item.Amount)
                throw new Exception($"Недостаточно товара '{productItemInDb.Product.Name}' (размер {productItemInDb.ShoeSize.Size}). Доступно: {productItemInDb.Amount}, запрошено: {item.Amount}.");

            var orderLine = new Order
            {
                CustomerOrderId = customerOrder.Id,
                ProductItemId = productItemInDb.Id,
                Amount = item.Amount,
                UnitPrice = item.Price
            };

            context.Orders.Add(orderLine);

            productItemInDb.Amount -= item.Amount;
        }

        context.SaveChanges();

        CurrentOrder.Clear();
    }
}
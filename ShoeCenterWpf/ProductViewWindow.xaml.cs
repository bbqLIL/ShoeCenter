using ShoeCenterLibrary.Data;
using ShoeCenterLibrary.Models;
using ShoeCenterWpf.Services;
using ShoeCenterWpf.ViewModels;
using System.Globalization;
using System.Windows;
using System.Windows.Media.Imaging;

namespace ShoeCenterWpf;

public partial class ProductViewWindow : Window
{
    readonly Product? _product;
    const string PlaceholderPath = "/Images/picture.png";

    public ProductViewWindow(int productId)
    {
        InitializeComponent();

        _product = CatalogService.GetProductById(productId);

        if (_product is null)
        {
            MessageBox.Show(
                "Товар не найден в базе данных.",
                "Ошибка загрузки",
                MessageBoxButton.OK,
                MessageBoxImage.Error);
            Close();
            return;
        }

        LoadProductData();
        LoadSizes();
    }

    private void LoadProductData()
    {
        TextBlockTitle.Text = $"{_product?.Manufacturer.Name} | {_product?.Name}";
        TextBlockManufacturerName.Text = _product?.Manufacturer.Name;
        TextBlockCategoryName.Text = _product?.Category.Name;
        TextBlockComposition.Text = _product?.Composition ?? "Не указан";
        TextBlockDescription.Text = _product?.Description ?? "Не указано";

        decimal discountedPrice = CalculateDiscountedPrice(_product);
        RussianPrice.Text = discountedPrice.ToString("N2", CultureInfo.GetCultureInfo("ru-RU")) + " ₽";

        LoadImage();
    }

    private decimal CalculateDiscountedPrice(Product product)
    {
        using ShoeCenterDb context = new();

        var currentDate = DateOnly.FromDateTime(DateTime.Today);
        var firstDayOfCurrentMonth = new DateOnly(currentDate.Year, currentDate.Month, 1);
        var previousMonthFirstDay = firstDayOfCurrentMonth.AddMonths(-1);
        var previousMonthLastDay = firstDayOfCurrentMonth.AddDays(-1);

        bool isOrderedLastMonth = context.CustomerOrders
            .Where(co => co.OrderDate >= previousMonthFirstDay && co.OrderDate <= previousMonthLastDay)
            .SelectMany(co => co.Orders)
            .Any(o => o.ProductItem.ProductId == product.Id);

        return isOrderedLastMonth ? product.Price : product.Price * 0.75m;
    }

    private void LoadImage()
    {
        string imagePath = PlaceholderPath;

        if (!string.IsNullOrWhiteSpace(_product?.Image))
        {
            string resourceUri = $"pack://application:,,,/Images/{_product.Image}";
            try
            {
                var streamInfo = Application.GetResourceStream(new Uri(resourceUri));
                if (streamInfo != null)
                    imagePath = resourceUri;
            }
            catch 
            { 
            
            }
        }

        ImageProduct.Source = new BitmapImage(new Uri(imagePath));
    }

    private void LoadSizes()
    {
        var availableSizes = _product?.ProductItems
            .Where(pi => pi.Amount > 0)
            .Select(pi => new
            {
                ProductItem = pi,
                SizeText = $"{pi.ShoeSize.Size} (остаток: {pi.Amount} шт.)"
            })
            .ToList();

        if (availableSizes?.Count == 0)
        {
            MessageBox.Show(
                "К сожалению, данный товар временно недоступен для заказа.",
                "Нет в наличии",
                MessageBoxButton.OK,
                MessageBoxImage.Information);
            ButtonAddToOrder.IsEnabled = false;
            return;
        }

        ComboBoxSize.ItemsSource = availableSizes;
        ComboBoxSize.DisplayMemberPath = "SizeText";
        ComboBoxSize.SelectedIndex = 0;
    }

    private void ButtonAddToOrder_Click(object sender, RoutedEventArgs e)
    {
        if (ComboBoxSize.SelectedItem is null)
        {
            MessageBox.Show(
                "Пожалуйста, выберите размер.",
                "Ошибка ввода",
                MessageBoxButton.OK,
                MessageBoxImage.Warning);
            return;
        }

        var selectedSize = (dynamic)ComboBoxSize.SelectedItem;
        ProductItem productItem = selectedSize.ProductItem;

        if (!int.TryParse(TextBoxAmount.Text, out int amount) || amount <= 0)
        {
            MessageBox.Show(
                "Пожалуйста, введите корректное количество (больше 0).",
                "Ошибка ввода",
                MessageBoxButton.OK,
                MessageBoxImage.Warning);
            TextBoxAmount.Focus();
            return;
        }

        if (amount > productItem.Amount)
        {
            MessageBox.Show(
                $"Недостаточно товара на складе. Доступно: {productItem.Amount} шт.",
                "Ошибка ввода",
                MessageBoxButton.OK,
                MessageBoxImage.Warning);
            TextBoxAmount.Focus();
            return;
        }

        decimal unitPrice = CalculateDiscountedPrice(_product);

        var orderItem = new OrderItem
        {
            ProductItem = productItem,
            Amount = amount,
            Price = unitPrice
        };

        CurrentOrder.AddItem(orderItem);

        MessageBox.Show(
            $"Товар добавлен в заказ.\n" +
            $"Модель: {_product.Name}\n" +
            $"Размер: {productItem.ShoeSize.Size}\n" +
            $"Количество: {amount} шт.\n" +
            $"Цена за единицу: {unitPrice:N2} ₽\n" +
            $"Всего позиций в заказе: {CurrentOrder.Items.Count}",
            "Позиция добавлена",
            MessageBoxButton.OK,
            MessageBoxImage.Information);

        TextBoxAmount.Text = "1";
    }

    private void ButtonPlaceOrder_Click(object sender, RoutedEventArgs e)
    {
        if (CurrentOrder.Items.Count == 0)
        {
            MessageBox.Show(
                "Корзина пуста.",
                "Ошибка оформления",
                MessageBoxButton.OK,
                MessageBoxImage.Warning);
            return;
        }

        var result = MessageBox.Show(
            $"Вы уверены, что хотите оформить заказ?\n" +
            $"Количество позиций: {CurrentOrder.Items.Count}\n" +
            $"Итоговая сумма: {CurrentOrder.GetTotalAmount():N2} ₽",
            "Подтверждение заказа",
            MessageBoxButton.YesNo,
            MessageBoxImage.Question);

        if (result == MessageBoxResult.Yes)
        {
            try
            {
                OrderService.PlaceOrder(UserSession.CurrentUser!, CurrentOrder.Items);

                MessageBox.Show(
                    "Заказ успешно оформлен!",
                    "Успех",
                    MessageBoxButton.OK,
                    MessageBoxImage.Information);

                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    $"Не удалось оформить заказ.\n\n{ex.Message}",
                    "Ошибка оформления заказа",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
            }
        }
    }

    private void ButtonCancel_Click(object sender, RoutedEventArgs e)
    {
        var result = MessageBox.Show(
            "Вы уверены, что хотите отказаться от оформления заказа?",
            "Подтверждение отмены",
            MessageBoxButton.YesNo,
            MessageBoxImage.Question);

        if (result == MessageBoxResult.Yes)
        {
            CurrentOrder.Clear();
            Close();
        }
    }
}
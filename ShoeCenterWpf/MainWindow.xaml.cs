using ShoeCenterLibrary.Models;
using ShoeCenterWpf.Services;
using ShoeCenterWpf.ViewModels;
using System.Windows;
using System.Windows.Controls;

namespace ShoeCenterWpf;

public partial class MainWindow : Window
{
    string? _currentSearchQuery;
    int? _currentCategoryId;
    string? _currentSortMode;

    public MainWindow()
    {
        InitializeComponent();
        UpdateUserInfo();
        LoadCategories();
        LoadCatalog();
    }

    private void LoadCategories()
    {
        try
        {
            var categories = CatalogService.GetCategories();

            var categoriesWithAll = new List<Category>
            {
                new() { Id = 0, Name = "Все категории" }
            };
            categoriesWithAll.AddRange(categories);

            ComboBoxCategoryFilter.ItemsSource = categoriesWithAll;
            ComboBoxCategoryFilter.SelectedIndex = 0;
        }
        catch (Exception ex)
        {
            MessageBox.Show(
                $"Не удалось загрузить категории.\n{ex.Message}",
                "Ошибка загрузки данных",
                MessageBoxButton.OK,
                MessageBoxImage.Error);
        }
    }

    public void UpdateUserInfo()
    {
        if (UserSession.IsAuthenticated)
        {
            var user = UserSession.CurrentUser!;
            TextBlockUserInfo.Text = $"{user.Surname} {user.FirstName} {user.Patronymic}".Trim();
            ButtonLogin.Content = "Выйти";
            GridControls.Visibility = Visibility.Visible;
        }
        else
        {
            TextBlockUserInfo.Text = "Гость";
            ButtonLogin.Content = "Войти";
            GridControls.Visibility = Visibility.Collapsed;
        }
    }

    private void ButtonLogin_Click(object sender, RoutedEventArgs e)
    {
        if (UserSession.IsAuthenticated)
        {
            var result = MessageBox.Show(
                "Вы уверены, что хотите выйти из системы?",
                "Подтверждение выхода",
                MessageBoxButton.YesNo,
                MessageBoxImage.Question);

            if (result == MessageBoxResult.Yes)
            {
                UserSession.Logout();
                ResetFilters();
                UpdateUserInfo();
                LoadCatalog();
            }
        }
        else
        {
            var authWindow = new AuthWindow();
            authWindow.ShowDialog();
            Close();
        }
    }

    public void LoadCatalog()
    {
        try
        {
            ItemsControlProducts.ItemsSource = CatalogService.GetCatalog(
                _currentSearchQuery,
                _currentCategoryId,
                _currentSortMode);
        }
        catch (Exception ex)
        {
            MessageBox.Show(
                $"Не удалось загрузить каталог товаров.\n{ex.Message}",
                "Ошибка загрузки данных",
                MessageBoxButton.OK,
                MessageBoxImage.Error);
        }
    }

    private void TextBoxSearch_TextChanged(object sender, TextChangedEventArgs e)
    {
        _currentSearchQuery = TextBoxSearch.Text;
        LoadCatalog();
    }

    private void ComboBoxCategoryFilter_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (ComboBoxCategoryFilter.SelectedItem is Category selectedCategory)
        {
            _currentCategoryId = selectedCategory.Id == 0 ? null : selectedCategory.Id;
            LoadCatalog();
        }
    }

    private void ComboBoxSort_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (ComboBoxSort.SelectedItem is ComboBoxItem selectedItem)
        {
            _currentSortMode = selectedItem.Tag?.ToString();
            LoadCatalog();
        }
    }

    private void Card_MouseLeftButtonDown(object sender, System.Windows.Input.MouseButtonEventArgs e)
    {
        if (sender is Border border && border.DataContext is ProductCard productCard)
        {
            if (!UserSession.IsAuthenticated)
            {
                MessageBox.Show(
                    "Для просмотра товара и оформления заказа необходимо авторизоваться.",
                    "Требуется авторизация",
                    MessageBoxButton.OK,
                    MessageBoxImage.Information);
                return;
            }

            var productViewWindow = new ProductViewWindow(productCard.Id);
            productViewWindow.ShowDialog();

            LoadCatalog();
        }
    }

    private void ResetFilters()
    {
        _currentSearchQuery = null;
        _currentCategoryId = null;
        _currentSortMode = null;

        TextBoxSearch.Text = "";
        ComboBoxCategoryFilter.SelectedIndex = 0;
        ComboBoxSort.SelectedIndex = -1;
    }
}
using Microsoft.EntityFrameworkCore;
using ShoeCenterLibrary.Data;
using ShoeCenterWpf.Services;
using System.Windows;
using System.Windows.Input;

namespace ShoeCenterWpf;

public partial class AuthWindow : Window
{
    public AuthWindow()
    {
        InitializeComponent();

        TextBoxLogin.KeyDown += TextBoxLogin_KeyDown;
    }

    private void TextBoxLogin_KeyDown(object sender, KeyEventArgs e)
    {
        if (e.Key == Key.Enter)
            ButtonEnter_Click(this, new RoutedEventArgs());
    }

    private void ButtonEnter_Click(object sender, RoutedEventArgs e)
    {
        var login = TextBoxLogin.Text.Trim();
        if (string.IsNullOrWhiteSpace(login))
        {
            MessageBox.Show(
                "Пожалуйста, введите логин.",
                "Ошибка ввода",
                MessageBoxButton.OK,
                MessageBoxImage.Warning);
            TextBoxLogin.Focus();
            return;
        }

        try
        {
            using ShoeCenterDb context = new();
            var user = context.Users
                .Include(u => u.Role)
                .FirstOrDefault(u => u.Login == login);

            if (user is null)
            {
                MessageBox.Show(
                    $"Пользователь не найден.",
                    "Ошибка авторизации",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
                TextBoxLogin.Focus();
                return;
            }

            UserSession.CurrentUser = user;

            var mainWindow = Application.Current.Windows.OfType<MainWindow>().FirstOrDefault();
            if (mainWindow is not null)
            {
                mainWindow.UpdateUserInfo();
                mainWindow.LoadCatalog();
                Close();
            }
            else
            {
                mainWindow = new MainWindow();
                mainWindow.Show();
                Close();
            }
        }
        catch (Exception ex)
        {
            MessageBox.Show(
                $"Не удалось выполнить авторизацию.\n{ex.Message}",
                "Ошибка подключения к базе данных",
                MessageBoxButton.OK,
                MessageBoxImage.Error);
        }
    }

    private void ButtonCancel_Click(object sender, RoutedEventArgs e)
    {
        Application.Current.Shutdown();
    }
}
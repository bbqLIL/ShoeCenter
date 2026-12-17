using ShoeCenterLibrary.Models;

namespace ShoeCenterWpf.Services;

public static class UserSession
{
    public static User? CurrentUser { get; set; }

    public static bool IsAuthenticated => CurrentUser != null;

    public static void Logout()
    {
        CurrentUser = null;
    }
}
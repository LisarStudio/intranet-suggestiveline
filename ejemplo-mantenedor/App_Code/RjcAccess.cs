using System;
using System.Web;

/// <summary>
/// Contrato común para el Login y las páginas privadas de la Intranet RJC.
/// El Login deberá llenar estos valores en Session después de validar credenciales.
/// </summary>
public static class RjcAccess
{
    public const string SessionIdUsuario = "IdUsuario";
    public const string SessionUsuario = "Usuario";
    public const string SessionNombre = "Nombre";
    public const string SessionTipoUsuario = "TipoUsuario";
    public const string SessionIdArea = "IdArea";
    public const string SessionAreaCodigo = "AreaCodigo";
    public const string SessionAreaNombre = "AreaNombre";
    public const string SessionUsuarioAutenticado = "UsuarioAutenticado";
    public const string LoginPath = "~/prueba_login.aspx";
    public const string AdminHomePath = "/Menu_administrador/Menu_administrador.aspx";
    public const string UserHomePath = "/Menu_Usuario_comun/Menu_Usuario_comun.aspx";

    public static bool IsAuthenticated()
    {
        return IsTrue(Get(SessionUsuarioAutenticado));
    }

    public static bool IsAdmin()
    {
        string type = Convert.ToString(Get(SessionTipoUsuario)).Trim().ToUpperInvariant();
        return type == "ADMIN" || type == "ADMINISTRADOR" || type == "P";
    }

    public static bool IsReader()
    {
        string type = Convert.ToString(Get(SessionTipoUsuario)).Trim().ToUpperInvariant();
        return type == "LECTOR" || type == "READER" || type == "L";
    }

    public static bool RequireCommonUserPage()
    {
        if (!RequireAuthenticatedPage()) return false;
        if (IsAdmin())
        {
            Redirect(AdminHomePath);
            return false;
        }
        return IsReader();
    }

    public static bool RequireAuthenticatedPage()
    {
        if (IsAuthenticated()) return true;
        Redirect(LoginPath);
        return false;
    }

    public static bool RequireAdminPage()
    {
        if (!RequireAuthenticatedPage()) return false;
        if (IsAdmin()) return true;
        Redirect(IsReader() ? UserHomePath : LoginPath);
        return false;
    }

    public static void DisablePrivateCache()
    {
        HttpResponse response = HttpContext.Current.Response;
        response.Cache.SetCacheability(HttpCacheability.NoCache);
        response.Cache.SetNoStore();
        response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches);
        response.AppendHeader("Pragma", "no-cache");
    }

    private static object Get(string key)
    {
        return HttpContext.Current.Session == null ? null : HttpContext.Current.Session[key];
    }

    private static bool IsTrue(object value)
    {
        if (value is bool) return (bool)value;
        string text = Convert.ToString(value).Trim().ToLowerInvariant();
        return text == "true" || text == "1" || text == "si" || text == "sí";
    }

    private static void Redirect(string path)
    {
        string target = path.StartsWith("~/", StringComparison.Ordinal)
            ? VirtualPathUtility.ToAbsolute(path)
            : path;
        HttpContext.Current.Response.Redirect(target, false);
        HttpContext.Current.ApplicationInstance.CompleteRequest();
    }
}

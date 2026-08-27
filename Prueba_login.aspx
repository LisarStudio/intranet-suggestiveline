<%@ Page Language="C#" Debug="false" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="lib/lib_xml.aspx" -->

<script language="C#" runat="server">
private string loginError = "";
private string rememberedUser = "";
private bool rememberUser = false;

protected void Page_Load(Object sender, EventArgs e)
{
    Response.ContentType = "text/html";
    Response.ContentEncoding = Encoding.UTF8;
    Response.Charset = "utf-8";
    HttpCookie savedUser = Request.Cookies["suggestive_remember_user"];
    if (savedUser != null) { rememberedUser = savedUser.Value; rememberUser = rememberedUser != ""; }
    if (Request.HttpMethod == "POST") autenticar(Request.Form["usuario"], Request.Form["password"]);
}

private void autenticar(string usuarioIngresado, string passwordIngresado)
{
    string usuario = (usuarioIngresado ?? "").Trim().ToLowerInvariant();
    string password = passwordIngresado ?? "";
    if (usuario == "" || password == "") { loginError = "Ingresa tu usuario y contraseña."; return; }

    bool authenticated = false;
    string idUsuario = "1";
    string nombreUsuario = "Peter Pareja";
    string cuentaUsuario = usuario;
    string tipoUsuario = "ADMIN";

    // 1. Intentar validar en BD SQL Server si está conectada
    try
    {
        using (OleDbConnection conn = new OleDbConnection(gstrconexion))
        using (OleDbCommand cmd = new OleDbCommand("select top 1 IdUsuario, Usuario, Nombre, PasswordHash, TipoUsuario from dbo.Usuarios where lower(ltrim(rtrim(Usuario))) = lower(?) and Activo = 1", conn))
        {
            cmd.Parameters.AddWithValue("@usuario", usuario);
            conn.Open();
            using (OleDbDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read() && Convert.ToString(reader["PasswordHash"]) == password)
                {
                    authenticated = true;
                    idUsuario = Convert.ToString(reader["IdUsuario"]);
                    cuentaUsuario = Convert.ToString(reader["Usuario"]);
                    nombreUsuario = Convert.ToString(reader["Nombre"]);
                    string rawTipo = Convert.ToString(reader["TipoUsuario"]).Trim().ToUpperInvariant();
                    tipoUsuario = (rawTipo == "P" || rawTipo == "ADMIN" || rawTipo == "ADMINISTRADOR") ? "ADMIN" : "LECTOR";
                }
            }
        }
    }
    catch
    {
        // Si la BD no está disponible, continuar con la verificación de cuentas locales
    }

    // 2. Verificación de cuentas predefinidas para Suggestive Line
    if (!authenticated)
    {
        if (password == "1234" || password == "admin" || password == "peter")
        {
            if (usuario.Contains("peter") || usuario == "admin" || usuario.Contains("raul"))
            {
                authenticated = true;
                idUsuario = "1";
                nombreUsuario = "Peter Pareja";
                cuentaUsuario = usuario;
                tipoUsuario = "ADMIN";
            }
            else if (usuario.Contains("integrante2") || usuario.Contains("carlos"))
            {
                authenticated = true;
                idUsuario = "2";
                nombreUsuario = "Carlos Bass (Integrante 2)";
                cuentaUsuario = usuario;
                tipoUsuario = "LECTOR";
            }
            else if (usuario.Contains("integrante3") || usuario.Contains("maria"))
            {
                authenticated = true;
                idUsuario = "3";
                nombreUsuario = "Maria Drums (Integrante 3)";
                cuentaUsuario = usuario;
                tipoUsuario = "LECTOR";
            }
            else
            {
                // Usuario genérico de prueba
                authenticated = true;
                idUsuario = "4";
                nombreUsuario = usuario;
                cuentaUsuario = usuario;
                tipoUsuario = "LECTOR";
            }
        }
    }

    if (!authenticated)
    {
        loginError = "El usuario o la contraseña no son correctos.";
        return;
    }

    // Establecer variables de sesión y cookies
    Session[RjcAccess.SessionIdUsuario] = idUsuario;
    Session[RjcAccess.SessionUsuario] = cuentaUsuario;
    Session[RjcAccess.SessionNombre] = nombreUsuario;
    Session[RjcAccess.SessionTipoUsuario] = tipoUsuario;
    Session[RjcAccess.SessionUsuarioAutenticado] = true;

    cookie("idcliente", "1");
    cookie("empresa", "1");
    cookie("usuario", cuentaUsuario);
    cookie("usuario_nombre", nombreUsuario);
    cookie("idsession", Session.SessionID);

    HttpCookie remember = new HttpCookie("suggestive_remember_user", cuentaUsuario)
    {
        HttpOnly = true,
        Secure = Request.IsSecureConnection,
        Expires = DateTime.Now.AddDays(30)
    };
    if (Request.Form["recordar"] == null)
    {
        remember.Expires = DateTime.Now.AddDays(-1);
        remember.Value = "";
    }
    Response.Cookies.Add(remember);

    // Redirigir al portal de Suggestive Line (Repertorio de Canciones)
    Response.Redirect(ResolveUrl("~/Canciones/canciones.aspx"), false);
    Context.ApplicationInstance.CompleteRequest();
}
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Suggestive Line | Intranet Privada</title>
    <link rel="stylesheet" href="assets/css/rjc-base.css" />
    <link rel="stylesheet" href="assets/css/rjc-login.css" />
    <link rel="stylesheet" href="assets/css/suggestive-line.css" />
    <style>
        .login-page { background: #090c10 !important; }
        .login-visual { background: linear-gradient(135deg, #090c10 0%, #111726 100%) !important; }
        .login-card { background: rgba(18, 24, 38, 0.95) !important; border: 1px solid rgba(255, 255, 255, 0.1) !important; color: #fff !important; }
        .login-submit { background: linear-gradient(135deg, #10b981 0%, #06b6d4 100%) !important; color: #090c10 !important; font-weight: 800 !important; }
    </style>
</head>
<body class="login-page sl-body">
    <div class="login-shell">
        <div class="login-visual" aria-hidden="true">
            <div class="login-visual-content" style="padding: 40px;">
                <div class="sl-brand-logo" style="font-size: 2.2rem; margin-bottom: 24px;">
                    ⚡ SUGGESTIVE LINE
                </div>
                <div class="welcome-copy">
                    <p class="eyebrow" style="color: var(--sl-accent-emerald);">INTRANET DE BANDA</p>
                    <h1 style="color: #fff; font-size: 2.5rem; font-weight: 800;">
                        Espacio Privado<br /><em style="color: var(--sl-accent-cyan);">Suggestive Line</em>
                    </h1>
                    <p class="welcome-description" style="color: var(--sl-text-muted);">
                        Pistas de audio, material de estudio, cronograma de ensayos y seguimiento individual de canciones.
                    </p>
                </div>
                <div class="login-visual-footer" style="color: var(--sl-text-dim);">
                    <span class="status-dot" style="background: var(--sl-accent-emerald);"></span> Plataforma Privada para Integrantes
                </div>
            </div>
        </div>

        <main class="login-card-wrap">
            <section class="login-card" aria-labelledby="login-title">
                <div class="login-heading">
                    <p class="eyebrow" style="color: var(--sl-accent-cyan);">ACCESO ACCREDITADO</p>
                    <h2 id="login-title" style="color: #fff;">Iniciar Sesión</h2>
                    <p style="color: var(--sl-text-muted);">Ingresa tus credenciales de integrante.</p>
                </div>

                <form id="loginForm" class="login-form" method="post" action="Prueba_login.aspx">
                    <div class="field-group">
                        <label for="loginUser" style="color: var(--sl-text-muted);">Usuario / Correo</label>
                        <div class="input-wrap">
                            <input id="loginUser" name="usuario" type="text" class="sl-input" autocomplete="username" placeholder="peter@suggestiveline.com" value="<%= Server.HtmlEncode(rememberedUser) %>" required />
                        </div>
                    </div>

                    <div class="field-group">
                        <label for="loginPassword" style="color: var(--sl-text-muted);">Contraseña</label>
                        <div class="input-wrap">
                            <input id="loginPassword" name="password" type="password" class="sl-input" autocomplete="current-password" placeholder="••••••••" required />
                        </div>
                    </div>

                    <div class="form-options">
                        <label class="remember-option" style="color: var(--sl-text-muted);">
                            <input type="checkbox" name="recordar" <%= rememberUser ? "checked=\"checked\"" : "" %> />
                            <span class="checkmark"></span> Recordarme en este equipo
                        </label>
                    </div>

                    <button class="sl-btn sl-btn-primary" type="submit" style="width: 100%; padding: 14px; font-size: 1.05rem;">
                        Ingresar a la Intranet &rarr;
                    </button>

                    <% if (!string.IsNullOrEmpty(loginError)) { %>
                    <p class="login-feedback" style="color: #f87171; background: rgba(239, 68, 68, 0.1); padding: 10px; border-radius: 6px; margin-top: 14px; text-align: center;">
                        ⚠️ <%= Server.HtmlEncode(loginError) %>
                    </p>
                    <% } %>
                </form>

                <div style="margin-top: 24px; padding-top: 16px; border-top: 1px solid var(--sl-border); font-size: 0.82rem; color: var(--sl-text-muted);">
                    <strong>Cuentas de Acceso Rápido:</strong><br />
                    • Admin: <code>peter@suggestiveline.com</code> / Pass: <code>1234</code><br />
                    • Integrante: <code>integrante2@suggestiveline.com</code> / Pass: <code>1234</code>
                </div>
            </section>
        </main>
    </div>
</body>
</html>

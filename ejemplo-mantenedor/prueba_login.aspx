<%@ Page Language="C#" CodePage="65001" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#071008" />
    <title>Intranet RJC Software | Iniciar sesión</title>
    <link rel="stylesheet" href="assets/css/rjc-base.css" />
    <link rel="stylesheet" href="assets/css/rjc-login.css" />
</head>
<body class="login-page">
    <div class="login-shell">
        <div class="login-visual" aria-hidden="true">
            <canvas id="rjc-login-particles"></canvas>
            <div class="login-visual-content">
                <a class="login-brand" href="prueba_login.aspx" aria-label="RJC Software">
                    <img src="imgs/LOGO%20RJC%20SOFTWARE.png" alt="" onerror="this.style.display='none';this.nextElementSibling.style.display='inline'" />
                    <span>RJC SOFTWARE</span>
                </a>
                <div class="welcome-copy">
                    <p class="eyebrow">INTRANET CORPORATIVA</p>
                    <h1>Bienvenid@<br /><em>al Intranet de RJC</em></h1>
                    <p class="welcome-description">Todo lo que necesitas para informarte, colaborar y trabajar mejor, en un solo lugar.</p>
                </div>
                <div class="login-visual-footer"><span class="status-dot"></span> Plataforma interna RJC Software</div>
            </div>
        </div>

        <main class="login-card-wrap">
            <section class="login-card" aria-labelledby="login-title">
                <div class="mobile-brand login-brand"><span>RJC SOFTWARE</span></div>
                <div class="login-heading">
                    <p class="eyebrow">ACCESO SEGURO</p>
                    <h2 id="login-title">Iniciar sesión</h2>
                    <p>Ingresa tus credenciales para acceder a la intranet.</p>
                </div>
                <form id="loginForm" class="login-form" method="post" action="">
                    <div class="field-group">
                        <label for="loginUser">Usuario</label>
                        <div class="input-wrap"><span class="field-icon" aria-hidden="true">◉</span><input id="loginUser" name="usuario" type="text" autocomplete="username" placeholder="Tu usuario" required /></div>
                    </div>
                    <div class="field-group">
                        <label for="loginPassword">Contraseña</label>
                        <div class="input-wrap"><span class="field-icon" aria-hidden="true">▣</span><input id="loginPassword" name="password" type="password" autocomplete="current-password" placeholder="Tu contraseña" required /><button class="password-toggle" type="button" aria-label="Mostrar contraseña" aria-pressed="false">Mostrar</button></div>
                    </div>
                    <div class="form-options"><label class="remember-option"><input type="checkbox" name="recordar" /><span class="checkmark"></span>Recordarme en este equipo</label><a href="#" id="forgotPassword">¿Olvidaste tu contraseña?</a></div>
                    <button class="login-submit" type="submit">Ingresar <span aria-hidden="true">→</span></button>
                    <p class="login-feedback" id="loginFeedback" role="status" aria-live="polite"></p>
                </form>
                <p class="login-help">¿Necesitas ayuda? <a href="mailto:soporte@rjcsoftware.cl">Contacta a soporte</a></p>
            </section>
            <footer class="login-footer">© 2024 RJC Software <span>•</span> Uso interno y confidencial</footer>
        </main>
    </div>
    <script src="assets/js/rjc-particles.js"></script>
    <script src="assets/js/rjc-login.js"></script>
</body>
</html>

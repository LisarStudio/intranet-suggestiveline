using System;
using System.Text;
using System.Web;

namespace SuggestiveLine
{
    public static class HeaderHelper
    {
        public static string RenderHeader(string activeMenu)
        {
            string userName = Convert.ToString(HttpContext.Current.Session[RjcAccess.SessionNombre]);
            if (string.IsNullOrEmpty(userName)) userName = Convert.ToString(HttpContext.Current.Session[RjcAccess.SessionUsuario]);
            if (string.IsNullOrEmpty(userName)) userName = "Peter (Suggestive Line)";

            string userRole = RjcAccess.IsAdmin() ? "ADMINISTRADOR BANDA" : "INTEGRANTE BANDA";
            string rootPath = HttpContext.Current.Request.ApplicationPath;
            if (!rootPath.EndsWith("/")) rootPath += "/";

            StringBuilder sb = new StringBuilder();
            sb.AppendLine("<header class='sl-header'>");
            sb.AppendLine("  <div class='container-fluid d-flex align-items-center justify-content-between' style='height: 80px; padding: 0 28px; display:flex; justify-content:space-between; align-items:center;'>");
            sb.AppendLine("    <div class='d-flex align-items-center gap-4' style='display:flex; align-items:center; gap:28px;'>");
            sb.AppendLine("      <a class='sl-brand-logo' href='" + rootPath + "Canciones/canciones.aspx' style='display:flex; align-items:center; gap:12px;'>");
            sb.AppendLine("        <img src='" + rootPath + "assets/img/logo_transparent.png' alt='Suggestive Line' style='height: 42px; filter: drop-shadow(0 0 10px rgba(16, 185, 129, 0.4));' onerror=\"this.style.display='none';this.nextElementSibling.style.display='inline';\" />");
            sb.AppendLine("        <span style='display:none; font-weight:800; color:#fff;'>SUGGESTIVE LINE</span>");
            sb.AppendLine("      </a>");
            sb.AppendLine("      <nav class='d-none d-md-flex align-items-center gap-2' style='display:flex; gap:10px;'>");
            
            sb.AppendLine("        <a class='sl-nav-link " + (activeMenu == "canciones" ? "active" : "") + "' href='" + rootPath + "Canciones/canciones.aspx'>🎵 Canciones</a>");
            sb.AppendLine("        <a class='sl-nav-link " + (activeMenu == "pistas" ? "active" : "") + "' href='" + rootPath + "Pistas/pistas.aspx'>🎧 Drive Pistas</a>");
            sb.AppendLine("        <a class='sl-nav-link " + (activeMenu == "estudio" ? "active" : "") + "' href='" + rootPath + "Contenido_estudio/estudio.aspx'>📚 Estudiar</a>");
            sb.AppendLine("        <a class='sl-nav-link " + (activeMenu == "cronograma" ? "active" : "") + "' href='" + rootPath + "Cronograma_banda/cronograma.aspx'>📅 Cronograma</a>");
            
            sb.AppendLine("      </nav>");
            sb.AppendLine("    </div>");
            
            sb.AppendLine("    <div class='d-flex align-items-center gap-3' style='display:flex; align-items:center; gap:16px;'>");
            sb.AppendLine("      <div class='user-chip d-flex align-items-center gap-2' style='display:flex; align-items:center; gap:12px;'>");
            sb.AppendLine("        <div class='text-end d-none d-sm-block' style='text-align:right;'>");
            sb.AppendLine("          <strong style='color:#fff; font-size: 0.9rem; display:block;'>" + HttpUtility.HtmlEncode(userName) + "</strong>");
            sb.AppendLine("          <span class='sl-badge " + (RjcAccess.IsAdmin() ? "sl-badge-grabacion" : "sl-badge-lista") + "' style='font-size: 0.65rem; padding: 2px 8px;'>" + userRole + "</span>");
            sb.AppendLine("        </div>");
            sb.AppendLine("        <div class='user-avatar' style='width:40px; height:40px; font-size: 13px; background: linear-gradient(135deg, #10b981, #06b6d4); color:#000; font-weight:800; border-radius:50%; display:grid; place-items:center; border:2px solid rgba(255,255,255,0.2);'>SL</div>");
            sb.AppendLine("      </div>");
            sb.AppendLine("      <a href='" + rootPath + "logout.aspx' class='sl-btn sl-btn-secondary' style='padding: 6px 12px; font-size: 0.8rem;' title='Cerrar Sesión'>🚪 Salir</a>");
            sb.AppendLine("    </div>");
            sb.AppendLine("  </div>");
            sb.AppendLine("</header>");

            return sb.ToString();
        }
    }
}

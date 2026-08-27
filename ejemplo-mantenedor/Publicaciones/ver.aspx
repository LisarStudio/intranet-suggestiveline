<%@ Page Language="C#" CodePage="65001" ValidateRequest="false" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script runat="server">
protected void Page_Load(object sender, EventArgs e)
{
    Response.ContentType = "text/html";
    Response.ContentEncoding = Encoding.UTF8;
    Response.Charset = "utf-8";
    try
    {
        valcookie();
        string id = Request.QueryString["id"] ?? "";
        if (!System.Text.RegularExpressions.Regex.IsMatch(id, "^\\d+$")) throw new Exception("Publicación no válida");
        XmlDocument pub = new XmlDocument();
        pub.LoadXml(query("select top 1 p.IdPublicacion,p.Titulo,p.Resumen,p.RutaJson,t.Nombre as TemaNombre,convert(varchar(19),p.FechaCreacion,120) as FechaCreacion from dbo.Publicaciones p left join dbo.Temas t on t.IdTema=p.IdTema where p.IdPublicacion=" + valida_datof(id) + " and p.Publicado=1", new OleDbConnection(gstrconexion), null));
        XmlElement row = pub.SelectSingleNode("tabla/fila") as XmlElement;
        if (row == null) throw new Exception("La publicación no existe o no está publicada");
        string html = "";
        string ruta = nodo(row, "RutaJson");
        if (!String.IsNullOrEmpty(ruta) && File.Exists(Server.MapPath(ruta)))
        {
            var data = new JavaScriptSerializer().DeserializeObject(File.ReadAllText(Server.MapPath(ruta), Encoding.UTF8)) as System.Collections.Generic.Dictionary<string, object>;
            if (data != null && data.ContainsKey("html")) html = Convert.ToString(data["html"]);
        }
        render(row, html);
    }
    catch (Exception ex) { Response.StatusCode = 404; Response.Write("<h1>" + Server.HtmlEncode(ex.Message) + "</h1>"); }
}

private void render(XmlElement row, string html)
{
    string title = Server.HtmlEncode(nodo(row, "Titulo"));
    string summary = Server.HtmlEncode(nodo(row, "Resumen"));
    string topic = Server.HtmlEncode(nodo(row, "TemaNombre"));
    string date = Server.HtmlEncode(nodo(row, "FechaCreacion"));
    bool admin = RjcAccess.IsAdmin();
    string menu = admin ? "../Menu_administrador/Menu_administrador.aspx" : "../Menu_Usuario_comun/Menu_Usuario_comun.aspx";
    string userName = Server.HtmlEncode(Convert.ToString(Session[RjcAccess.SessionNombre]));
    if (String.IsNullOrEmpty(userName)) userName = Server.HtmlEncode(Convert.ToString(Session[RjcAccess.SessionUsuario]));
    if (String.IsNullOrEmpty(userName)) userName = "Usuario";
    string areaName = Server.HtmlEncode(Convert.ToString(Session[RjcAccess.SessionAreaNombre]));
    if (String.IsNullOrEmpty(areaName)) areaName = admin ? "ADMIN" : "Ventas";
    StringBuilder s = new StringBuilder();
    s.Append("<!doctype html><html lang='es'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>").Append(title).Append(" | Intranet RJC</title>");
    s.Append("<link rel='stylesheet' href='../assets/css/rjc-base.css'><link rel='stylesheet' href='../assets/css/rjc-header.css'><style>");
    s.Append("body{background:#f4f7f4}.reader-shell{max-width:1080px;margin:28px auto 50px;padding:0 20px}.news-reader{background:#fff;border:1px solid #e0e8e1;border-radius:18px;padding:34px 64px 42px;box-shadow:0 8px 28px rgba(16,45,22,.08)}.news-kicker{margin:0 0 10px;color:#238b19;font-size:11px;font-weight:800;letter-spacing:.1em;text-transform:uppercase}.news-reader h1{margin:0 0 14px;color:#111;font-size:clamp(30px,5vw,54px);line-height:1.05;letter-spacing:-.035em}.news-reader-summary{margin:0;color:#59655c;font-size:19px;line-height:1.5}.news-reader .meta{margin-top:18px;color:#7a847d;font-size:12px}.news-reader-content{margin-top:30px;padding-top:28px;border-top:1px solid #e6ece7;color:#202620;font-size:17px;line-height:1.75}.news-reader-content img{display:block;width:auto;max-width:100%;height:auto;max-height:560px;margin:24px auto;border-radius:12px;cursor:zoom-in;box-shadow:0 4px 16px rgba(0,0,0,.12)}.news-reader-content p{margin:0 0 18px}.back-menu{display:inline-block;margin-top:30px;color:#188414;font-weight:800;text-decoration:none}.back-menu:hover{text-decoration:underline}.image-modal{display:none;position:fixed;inset:0;z-index:20;background:rgba(0,0,0,.82);align-items:center;justify-content:center;padding:24px}.image-modal.open{display:flex}.image-modal-box{max-width:95vw;max-height:95vh;text-align:center}.image-modal img{display:block;max-width:100%;max-height:78vh;margin:auto;border-radius:10px}.image-modal-close{position:fixed;top:18px;right:25px;color:#fff;font-size:32px;background:none;border:0;cursor:pointer}.whatsapp-share{display:inline-block;margin-top:15px;padding:10px 18px;border-radius:8px;background:#25d366;color:#fff;font-weight:800;text-decoration:none}@media(max-width:650px){.news-reader{padding:25px 22px 32px}.reader-shell{margin-top:15px;padding:0 10px}}");
    s.Append("</style></head><body><header class='rjc-header'><a class='rjc-brand' href='").Append(menu).Append("'><img src='../imgs/LOGO%20RJC%20SOFTWARE.png' alt='RJC Software - Soluciones a su alcance'><span class='rjc-brand-fallback'>RJC SOFTWARE</span></a><nav class='rjc-nav' aria-label='Áreas asignadas'><a class='rjc-nav-link' href='").Append(menu).Append("'>RJC</a><a class='rjc-nav-link active' href='").Append(menu).Append("#area'>Ventas</a>");
    if (admin) s.Append("<a class='rjc-nav-link' href='").Append(menu).Append("#area'>Soporte</a><a class='rjc-nav-link' href='").Append(menu).Append("#area'>Desarrollo</a>");
    s.Append("</nav><div class='header-actions'><div class='notifications-wrap'><button class='header-icon' type='button' data-notifications='true' aria-label='Notificaciones' aria-expanded='false' aria-controls='notificationsPanel'><span class='bell-icon' aria-hidden='true'></span><span class='notification-count'>3</span></button><div class='notifications-panel' id='notificationsPanel' role='region' aria-label='Notificaciones'></div></div><div class='user-menu-wrap'><button class='user-menu-trigger' id='userMenuTrigger' type='button' aria-expanded='false' aria-controls='userMenu'><div class='user-chip'><div class='user-copy'><strong>").Append(userName).Append("</strong><small>").Append(areaName).Append("</small></div><div class='user-avatar' aria-hidden='true'>US</div></div><span class='user-chevron'>&#8964;</span></button><div class='user-menu' id='userMenu'><a href='").Append(menu).Append("'>Volver al menú</a><span class='user-menu-separator'></span><a href='../logout.aspx'>Cerrar sesión</a></div></div></div></header><main class='reader-shell'><article class='news-reader'>");
    if (topic != "") s.Append("<p class='news-kicker'>").Append(topic).Append("</p>");
    s.Append("<h1>").Append(title).Append("</h1><p class='news-reader-summary'>").Append(summary).Append("</p><div class='meta'>").Append(date).Append("</div><section class='news-reader-content'>").Append(html).Append("</section><a class='back-menu' href='").Append(menu).Append("'>&lt; Volver al menú</a></article></main>");
    s.Append("<scr" + "ipt src='../assets/js/rjc-ui.js'></scr" + "ipt><scr" + "ipt src='../Menu_Usuario_comun/Menu_Usuario_comun.js'></scr" + "ipt>");
    s.Append("<scr" + "ipt>(function(){var b=document.querySelector('[data-notifications]'),p=document.getElementById('notificationsPanel');if(b&&p){p.innerHTML=\"<div class='notifications-heading'><strong>Notificaciones</strong><small>3 nuevas</small></div><div class='notification-item unread'><span class='notification-dot'></span><div><strong>Nueva publicación disponible</strong><p>Se publicó una nueva noticia.</p><time>Hace unos minutos</time></div></div>\";b.addEventListener('click',function(e){e.stopPropagation();p.classList.toggle('open');});document.addEventListener('click',function(e){if(!p.contains(e.target)&&e.target!==b)p.classList.remove('open');});}})();</scr" + "ipt>");
    s.Append("<div class='image-modal' id='imageModal' role='dialog' aria-modal='true'><button class='image-modal-close' type='button' aria-label='Cerrar'>&times;</button><div class='image-modal-box'><img id='modalImage' src='' alt=''><a id='whatsappShare' class='whatsapp-share' target='_blank' rel='noopener'>Compartir imagen por WhatsApp</a></div></div><scr" + "ipt>(function(){var modal=document.getElementById('imageModal'),image=document.getElementById('modalImage'),share=document.getElementById('whatsappShare');document.querySelectorAll('.news-reader-content img').forEach(function(img){img.addEventListener('click',function(){image.src=img.src;share.href='https://wa.me/?text='+encodeURIComponent('Mira esta imagen: '+img.src);modal.classList.add('open');});});modal.addEventListener('click',function(e){if(e.target===modal||e.target.classList.contains('image-modal-close'))modal.classList.remove('open');});document.addEventListener('keydown',function(e){if(e.key==='Escape')modal.classList.remove('open');});})();</scr" + "ipt></body></html>");
    s.Append("<scr" + "ipt>(function(){var b=document.querySelector('[data-notifications]');if(b){var c=b.cloneNode(true);b.parentNode.replaceChild(c,b);}})();</scr" + "ipt>");
    Response.Write(s.ToString().Replace("\u00C3\u00BA", "\u00FA").Replace("\u00C3\u00B3", "\u00F3").Replace("\u00C3\u00AD", "\u00ED").Replace("\u00C3\u00A1", "\u00E1"));
}
</script>

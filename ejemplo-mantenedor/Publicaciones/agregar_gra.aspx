<%@ Page Language="C#" Debug="true" CodePage="65001" ValidateRequest="false" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        if (!RjcAccess.IsAdmin()) throw new Exception("Solo los administradores pueden crear publicaciones");
        string idtema = Request.Form["txtidtema"], titulo = Request.Form["txttitulo"], resumen = Request.Form["txtresumen"], html = limpiar_contenido(Request.Form["txtcontenido"]), idusuario = Convert.ToString(Session[RjcAccess.SessionIdUsuario]), publicado = Request.Form["txtpublicado"], areas = Request.Form["txtareas"];
        validar(idtema, titulo, resumen, html, idusuario, publicado);
        int id = insertar_publicacion(idtema, titulo.Trim(), resumen.Trim(), "pendiente", idusuario, publicado);
        string ruta = guardar_json(id, titulo.Trim(), resumen.Trim(), html);
        modifica_publicacion(id.ToString(), idtema, titulo.Trim(), resumen.Trim(), ruta, idusuario, publicado);
        guardar_areas_publicacion(id.ToString(), Request.Form.GetValues("txtareas"));
        guardar_portada(Request.Files["txtportada"], id.ToString());
        msg("Publicaci\u00F3n grabada correctamente");
    }
    catch (Exception ex) { msg(ex.Message); }
}

public void validar(string idtema, string titulo, string resumen, string html, string idusuario, string publicado)
{
    if (!String.IsNullOrEmpty(idtema) && !System.Text.RegularExpressions.Regex.IsMatch(idtema, "^\\d+$")) throw new Exception("Seleccione un tema v\u00E1lido");
    if (String.IsNullOrWhiteSpace(titulo)) throw new Exception("Ingrese el t\u00EDtulo");
    if (titulo.Trim().Length > 200) throw new Exception("El título no puede superar 200 caracteres");
    if (String.IsNullOrWhiteSpace(resumen)) throw new Exception("Ingrese el resumen");
    if (resumen.Trim().Length > 1000) throw new Exception("El resumen no puede superar 1000 caracteres");
    if (String.IsNullOrWhiteSpace(html)) throw new Exception("Ingrese el contenido de la publicaci\u00F3n");
    if (String.IsNullOrEmpty(idusuario) || !System.Text.RegularExpressions.Regex.IsMatch(idusuario, "^\\d+$")) throw new Exception("Seleccione el usuario creador");
    if (publicado != "0" && publicado != "1") throw new Exception("Seleccione el estado");
}

public string guardar_json(int id, string titulo, string resumen, string html)
{
    string dir = Server.MapPath("contenido"); if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
    string ruta = "contenido/publicacion_" + id + ".json";
    var data = new System.Collections.Generic.Dictionary<string, object>(); data["titulo"] = titulo; data["resumen"] = resumen; data["html"] = html; data["actualizado"] = DateTime.Now.ToString("s");
    File.WriteAllText(Server.MapPath(ruta), new JavaScriptSerializer().Serialize(data), Encoding.UTF8); return ruta;
}
public void guardar_portada(System.Web.HttpPostedFile archivo, string id)
{
    if (archivo == null || archivo.ContentLength == 0) return;
    if (archivo.ContentLength > 5242880) throw new Exception("La imagen de portada no puede superar los 5 MB");
    string nombre = Path.GetFileName(archivo.FileName ?? ""), ext = Path.GetExtension(nombre).ToLowerInvariant();
    if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp") throw new Exception("La portada debe ser JPG, PNG o WEBP");
    string dir = Server.MapPath("archivos/" + id); if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
    string fisico = Guid.NewGuid().ToString("N") + ext, ruta = "archivos/" + id + "/" + fisico, completo = Path.Combine(dir, fisico);
    try { archivo.SaveAs(completo); insertar_archivo(id, nombre, ruta, "IMAGEN", "1"); }
    catch { if (File.Exists(completo)) File.Delete(completo); throw; }
}
public void msg(string m) { Response.ContentType = "text/html"; Response.ContentEncoding = Encoding.UTF8; writexml("<documento><mensaje>" + System.Security.SecurityElement.Escape(m) + "</mensaje></documento>", "mensaje.xsl"); }
</script>

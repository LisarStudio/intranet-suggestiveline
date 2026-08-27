<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    try
    {
        valcookie(); string id = Request.Form["txtidpublicacion"];
        if (String.IsNullOrEmpty(id) || !System.Text.RegularExpressions.Regex.IsMatch(id, "^\\d+$")) throw new Exception("Publicación inválida");
        if (Request.Files.Count == 0) throw new Exception("Seleccione al menos un archivo");
        XmlDocument pub = new XmlDocument(); pub.LoadXml(search_publicacion_id(id));
        if (pub.SelectNodes("tabla/fila").Count == 0) throw new Exception("La publicación no existe");
        for (int i = 0; i < Request.Files.Count; i++) guardar(Request.Files[i], id);
        Response.Redirect("modificar.aspx?txtid=" + id);
    }
    catch (Exception ex) { mensaje_error(ex.Message, "buscar.aspx"); }
}

public void guardar(HttpPostedFile archivo, string id)
{
    string nombre = Path.GetFileName(archivo.FileName ?? "").Trim();
    if (nombre == "" || nombre.Length > 255) throw new Exception("Nombre de archivo inválido");
    if (archivo.ContentLength <= 0 || archivo.ContentLength > 20971520) throw new Exception("Cada archivo debe pesar entre 1 byte y 20 MB");
    string ext = Path.GetExtension(nombre).ToLowerInvariant(); string tipo = tipo_archivo(ext);
    string[] permitidos = { ".pdf", ".jpg", ".jpeg", ".png", ".gif", ".webp", ".doc", ".docx", ".xls", ".xlsx", ".ppt", ".pptx", ".txt", ".zip" };
    if (Array.IndexOf(permitidos, ext) < 0) throw new Exception("Formato de archivo no permitido: " + ext);
    string dir = Server.MapPath("archivos/" + id); if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
    string fisico = Guid.NewGuid().ToString("N") + ext; string ruta = "archivos/" + id + "/" + fisico; string completo = Path.Combine(dir, fisico);
    try { archivo.SaveAs(completo); insertar_archivo(id, nombre, ruta, tipo, "0"); }
    catch { if (File.Exists(completo)) File.Delete(completo); throw; }
}

public string tipo_archivo(string ext) { if (ext == ".pdf") return "PDF"; if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".gif" || ext == ".webp") return "IMAGEN"; return "OTRO"; }
</script>

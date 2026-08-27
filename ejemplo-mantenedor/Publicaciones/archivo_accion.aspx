<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    try
    {
        valcookie(); string id = Request.Form["txtidpublicacion"], idarchivo = Request.Form["txtidarchivo"], accion = Request.Form["accion"];
        if (!RegexValido(id) || !RegexValido(idarchivo)) throw new Exception("Identificador inválido");
        XmlDocument xml = new XmlDocument(); xml.LoadXml(search_archivo_id(idarchivo)); XmlNode fila = xml.SelectSingleNode("tabla/fila");
        if (fila == null || fila["IdPublicacion"] == null || fila["IdPublicacion"].InnerText != id) throw new Exception("El archivo no pertenece a la publicación");
        if (accion == "portada") { if (fila["TipoArchivo"] == null || fila["TipoArchivo"].InnerText != "IMAGEN") throw new Exception("Solo una imagen puede ser portada"); marcar_portada(idarchivo, id); }
        else if (accion == "eliminar") { string ruta = fila["RutaArchivo"].InnerText; eliminar_archivo(idarchivo, id); string path = Server.MapPath(ruta); if (File.Exists(path)) File.Delete(path); }
        else throw new Exception("Acción no válida");
        Response.Redirect("modificar.aspx?txtid=" + id);
    }
    catch (Exception ex) { mensaje_error(ex.Message, "buscar.aspx"); }
}
public bool RegexValido(string valor) { return valor != null && System.Text.RegularExpressions.Regex.IsMatch(valor, "^\\d+$"); }
</script>

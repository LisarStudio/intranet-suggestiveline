<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string id = Request.Form["txtid"] ?? Request.QueryString["txtid"];
        if (String.IsNullOrEmpty(id)) throw new Exception("Falta el identificador de la publicación");
        XmlDocument d = new XmlDocument();
        d.LoadXml("<documento>" + search_temas_publicacion() + search_usuarios_publicacion() + search_areas_publicacion() + search_areas_de_publicacion(id) + search_publicacion_id(id) + "</documento>");
        XmlElement c = d.CreateElement("contenido");
        string ruta = d.SelectSingleNode("documento/tabla/fila/RutaJson").InnerText;
        if (!String.IsNullOrEmpty(ruta) && System.IO.File.Exists(Server.MapPath(ruta)))
        {
            var o = new System.Web.Script.Serialization.JavaScriptSerializer().DeserializeObject(System.IO.File.ReadAllText(Server.MapPath(ruta), Encoding.UTF8)) as System.Collections.Generic.Dictionary<string, object>;
            c.InnerText = o != null && o.ContainsKey("html") ? Convert.ToString(o["html"]) : "";
        }
        d.DocumentElement.AppendChild(c);
        writexml(d.OuterXml, "modificar.xsl");
    }
    catch (Exception ex) { mensaje_error(ex.Message, "buscar.aspx"); }
}
</script>

<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.Security" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentType = "text/html";
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string titulo = Request.Form["txttitulo_bus"] ?? Request.QueryString["buscar"] ?? "";
        string idtema = Request.Form["txtidtema_bus"] ?? "";
        string publicado = Request.Form["txtpublicado_bus"] ?? "";
        string xml = "<documento><filtros><titulo>" + SecurityElement.Escape(titulo) + "</titulo><idtema>" + SecurityElement.Escape(idtema) + "</idtema><publicado>" + SecurityElement.Escape(publicado) + "</publicado></filtros>" + search_temas_publicacion() + search_publicaciones(titulo, idtema, publicado) + "</documento>";
        writexml(xml, "buscar.xsl");
    }
    catch (Exception ex)
    {
        mensaje_error(ex.Message, "publicaciones.aspx");
    }
}
</script>

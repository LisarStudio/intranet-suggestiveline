<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="usuarios_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string id = Request.Form["txtid"];
        if (id == null) { Response.Write("txtid nulo"); return; }
        string puedePassword = usuario_actual_es_administrador() ? "1" : "0";
        writexml("<documento><permisos><puede_modificar_password>" + puedePassword + "</puede_modificar_password></permisos>" + search_usuario_id(id) + tablas_xml(search_areas_usuario(), "areas") + tablas_xml(search_areas_de_usuario(id), "usuarioareas") + "</documento>", "modificar.xsl");
    }
    catch (Exception ex) { mensaje_error(ex.Message, "buscar.aspx"); }
}
</script>

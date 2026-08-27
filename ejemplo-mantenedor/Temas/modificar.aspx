<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="temas.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string id = Request.Form["txtid"];
        if (id == null) { Response.Write("txtid nulo"); return; }
        writexml("<documento>" + search_areas_tema() + search_tema_id(id) + "</documento>", "modificar.xsl");
    }
    catch (Exception ex) { mensaje_error(ex.Message, "buscar.aspx"); }
}
</script>

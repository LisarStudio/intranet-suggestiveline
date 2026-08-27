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
    try { valcookie(); string usuario=Request.Form["txtusuario_bus"]??"", nombre=Request.Form["txtnombre_bus"]??"", tipo=Request.Form["txttipousuario_bus"]??"", activo=Request.Form["txtactivo_bus"]??""; string xml="<documento><filtros><usuario>"+usuario+"</usuario><nombre>"+nombre+"</nombre><tipousuario>"+tipo+"</tipousuario><activo>"+activo+"</activo></filtros>"+search_usuarios(usuario,nombre,tipo,activo)+"</documento>"; writexml(xml,"buscar.xsl"); }
    catch (Exception ex) { mensaje_error(ex.Message, "main.aspx"); }
}
</script>

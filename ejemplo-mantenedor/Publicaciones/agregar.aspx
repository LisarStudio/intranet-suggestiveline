<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">public void Page_Load(Object sender,EventArgs E){Response.ContentEncoding=Encoding.UTF8;try{valcookie();writexml("<documento>"+search_temas_publicacion()+search_usuarios_publicacion()+search_areas_publicacion()+"</documento>","agregar.xsl");}catch(Exception ex){mensaje_error(ex.Message,"buscar.aspx");}}</script>

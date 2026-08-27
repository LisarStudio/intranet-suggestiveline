<%@ Page Language="C#" Debug="true" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>

<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="concepto_colegio.aspx" -->
<script language="C#" runat="server">

// Carga los datos necesarios para los combos de la pantalla de agregar.
public void Page_Load(Object sender, EventArgs E)
{
   try
   {
      valcookie();
      // Las funciones de búsqueda retornan XML y se incorporan al documento.
      string strxml = "<documento>";
      strxml += search_combo_libro();
      strxml += search_combo_liquidacion()
         .Replace("<tabla>", "<liquidacion>")
         .Replace("</tabla>", "</liquidacion>");
      strxml += "</documento>";

      writexml(strxml, "agregar.xsl");
   }
   catch (Exception ex)
   {
      mensaje_error(ex.Message, "buscar.aspx");
   }
}
</script>

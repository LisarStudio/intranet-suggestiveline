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

// Carga el concepto seleccionado y los combos para modificarlo.
public void Page_Load(Object sender, EventArgs E)
{
   try
   {
      valcookie();
      string strid = Request.Form["txtid"];
      if (strid == null)
      {
         Response.Write("txtid nulo");
         return;
      }
      // El XML se arma como string, igual que en el módulo original.
      string strxml = "<documento>";
      strxml += search_concepto_colegio_id(strid);
      strxml += search_combo_libro()
         .Replace("<tabla>", "<tabla_libros>")
         .Replace("</tabla>", "</tabla_libros>");
      strxml += search_combo_liquidacion()
         .Replace("<tabla>", "<liquidacion>")
         .Replace("</tabla>", "</liquidacion>");
      strxml += "</documento>";

      writexml(strxml, "modificar.xsl");
   }
   catch (Exception ex)
   {
      mensaje_error(ex.Message, "buscar.aspx");
   }
}
</script>

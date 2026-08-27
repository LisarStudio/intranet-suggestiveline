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

// Lista conceptos usando los filtros enviados desde buscar.xsl.
public void Page_Load(Object sender, EventArgs E)
{
   try
   {
      valcookie();
      // El nombre y el estado son opcionales; el tipo se valida en la pantalla.
      string strnombre_bus = Request.Form["txtnombre_bus"];
      string strtipo_bus = Request.Form["txttipo_bus"];
      string stractivo_bus = Request.Form["txtactivo_bus"];

      if (strnombre_bus == null) strnombre_bus = "";
      if (strtipo_bus == null) strtipo_bus = "";
      if (stractivo_bus == null) stractivo_bus = "";
      // El XML se arma como string, siguiendo el patrón utilizado por afp.
      string strxml = "<documento>";
      strxml += "<filtros>";
      strxml += "<nombre>" + strnombre_bus + "</nombre>";
      strxml += "<tipo>" + strtipo_bus + "</tipo>";
      strxml += "<activo>" + stractivo_bus + "</activo>";
      strxml += "</filtros>";
      strxml += search_concepto_colegio(
         strnombre_bus, strtipo_bus, stractivo_bus);
      strxml += "</documento>";

//Response.Write(strxml);

      writexml(strxml, "buscar.xsl");
   }
   catch (Exception ex)
   {
      mensaje_error(ex.Message, "main.aspx");
   }
}
</script>

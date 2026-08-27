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

// Recibe el formulario de modificación y actualiza el concepto.
public void Page_Load(Object sender, EventArgs E)
{
   try
   {
      valcookie();

      // Identificador y datos principales del concepto.
      string strid = Request.Form["txtid"];
      string strnombre = Request.Form["txtnombre"];
      string strtipo = Request.Form["txttipo_movimiento"];
      string strusa = Request.Form["txtusa_fondo"];

      // Libros asociados a cada fondo.
      string strgeneral = Request.Form["txtid_libro_colegio_general"];
      string strsep = Request.Form["txtid_libro_colegio_sep"];
      string strpie = Request.Form["txtid_libro_colegio_pie"];
      string strproretencion = Request.Form["txtid_libro_colegio_proretencion"];
      string strinternado = Request.Form["txtid_libro_colegio_internado"];
      string strrefuerzo = Request.Form["txtid_libro_colegio_refuerzo"];
      string strsinfondo = Request.Form["txtid_libro_colegio_sin_fondo"];

      // Características del concepto.
      string strperiodicidad = Request.Form["txttipo_periodicidad"];
      string strmes = Request.Form["txtmes"];
      string stranio = Request.Form["txtanio"];
      string strcampo = Request.Form["txtcampo_liquidacion"];
      string strimponible = Request.Form["txtimponible"];
      string strtributable = Request.Form["txttributable"];
      string strpersonal = Request.Form["txttipo_personal"];
      string strsistema = Request.Form["txtsistema"];
      string strorigen = Request.Form["txtorigen"];
      string strrendible = Request.Form["txtes_rendible"];
      string strorden = Request.Form["txtorden"];
      string stractivo = Request.Form["txtactivo"];
      string strproporcional = Request.Form["txtproporcional"];
      string strcoltrabajador = Request.Form["txtcol_trabajador"];
      if (strproporcional == null || strproporcional == "") strproporcional = "S";
      if (strcoltrabajador == null) strcoltrabajador = "";

      if (strid == null || strid == "")
         throw new Exception("Falta id del concepto");

      if (strnombre == null || strnombre.Trim() == "")
         throw new Exception("Ingrese nombre");

      if (strtipo == null || strtipo == "")
         throw new Exception("Seleccione tipo de movimiento");

      // Aplica las reglas de fondos y periodicidad antes de actualizar.
      if (strusa == "N")
      {
         strgeneral = "";
         strsep = "";
         strpie = "";
         strproretencion = "";
         strinternado = "";
         strrefuerzo = "";
      }
      else
      {
         strsinfondo = "";
      }

      if (strperiodicidad == "M")
      {
         strmes = "";
         stranio = "";
      }

      // Permite modificar el mismo nombre, pero no duplicarlo en otro id.
      string strbusqueda = search_concepto_colegio(strnombre, "", "");
      XmlDocument oxmlneg = new XmlDocument();
      oxmlneg.LoadXml(strbusqueda);

      foreach (XmlNode onodo in oxmlneg.SelectNodes("tabla/fila/id_concepto"))
      {
         if (onodo.InnerText != strid)
            throw new Exception("Ya existe otro concepto con ese nombre");
      }

      modifica_concepto_colegio(
         strid, strnombre, strtipo, strusa,
         strgeneral, strsep, strpie, strproretencion,
         strinternado, strrefuerzo, strsinfondo,
         strperiodicidad, strmes, stranio, strcampo,
         strimponible, strtributable, strpersonal, strsistema,
         strorigen, strrendible, strorden, stractivo,
         strproporcional, strcoltrabajador);

      msg("Concepto modificado");
   }
   catch (Exception ex)
   {
      msg(ex.Message);
   }
}

// Muestra el resultado de la operación usando la plantilla de mensajes.
public void msg(string strmensaje)
{
   writexml(
      "<documento><mensaje>" + strmensaje + "</mensaje></documento>",
      "mensaje.xsl");
}

</script>

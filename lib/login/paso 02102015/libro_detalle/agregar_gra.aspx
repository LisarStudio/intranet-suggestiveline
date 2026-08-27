<%@ Page Language="C#" Debug="true" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Net" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Globalization" %>

<%@ Import Namespace="rjc" %>
<%@ Import Namespace="fe" %>

<!-- #include file="../lib/lib_xml.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E) 
{  
   try
   {
   	
		valcookie();
		
		string strid_libro=getcookie("id_libro");
		if (strid_libro==null || strid_libro=="")
		{
			Response.Write("id_libro nulo");
			return;
		}
	
		//leer los campos
		string strfecha = Request.Form["txtfecha"];
		string strid_tablon_tipo_doc = Request.Form["txtid_tablon_tipo_doc"];
		string strfolio = Request.Form["txtfolio"];
		string strrut = Request.Form["txtrut"];
		string strdvr = Request.Form["txtdvr"];
		string strrazon_social = Request.Form["txtrazon_social"];
		string strmonto_exento = Request.Form["txtmonto_exento"];
		string strmonto_neto = Request.Form["txtmonto_neto"];
		string strporcentaje_iva = Request.Form["txtporcentaje_iva"];
		string strmonto_iva = Request.Form["txtmonto_iva"];
		string strmonto_total = Request.Form["txtmonto_total"];
		string strmonto_otro_imp_no_recuperable = Request.Form["txtmonto_otro_imp_no_recuperable"];
		string stranulado = Request.Form["txtanulado"];
		string stractivo_fijo = Request.Form["txtactivo_fijo"];
		string strmonto_activo_fijo = Request.Form["txtmonto_activo_fijo"];
		string striva_activo_fijo = Request.Form["txtiva_activo_fijo"];
		string strid_tablon_no_recuperable = Request.Form["txtid_tablon_no_recuperable"];
		string strfecha_creacion = getdate();
		string strfecha_modificacion = getdate();
		string striva_uso_comun = Request.Form["txtiva_uso_comun"];

		
		//impuestoa
		string strxmlimpuestos = "<tabla>";
		for (int i = 1; i <= 3; i++)
        {
			strxmlimpuestos += lee_impuesto(i);
	
        }
		strxmlimpuestos += "</tabla>";

				
       int graba=grabar(
			strid_libro,
			strfecha,
			strid_tablon_tipo_doc,
			strfolio,
			strrut,
			strdvr,
			strrazon_social,
			strmonto_exento,
			strmonto_neto,
			strporcentaje_iva,
			strmonto_iva,
			strmonto_total,
			strmonto_otro_imp_no_recuperable,
			stranulado,
			stractivo_fijo,
			strmonto_activo_fijo,
			striva_activo_fijo,
			strid_tablon_no_recuperable,
			strfecha_creacion,
			strfecha_modificacion,
			striva_uso_comun,
			strxmlimpuestos
	   );

	   //Response.Write("ok");
	   if (graba>0)
	   {
		   msg("Documento grabado");
	   }
	   else
	   {
		   msg("Documento no grabado");
	   
	   }

   }
   catch(Exception ex)
   {
		msg(ex.Message);
		Response.Write(ex.StackTrace);
   }
}

public void msg(string strmensaje)
{
   writexml("<documento><mensaje>" + strmensaje + "</mensaje></documento>","mensaje.xsl");

}


public int grabar(
	string strid_libro,
	string strfecha,
	string strid_tablon_tipo_doc,
	string strfolio,
	string strrut,
	string strdvr,
	string strrazon_social,
	string strmonto_exento,
	string strmonto_neto,
	string strporcentaje_iva,
	string strmonto_iva,
	string strmonto_total,
	string strmonto_otro_imp_no_recuperable,
	string stranulado,
	string stractivo_fijo,
	string strmonto_activo_fijo,
	string striva_activo_fijo,
	string strid_tablon_no_recuperable,
	string strfecha_creacion,
	string strfecha_modificacion,
	string striva_uso_comun,
	string strxmlimpuestos

)
{
	LibroDetNeg oneg = new LibroDetNeg(gstrconexion);
	/*
	Response.Write("-id_libro:" + strid_libro);
	Response.Write("-strfolio:" + strfolio);
	Response.Write("-strid_tablon_tipo_doc:" + strid_tablon_tipo_doc);
	Response.Write("-strrut:" + strrut);
	*/
	rjc.Xml oxmlneg =	oneg.search(
		strid_libro, 
		"", 
		strfolio, 
		strid_tablon_tipo_doc, 
		strrut, 
		"10",
		"",
		""
	);
	if (oxmlneg.count()>0)
	{
		throw new Exception("Documento ya fue ingresado en los libros" );
	}

	if (strid_tablon_no_recuperable.Length==0) strid_tablon_no_recuperable="null";
	if (stranulado!="N" && stranulado!="S") stranulado="N";
	if (stractivo_fijo!="N" && stractivo_fijo!="S") stractivo_fijo="N";
	if (strid_tablon_tipo_doc.Length==0) strid_tablon_tipo_doc="null";
	if ( striva_uso_comun ==null || striva_uso_comun =="")  {  striva_uso_comun = "N";  }   
				
	StringBuilder ostrxml = new StringBuilder();
	rjc.Xml oxml = new rjc.Xml();
	ostrxml.Append("<tabla>");
	ostrxml.Append("<fila>");
	ostrxml.Append(oxml.xmlnode("id_libro_detalle",	"0"));
	
	ostrxml.Append(oxml.xmlnode("id_libro",	strid_libro));
	
	ostrxml.Append(oxml.xmlnode("fecha", strfecha));
	ostrxml.Append(oxml.xmlnode("id_tablon_tipo_doc", strid_tablon_tipo_doc));
	ostrxml.Append(oxml.xmlnode("folio", strfolio));
	ostrxml.Append(oxml.xmlnode("rut", strrut));
	ostrxml.Append(oxml.xmlnode("dvr", strdvr));
	ostrxml.Append(oxml.xmlnode("razon_social", strrazon_social));
	ostrxml.Append(oxml.xmlnode("monto_exento", "0"+strmonto_exento));
	ostrxml.Append(oxml.xmlnode("monto_neto", "0"+strmonto_neto));
	ostrxml.Append(oxml.xmlnode("porcentaje_iva", strporcentaje_iva));
	ostrxml.Append(oxml.xmlnode("monto_iva", "0"+strmonto_iva.Replace(".","")));
	ostrxml.Append(oxml.xmlnode("monto_total", "0"+strmonto_total));
	ostrxml.Append(oxml.xmlnode("monto_otro_imp_no_recuperable", "0"+strmonto_otro_imp_no_recuperable));
	ostrxml.Append(oxml.xmlnode("anulado", stranulado));
	ostrxml.Append(oxml.xmlnode("activo_fijo", stractivo_fijo));
	ostrxml.Append(oxml.xmlnode("monto_activo_fijo", "0"+strmonto_activo_fijo));
	ostrxml.Append(oxml.xmlnode("iva_activo_fijo", "0"+striva_activo_fijo));
	ostrxml.Append(oxml.xmlnode("id_tablon_no_recuperable", strid_tablon_no_recuperable));
	ostrxml.Append(oxml.xmlnode("fecha_creacion", strfecha_creacion));
	ostrxml.Append(oxml.xmlnode("fecha_modificacion", strfecha_modificacion));
	ostrxml.Append(oxml.xmlnode("id_usuario_creacion", gstrusuario));
	ostrxml.Append(oxml.xmlnode("id_usuario_modificacion", gstrusuario));
	ostrxml.Append(oxml.xmlnode("iva_uso_comun", striva_uso_comun));

	
	ostrxml.Append("</fila>");
	ostrxml.Append("</tabla>");
	
	//Response.Write(strxmlimpuestos);
	//Response.Write(ostrxml.ToString());
	return oneg.agregar_graba(ostrxml.ToString(), strxmlimpuestos);
	//return 1;
}

public string lee_impuesto(int i)
{

	string strid_impuestos = Request.Form["txtid_impuestos"+ i.ToString()];
	string strmonto = Request.Form["txtmonto"+ i.ToString()];
	string strtasa = Request.Form["txttasa"+ i.ToString()];

	    				
	string strsalida = "";
	if((strid_impuestos != "")  && (strmonto != "" && strmonto != "0") && (strtasa != "" && strtasa != "0,00"))
	{			                          
		   
		string strlinea_detalle = "<fila>";
		strlinea_detalle+= "<id_impuestos>"+strid_impuestos + "</id_impuestos>";
		strlinea_detalle+= "<monto>0"+fbase(strmonto) + "</monto>";
		strlinea_detalle+= "<tasa>0"+fbase(strtasa) + "</tasa>";
	
		strlinea_detalle += "</fila>";
		strsalida  = strlinea_detalle;
	}
	else
	{
	   strsalida = "";
	}

	return(strsalida);
}


string fbase(string strnumero)
{
	return strnumero.Replace(".","").Replace(",",".");
}


	
</script>


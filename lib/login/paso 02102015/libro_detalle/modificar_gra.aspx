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

		
		//impuesto
		string strxmlimpuesto = "<tabla>";
		for (int i = 1; i <= 3; i++)
        {
			strxmlimpuesto += lee_impuesto(i);
	
        }
		strxmlimpuesto += "</tabla>";
		
		
		string strid_libro_detalle        	= Request.Form["txtid_libro_detalle"];
		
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
		string strfecha_creacion = Request.Form["txtfecha_creacion"];
		string strfecha_modificacion = getdate();
		string strusuario_creacion = Request.Form["txtid_usuario_creacion"];
		string strusuario_modificacion = gstrusuario;
		string striva_uso_comun = Request.Form["txtiva_uso_comun"];

		if ( striva_uso_comun ==null || striva_uso_comun =="")  {  striva_uso_comun = "N";  }   
		if ( strmonto_activo_fijo ==null || strmonto_activo_fijo =="")  {  strmonto_activo_fijo = "0";  }   
		if ( striva_activo_fijo ==null || striva_activo_fijo =="")  {  striva_activo_fijo = "0";  }   
		

		
       int graba=grabar(
		    strid_libro_detalle,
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
			strusuario_creacion,
			strusuario_modificacion,
			strid_libro,
			striva_uso_comun,
			strxmlimpuesto
	   );

	   //Response.Write("ok");
	   if (graba>0)
	   {
		   msg("Documento modificado");
	   }
	   else
	   {
		   msg("Documento no modificado");
	   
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
	string strid_libro_detalle, 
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
	string strusuario_creacion,
	string strusuario_modificacion,
	string strid_libro,
	string striva_uso_comun,
	string strxmlimpuesto
	)
{

	if (strid_tablon_no_recuperable=="") strid_tablon_no_recuperable="null";
	if (stranulado=="") stranulado="N";
	if (stractivo_fijo=="") stractivo_fijo="N";
	if (strid_tablon_tipo_doc=="") strid_tablon_tipo_doc="null";
	
	LibroDetNeg oneg = new LibroDetNeg(gstrconexion);

	StringBuilder ostrxml = new StringBuilder();
	rjc.Xml oxml = new rjc.Xml();
	ostrxml.Append("<tabla>");
	ostrxml.Append("<fila>");
	ostrxml.Append(oxml.xmlnode("id_libro_detalle", strid_libro_detalle));
	ostrxml.Append(oxml.xmlnode("id_libro", strid_libro));
	
	ostrxml.Append(oxml.xmlnode("fecha", strfecha));
	ostrxml.Append(oxml.xmlnode("id_tablon_tipo_doc", strid_tablon_tipo_doc));
	ostrxml.Append(oxml.xmlnode("folio", strfolio));
	ostrxml.Append(oxml.xmlnode("rut", strrut));
	ostrxml.Append(oxml.xmlnode("dvr", strdvr));
	ostrxml.Append(oxml.xmlnode("razon_social", strrazon_social));
	ostrxml.Append(oxml.xmlnode("monto_exento","0" + fbase(strmonto_exento)));
	ostrxml.Append(oxml.xmlnode("monto_neto", "0" + fbase(strmonto_neto)));
	ostrxml.Append(oxml.xmlnode("porcentaje_iva", "0" + fbase(strporcentaje_iva)));
	ostrxml.Append(oxml.xmlnode("monto_iva", "0" + fbase(strmonto_iva)));
	ostrxml.Append(oxml.xmlnode("monto_total", "0" + fbase(strmonto_total)));
	ostrxml.Append(oxml.xmlnode("monto_otro_imp_no_recuperable", "0" + fbase(strmonto_otro_imp_no_recuperable)));
	ostrxml.Append(oxml.xmlnode("anulado", stranulado));
	ostrxml.Append(oxml.xmlnode("activo_fijo", stractivo_fijo));
	ostrxml.Append(oxml.xmlnode("monto_activo_fijo", "0" + fbase(strmonto_activo_fijo)));
	ostrxml.Append(oxml.xmlnode("iva_activo_fijo", "0" + fbase(striva_activo_fijo)));
	ostrxml.Append(oxml.xmlnode("id_tablon_no_recuperable", strid_tablon_no_recuperable));
	ostrxml.Append(oxml.xmlnode("fecha_creacion", strfecha_creacion));
	ostrxml.Append(oxml.xmlnode("fecha_modificacion", strfecha_modificacion));
	ostrxml.Append(oxml.xmlnode("id_usuario_creacion", strusuario_creacion));
	ostrxml.Append(oxml.xmlnode("id_usuario_modificacion", strusuario_modificacion));
	ostrxml.Append(oxml.xmlnode("iva_uso_comun", striva_uso_comun));
	
	ostrxml.Append("</fila>");
	ostrxml.Append("</tabla>");
	
	return oneg.modificar_graba(ostrxml.ToString(), strxmlimpuesto);
	
	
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


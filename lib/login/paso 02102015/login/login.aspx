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
		
		string stremail        	= Request.Form["txtemail"];
		string strclave      	= Request.Form["txtclave"];
		
		DateTime Hoy = DateTime.Today;
        string strfecha_actual = DateTime.Now.ToString("yyyyMMdd");

		string strfecha = get_param("fecha_vencimiento");
		string strfecha_formato = strfecha.Substring(6,2) + "-" + strfecha.Substring(4,2) + "-" + strfecha.Substring(0,4);
		
		string strxml = "<fecha>" + strfecha_formato + "</fecha>";
		
		int ingreso=0;
		string strmensaje = "";
		
		if(int.Parse(strfecha_actual)>int.Parse(strfecha))
		{
		  strmensaje = "SU LICENCIA A VENCIDO, NO PUEDE ACCEDER AL SISTEMA";
		}
		else
		{
			ingreso=login(stremail, strclave);
		}	
		

	   //Response.Write("ok");
	   if (ingreso>0)
	   {
		  Response.Redirect("../frames.aspx");
	   }
	   else
	   {
		   if(strmensaje=="")
		   {	   
		     msg("Usuario o Clave no validos", strxml);
		   }
		   else
		   { 
			  msg(strmensaje, strxml);
		   }
	   }
	   
   }
   catch(Exception ex)
   {
        string strxml = "";
		msg(ex.Message, strxml);
   }
}

public void msg(string strmensaje,string strxml)
{
   writexml("<documento><mensaje>" + strmensaje + "</mensaje>" + strxml + "</documento>","login.xsl");

}


public int login(string stremail, string strclave)
{
	if (stremail==null) stremail="";
	if (strclave==null) strclave="";
	UsuarioNeg oneg = new UsuarioNeg(gstrconexion);
	rjc.Xml oxmlneg =	oneg.search_email("",stremail);
	int intusuario=0;
	if (oxmlneg.count()>0)
	{
		string strclavebase= oxmlneg.get("clave");
		string strvigencia= oxmlneg.get("vigencia");
		if (strclavebase==strclave && strvigencia=="S")
		{			
			cookie("empresa",oxmlneg.get("id_empresa"));
			cookie("usuario",oxmlneg.get("id_usuario"));
			cookie("usuario_nombre",oxmlneg.get("nombre"));
			cookie("perfil",oxmlneg.get("id_perfil"));
			intusuario=1;
		}
	}
	
	return intusuario;
	
	
}









	
</script>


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
		
		cookie("empresa","");
		cookie("usuario","");
		cookie("usuario_nombre","");
		cookie("perfil","");
	   
		  Response.Redirect("../mainfrm.htm");
	   

   }
   catch(Exception ex)
   {
		msg(ex.Message);
   }
}

public void msg(string strmensaje)
{
   writexml("<documento><mensaje>" + strmensaje + "</mensaje></documento>","login2.xsl");

}











	
</script>


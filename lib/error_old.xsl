<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:decimal-format name="formato_numero" decimal-separator=',' grouping-separator='.' />
<xsl:template match="/">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
<title>Estimador Proyecto
</title>
<link href="../css/css_estilos.css" rel="stylesheet" type="text/css"/>
</head>
<body>


<form name="frmmensaje" method="post" action="agregar_cliente_gra.aspx">

<table width="400" border="0" cellspacing="0" cellpadding="0" bgcolor="#F4F4F4">
		<tr> 
			<td colspan="3" height="4" bgcolor="#ABABAB"> <img src="../images/block.gif" width="1" height="1" /></td>
		</tr>

                   <tr>
                      <td height="14" colspan="3" class="td2">Mensaje</td>
                    
                   </tr>
       <tr> 
			<td colspan="3" height="4"> <img src="../images/block.gif" width="1" height="1" /> </td>
		</tr>            
                   
      <tr>
      	<td>

<table width="400" border="0"  cellpadding="0" cellspacing="0" >
  
  <tr>
    <td class="txtnormal2" height="4"> <img src="../images/block.gif" width="1" height="10" />   </td>
    
  </tr>
  
  
  <tr>
    <td class="txtnormal2">    <xsl:value-of select="documento/mensaje"/>

    </td>
 
  <tr>
    <td class="txtnormal2" height="4"> <img src="../images/block.gif" width="10" height="10" />   </td>
    
  </tr>
    
  </tr>
  <tr>
    <td class="txtnormal2" align="center">
	  <input type="button" value="Aceptar" class="boton01" onclick="window.close();" border="0"/>
      
	  	<script language="javascript">
		
		function enviar()
		{
		
			frmmensaje.action="buscar.aspx";
			frmmensaje.submit();
		}
		
		

		
		</script>
	  </td>
	 </tr>
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="10" />   </td>
  </tr>

  </table>
</td>
</tr>
</table>

</form>

</body>
</html>


</xsl:template>
</xsl:stylesheet>

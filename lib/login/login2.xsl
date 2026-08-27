<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:decimal-format name="formato_numero" decimal-separator=',' grouping-separator='.' />
<xsl:template match="/">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
<meta name="Designer" content="" />
<meta name="description" content="" />
<meta name="keywords" content="" />
<title>Contabilidad
</title>
<link href="../css/css_estilos.css" rel="stylesheet" type="text/css"/>
<script src="../js/validar.js"></script>	

</head>
<body>


<form name="frmagregar" method="post" action="login2.aspx">



<table width="400" border="0" cellspacing="0" cellpadding="0" bgcolor="#F4F4F4">
		<tr> 
			<td colspan="3" height="4" bgcolor="#ABABAB"> <img src="../images/block.gif" width="1" height="1" /></td>
		</tr>

                   <tr>
                      <td height="14" colspan="3" class="td2">Inicio Sesión</td>
                    
                   </tr>
				 
       <tr> 
			<td colspan="3" height="4"> <img src="../images/block.gif" width="1" height="1" /> </td>
		</tr>            
                   
      <tr>
      	<td>

<table width="400" border="0"  cellpadding="0" cellspacing="0" >
  
  <tr>
    <td class="txtnormal2" height="4"> <img src="../images/block.gif" width="1" height="1" />   </td>
    
  </tr>
 <tr>
      <td class="txtnormal2">Empresa</td>
	  <td class="textnormal"> 			
	    <select name="txtempresa" id="txtempresa">		
		<option value="">Seleccione</option>	
		 <xsl:for-each select="documento/combo_empresa/tabla/fila">	
			<option >
			<xsl:attribute name="value"><xsl:value-of select="empresa"/></xsl:attribute>
			<xsl:value-of select="n_empresa"/>
			</option>
		</xsl:for-each>	
	    </select>		
	    <script>		
		 frmagregar.txtempresa.value="<xsl:value-of select="documento/empresa"/>";	
	   </script>		
      </td>			
  </tr>
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr> 
  
  <tr>
    <td class="txtnormal2">Login
    </td>
    <td class="textonormal">
        <input name="txtnombre" type="text" maxlength="100" onKeyPress="return valkeyx(this, 'observacion2',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('observacion2',100,event)" />
    </td>
    
  </tr>
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>
    <td class="txtnormal2">Contraseña
    </td>
    <td>
        <input name="txtclave" type="password" maxlength="10" onKeyPress="return valkeyx(this, 'observacion2',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('observacion2',50,event)" />
	</td>
    
  </tr>
  
  <tr>
    <td class="txtnormal2" height="10"> <img src="../images/block.gif" width="10" height="10" />   </td>
    
  </tr>
  
  <tr>
    <td width="27%" class="txtnormal2" align="center">
	  <input name="btningresar" type="button" class="boton01" value="Ingresar" onclick="ingresar()" />
	  
	</td>
	
   </tr>
  
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>
    <td class="txtnormal2" colspan="2"><xsl:value-of select="documento/mensaje"/>
    </td>
    
  </tr> 
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="10" />   </td>
  </tr>

  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>
<!--
  <tr>
    <td class="txtnormal2" colspan="2"><b>Si eres nuevo, <font color="red">registrate</font> &#32; <a href="../registro/agregar.aspx">aquí</a></b>
    </td>
    
  </tr> 
-->
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="10" />   </td>
  </tr>
  
</table>

</td>
</tr>
</table>
</form>

	<script language="javascript">
		function ingresar()
		{
			if (frmagregar.txtempresa.value=="")
			{
				alert("Seleccione un Empresa");
				return;
			}
			if (frmagregar.txtnombre.value=="")
			{
				alert("Ingrese Login");
				return;
			}
			frmagregar.action="login2.aspx";
			frmagregar.submit();
		}
		
		

		
		</script>
	  

</body>
</html>


</xsl:template>
</xsl:stylesheet>

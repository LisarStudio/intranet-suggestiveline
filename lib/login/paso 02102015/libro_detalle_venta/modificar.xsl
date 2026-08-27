<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:decimal-format name="formato_numero" decimal-separator=',' grouping-separator='.' />
<xsl:template match="/">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
<meta name="description" content="" />
<meta name="keywords" content="" />
<script src="../js/validar.js"></script>	
<title>Modificar Documento
</title>
<link href="../css/css_estilos.css" rel="stylesheet" type="text/css"/>
</head>
<body>

<script src="../js/validar.js"></script>


<form  name="frmagregar" method="post" action="modificar_gra.aspx">
	<table width="584" border="0" cellspacing="0" cellpadding="0" bgcolor="#F4F4F4">
	   <tr>
		  <td height="14" colspan="3" class="td2">LIBRO DE <xsl:value-of select="documento/libro/tabla/fila/tipo_libro"/> - PERIODO:<xsl:value-of select="substring(documento/libro/tabla/fila/periodo,1,4)"/>-<xsl:value-of select="substring(documento/libro/tabla/fila/periodo,5,2)"/></td>        
	   </tr> 
     </table>


		<input name="txtid" type="hidden"  maxlength="15" >
        	<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/id_libro"/></xsl:attribute>
        </input>


<table width="400" border="0" cellspacing="0" cellpadding="0" bgcolor="#F4F4F4">
		<tr> 
			<td colspan="3" height="4" bgcolor="#ABABAB"> <img src="../images/block.gif" width="1" height="1" /></td>
		</tr>

                   <tr>
                      <td height="14" colspan="3" class="td2">Información de Documento</td>
                    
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
    <td class="txtnormal2">Tipo Documento
    </td>
	<td class="textnormal"> 			
		<select name="txtid_tablon_tipo_doc" id="txtid_tablon_tipo_doc">		
			<option value="">Seleccione</option>	
			 <xsl:for-each select="documento/combo_tipo_doc/tabla/fila">	
				<option >
				<xsl:attribute name="value"><xsl:value-of select="id_tablon"/></xsl:attribute>
				<xsl:value-of select="nombre"/>
				</option>
			</xsl:for-each>	
		</select>		
		<script>		
			frmagregar.txtid_tablon_tipo_doc.value="<xsl:value-of select="documento/tabla/fila/id_tablon_tipo_doc"/>";	
		</script>		
	</td>			
  
	<td class="txtnormal2">Fecha
    </td>
    
	<td class="textonormal">		
		<input size="10" id="txtfecha"   name="txtfecha"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('fecha',10,event)" >	
			<xsl:attribute name="value"><xsl:value-of select="substring(documento/tabla/fila/fecha,9,2)"/>/<xsl:value-of select="substring(documento/tabla/fila/fecha,6,2)"/>/<xsl:value-of select="substring(documento/tabla/fila/fecha,1,4)"/></xsl:attribute>
		</input>	
	</td>	

	<td class="txtnormal2">Folio</td>
		<td class="textonormal">		
			<input size="10" id="txtfolio"   name="txtfolio"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/folio"/></xsl:attribute>
			</input>	
		</td>		
  	
  
  </tr>
  <tr>
    <td class="txtnormal2" height="4"> <img src="../images/block.gif" width="1" height="1" />   </td>
    
  </tr>
  <tr>
		
		<td class="txtnormal2">RUT</td>

		<td class="textonormal">		
			<input id="txtrut"   name="txtrut" size="8"   type="text" maxlength="8" onKeyPress="return valkeyx(this, 'entero',event) " onkeydown="limpiar_receptor();  
			return tabOnEnter(this, event)" onblur="valtexto2('numero',8,event); buscar_receptor(this.value)"  >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/rut"/></xsl:attribute>
			</input>	

			-	
			<input id="txtdvr" name="txtdvr" size="1"  type="text" maxlength="1" onKeyPress="return valkeyx(this, 'digito',event)"  onkeydown="return tabOnEnter(this, event)" onblur="valrut(this,frmagregar.txtrut);" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/dvr"/></xsl:attribute>
			</input>	
		</td>		

  	<td class="txtnormal2">Razon Social</td>
  
	  <td class="textonormal">		
			<input size="40" id="txtrazon_social"   name="txtrazon_social"  type="text" maxlength="50" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('observacion2',50,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/razon_social"/></xsl:attribute>
			</input>	
		</td>

<td>
		<input id="btnabrir" type="button" onclick="abrir_receptor();" value="Buscar"/>
	 
		<div id="dialog" title="Buscar" >
			<p> Cargando...</p>
		</div>

      </td> 		
	
  </tr>
  <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>
		
		<td class="txtnormal2">Monto Exento</td>

		<td class="textonormal">		
			<input size="10" id="txtmonto_exento"   name="txtmonto_exento"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_exento_formato"/></xsl:attribute>
			</input>	
		</td>	
		
		<td class="txtnormal2">Monto Neto</td>

		<td class="textonormal">		
			<input size="10" id="txtmonto_neto"   name="txtmonto_neto"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_neto_formato"/></xsl:attribute>
			</input>	
		</td>		
		
		<td class="txtnormal2">Porcentaje IVA</td>

		<td class="textonormal">		
			<input size="6" id="txtporcentaje_iva"   name="txtporcentaje_iva"  type="text" maxlength="6" onKeyPress="return valkeyx(this, 'numero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',6,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/porcentaje_iva_formato"/></xsl:attribute>
			</input>	
		</td>		
  </tr>
 
 <tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>
		
		<td class="txtnormal2">Monto IVA</td>
		<td class="textonormal">		
				<input size="9" id="txtmonto_iva"   name="txtmonto_iva"  type="text" maxlength="9" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',9,event)" >	
					<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_iva_formato"/></xsl:attribute>
				</input>	
		</td>	
		
		<td class="txtnormal2">Monto Total</td>

		<td class="textonormal">		
				<input size="10" id="txtmonto_total"   name="txtmonto_total"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
					<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_total_formato"/></xsl:attribute>
				</input>	
		</td>		
		
		
<!--
		<td class="txtnormal2">Monto Otro Impuesto</td>

		<td class="textonormal">		
			<input size="10" id="txtmonto_otro_imp_no_recuperable"   name="txtmonto_otro_imp_no_recuperable"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_otro_imp_no_recuperable_formato"/></xsl:attribute>
			</input>	
		</td>		
-->
	<input size="10" id="txtmonto_otro_imp_no_recuperable"   name="txtmonto_otro_imp_no_recuperable"  type="hidden" value="0"/>
  </tr>
 

<tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>
		
		<td class="txtnormal2">Anulado</td>
		
		<td class="textnormal"> 		
			<select name="txtanulado" id="txtanulado">	
				<option value="N">NO</option>
				<option value="S">SI</option>
			</select>	
			<script>	
				frmagregar.txtanulado.value="<xsl:value-of select="documento/tabla/fila/anulado"/>";
			</script>	
		</td>		

		<!--
		<td class="txtnormal2">Activo Fijo</td>

		<td class="textnormal"> 		
			<select name="txtactivo_fijo" id="txtactivo_fijo">	
				<option value="N">NO</option>
				<option value="S">SI</option>
			</select>	
			<script>	
				frmagregar.txtactivo_fijo.value="<xsl:value-of select="documento/tabla/fila/activo_fijo"/>";
			</script>	
		</td>		
		-->
		<input type="hidden" name="txtactivo_fijo" id="txtactivo_fijo" value="N"/>
		
		<!--
		<td class="txtnormal2">Monto Activo Fijo</td>

		<td class="textonormal">		
			<input size="10" id="txtmonto_activo_fijo"   name="txtmonto_activo_fijo"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/monto_activo_fijo_formato"/></xsl:attribute>
			</input>	
		</td>		
		-->
		<input type="hidden" name="txtmonto_activo_fijo" id="txtmonto_activo_fijo" value="0"/>

	</tr>

	<tr>
    <td class="txtnormal2" height="5" colspan="2"> <img src="../images/block.gif" width="10" height="5" />   </td>
  </tr>

  <tr>


		<!--
		<td class="txtnormal2">Iva Activo Fijo</td>
		<td class="textonormal">		
			<input size="10" id="txtiva_activo_fijo"   name="txtiva_activo_fijo"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/iva_activo_fijo_formato"/></xsl:attribute>
			</input>	
		</td>		
		-->
		<input type="hidden" name="txtiva_activo_fijo" id="txtiva_activo_fijo" value="0"/>
		
		<!--
		<td class="txtnormal2">No Recuperable</td>
		<td class="textnormal"> 			
			<select name="txtid_tablon_no_recuperable" id="txtid_tablon_no_recuperable">		
				<option value="">Seleccione</option>	
				 <xsl:for-each select="documento/combo_no_recuperable/tabla/fila">	
					<option >
					<xsl:attribute name="value"><xsl:value-of select="id_tablon"/></xsl:attribute>
					<xsl:value-of select="nombre"/>
					</option>
				</xsl:for-each>	
			</select>		
			<script>		
				frmagregar.txtid_tablon_no_recuperable.value="<xsl:value-of select="documento/tabla/fila/id_tablon_no_recuperable"/>";	
			</script>		
		</td>			
		-->
		<input type="hidden" name="txtid_tablon_no_recuperable" id="txtid_tablon_no_recuperable" value=""/>
	
		<!--
		<td class="txtnormal2">Uso Comun</td>
		<td class="textnormal"> 		
			<select name="txtiva_uso_comun" id="txtiva_uso_comun">	
				<option value="N">NO</option>
				<option value="S">SI</option>
			</select>	
			<script>	
				frmagregar.txtiva_uso_comun.value="<xsl:value-of select="documento/tabla/fila/iva_uso_comun"/>";
			</script>	
		</td>	
		-->
		<input type="hidden" name="txtiva_uso_comun" id="txtiva_uso_comun" value="N"/>
		
	</tr>
  
  </table>
  
  
    <!--  impuestos -->
 <table border="0" width="500">
  <tr>
    <td align="center" class="txtnormal2">Tipo Impuesto</td>
	<td align="center" class="txtnormal2">Tasa</td>
	<td align="center" class="txtnormal2">Monto</td>
  </tr>

 
  
  <tr>
	  <td class="textonormal">
			<select name="txtid_impuestos1" id="txtid_impuestos1">
			   <option value="">(Seleccione) </option>
				 <xsl:for-each select="documento/combo_impuestos/tabla/fila">
				   <option >
					 <xsl:attribute name="value"><xsl:value-of select="id_impuestos"/></xsl:attribute>
					 <xsl:value-of select="nombre"/>
				   </option>	
				 </xsl:for-each>
			</select>
			<script>
					frmagregar.txtid_impuestos1.value="<xsl:value-of select="documento/impuesto/tabla/fila/id_impuestos1"/>";
			</script>  
		</td>
		
		<td class="textonormal">		
			<input size="5" id="txttasa1"   name="txttasa1"  type="text" maxlength="5" onKeyPress="return valkeyx(this, 'numero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',5,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/tasa1"/></xsl:attribute>
			</input>	
		</td>		

		<td class="textonormal">		
			<input size="10" id="txtmonto1"   name="txtmonto1"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/monto1"/></xsl:attribute>
			</input>	
		</td>		
 </tr>


  <tr>
	  <td class="textonormal">
			<select name="txtid_impuestos2" id="txtid_impuestos2">
			   <option value="">(Seleccione) </option>
				 <xsl:for-each select="documento/combo_impuestos/tabla/fila">
				   <option >
					 <xsl:attribute name="value"><xsl:value-of select="id_impuestos"/></xsl:attribute>
					 <xsl:value-of select="nombre"/>
				   </option>	
				 </xsl:for-each>
			</select>
			<script>
					frmagregar.txtid_impuestos2.value="<xsl:value-of select="documento/impuesto/tabla/fila/id_impuestos2"/>";
			</script>  
		</td>
		
		<td class="textonormal">		
			<input size="5" id="txttasa2"   name="txttasa2"  type="text" maxlength="5" onKeyPress="return valkeyx(this, 'numero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',5,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/tasa2"/></xsl:attribute>
			</input>	
		</td>		

		<td class="textonormal">		
			<input size="10" id="txtmonto2"   name="txtmonto2"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/monto2"/></xsl:attribute>
			</input>	
		</td>		
 </tr>

 
   <tr>
	  <td class="textonormal">
			<select name="txtid_impuestos3" id="txtid_impuestos3">
			   <option value="">(Seleccione) </option>
				 <xsl:for-each select="documento/combo_impuestos/tabla/fila">
				   <option >
					 <xsl:attribute name="value"><xsl:value-of select="id_impuestos"/></xsl:attribute>
					 <xsl:value-of select="nombre"/>
				   </option>	
				 </xsl:for-each>
			</select>
			<script>
					frmagregar.txtid_impuestos3.value="<xsl:value-of select="documento/impuesto/tabla/fila/id_impuestos3"/>";
			</script>  
		</td>
		
		<td class="textonormal">		
			<input size="5" id="txttasa3"   name="txttasa3"  type="text" maxlength="5" onKeyPress="return valkeyx(this, 'numero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',5,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/tasa3"/></xsl:attribute>
			</input>	
		</td>		

		<td class="textonormal">		
			<input size="10" id="txtmonto3"   name="txtmonto3"  type="text" maxlength="10" onKeyPress="return valkeyx(this, 'entero',event) "  onkeydown="return tabOnEnter(this, event)" onblur="valtexto2('numero',10,event)" >	
				<xsl:attribute name="value"><xsl:value-of select="documento/impuesto/tabla/fila/monto3"/></xsl:attribute>
			</input>	
		</td>		
 </tr>
   

 </table>

  
  
  <table>
  
  
  <tr>
    <td class="txtnormal2" height="10" colspan="2"> <img src="../images/block.gif" width="10" height="10" />   </td>
    
  </tr>
  
  <tr>
    <td class="txtnormal2" align="center" colspan="2">
		<input type="button" class="boton01" value="Grabar" onclick="javascript: grabar();"/>
	<img src="../images/block.gif" width="10" height="10" />  	
      	<input type="button" class="boton01" value="Cancelar" onclick="javascript: cancelar();"/>
    <img src="../images/block.gif" width="10" height="10" />
      	<input type="button" class="boton01" value="Eliminar" onclick="javascript: eliminar();"/>
    <img src="../images/block.gif" width="10" height="10" />  	
      	
    
    </td>
	</tr>
  <tr>
    <td class="txtnormal2" height="10"  colspan="2" > <img src="../images/block.gif" width="10" height="10" />   </td>
    
  </tr>
  
</table>
</td>
</tr>
</table>

<input size="100" id="txtid_libro_detalle"   name="txtid_libro_detalle"  type="hidden" >	
	<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/id_libro_detalle"/></xsl:attribute>
</input>	

<input size="100" id="txtid_usuario_creacion"   name="txtid_usuario_creacion"  type="hidden" >	
	<xsl:attribute name="value"><xsl:value-of select="documento/tabla/fila/id_usuario_creacion"/></xsl:attribute>
</input>	
<input size="100" id="txtfecha_creacion"   name="txtfecha_creacion"  type="hidden" >	
	<xsl:attribute name="value"><xsl:value-of select="substring(documento/tabla/fila/fecha_creacion,9,2)"/>/<xsl:value-of select="substring(documento/tabla/fila/fecha_creacion,6,2)"/>/<xsl:value-of select="substring(documento/tabla/fila/fecha_creacion,1,4)"/></xsl:attribute>
</input>	


</form>

      
	  
	  	<script language="javascript">
		
		function cancelar()
		{
		
			frmagregar.action="buscar.aspx";
			frmagregar.submit();
		}
		
		function eliminar()
		{
			if (confirm("Esta seguro que desea eliminar"))
			{
				frmagregar.action="eliminar_gra.aspx";
				frmagregar.submit();
			}
		}
		
		function grabar()
		{
			
			if (frmagregar.txtfecha.value=="") { alert("Ingrese fecha"); return; }
			if (frmagregar.txtid_tablon_tipo_doc.value=="") { alert("Ingrese tipo documento"); return; }
			if (frmagregar.txtfolio.value=="") { alert("Ingrese folio"); return; }
			if (frmagregar.txtrut.value=="") { alert("Ingrese RUT"); return; }
			if (frmagregar.txtdvr.value=="") { alert("Ingrese RUT"); return; }
			if (frmagregar.txtrazon_social.value=="") { alert("Ingrese razon social"); return; }
			if (frmagregar.txtmonto_exento.value=="") { alert("Ingrese monto exento"); return; }
			if (frmagregar.txtmonto_neto.value=="") { alert("Ingrese monto nego"); return; }
			if (frmagregar.txtporcentaje_iva.value=="") { alert("Ingrese porcentaje iva"); return; }
			if (frmagregar.txtmonto_iva.value=="") { alert("Ingrese monto iva"); return; }
			if (frmagregar.txtmonto_total.value=="") { alert("Ingrese monto total"); return; }
			if (frmagregar.txtmonto_otro_imp_no_recuperable.value=="") { alert("Ingrese otro impuesto"); return; }
			
			frmagregar.action="modificar_gra.aspx";
			frmagregar.submit();
		}
		
		

		
</script>

<script src = "../js/jquery.js"></script>
<script src = "../js/jquery-ui.min.js"></script>
<script src=  "../js/jquery.ui.datepicker-es.js"></script>
<link rel="stylesheet" type="text/css" href="../css/jquery-ui.min.css" />
	
<script>
	$(function() {
		$( "#txtfecha" ).datepicker();
	});
</script>
<script src="sumar_linea.js"></script>
<script src = "impuesto_search.js"></script>
<script src = "buscar_receptor.js"></script>	
</body>
</html>


</xsl:template>
</xsl:stylesheet>

function InvertidoRut(txt)
{
	textoRt = txt;
	largoRt = textoRt.length;
	var invertido = "";

  			for ( i=(largoRt-1); i>=0; i--)
    				invertido = invertido + textoRt.charAt(i);
			
			var dtexto = "";
			cnt = 0;

			for ( i=0; i<largoRt; i++ ){    
			    if ( cnt == 3 ){
				dtexto = dtexto + '.';
      				dtexto = dtexto + invertido.charAt(i);
      				cnt = 1;
    				}
    			    else
				{ 
      				dtexto = dtexto + invertido.charAt(i);
      				cnt++;
    				}
  			}

  			invertido = "";

  			for ( i=(dtexto.length-1),j=0; i>=0; i--,j++ )
    				invertido = invertido + dtexto.charAt(i);
			return invertido;
}


function chequearDV( obj_rut,obj_dv )

{

var rut, dv


 if (typeof obj_rut == "object")
  {
  
  	rut = Replace(obj_rut.value,'.','');
  	
  }
  else
  {
  
  	rut = Replace(obj_rut,'.','');
  }

 
 dv = obj_dv.value;	
 


  if ( rut == null || dv == null )
      return 0

  var dvr = '0'

  suma = 0
  mul  = 2

  for (i= rut.length -1 ; i >= 0; i--)
  {
    suma = suma + rut.charAt(i) * mul
    if (mul == 7)
      mul = 2
    else    
      mul++
  }


  res = suma % 11
  if (res==1)
    dvr = 'k'
  else if (res==0)
    dvr = '0'
  else
  {
    dvi = 11-res
    dvr = dvi + ""
  }

  if ( dvr != dv.toLowerCase() )
  {
    //alert("EL RUT es incorrecto.");
    createWindow('Advertencia', 'El RUT es incorrecto.' ,250, '#D6E1F5', 1, 1,100, 140,"alerticon.gif","alert","");
    obj_rut.value = "";
    obj_dv.value = "";
    try{
    obj_rut.focus();
    }catch(e){};
    return false
  }
  else
	{
      return true
     }
}



function chequearIngDV( dvr )
{
  dv = dvr.value + ""
  if (dv == "")
	{
		//alert("Debe ingresar el dígito verificador!");
		createWindow('Advertencia', 'Debe ingresar el dígito verificador!' ,250, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
		dvr.focus();
		return false
	}
  else
	{
		if ( dv != '0' && dv != '1' && dv != '2' && dv != '3' && dv != '4' && dv != '5' && dv != '6' && dv != '7' && dv != '8' && dv != '9' && dv != 'k'  && dv != 'K')
		{
			//alert("Dígito verificador No Válido");
			createWindow('Advertencia', 'Dígito verificador No Válido' ,250, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
			dvr.select(); 
			return false;
		}
		return true;
  }
}

function chequearRut(obj_rut,obj_dv)
{

  obj_rut = Replace(obj_rut.value,'.','');
 
	
  if (obj_rut == "")
	{
		//alert("Debe ingresar Rut");
		createWindow('Advertencia', 'Debe ingresar Rut' ,255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
		obj_rut.focus();
		return false;
	}
  
  else{
   
  if (typeof obj_rut == "object")
  {
  
  	var auxRut=obj_rut.value;
  	
  }
  else
  {
  	var auxRut=obj_rut;
  	
  
  }
  
  var auxLargo=auxRut.length;
   
 
  
  if (auxLargo>1)
  {
	while ((auxRut.substring(0,1)=="0"))
	{
		auxRut=auxRut.substring(1,auxLargo);
		auxLargo=auxRut.length
	}
  }

  
texto = auxRut;

var tmpstr = "";

  for ( i=0; i < texto.length ; i++ )
    if ( texto.charAt(i) != ' ' && texto.charAt(i) != '.')
      tmpstr = tmpstr + texto.charAt(i);

texto = tmpstr;
largo = texto.length;

for (i=0; i < largo ; i++ )
  { 
    if ( texto.charAt(i) !="0" && texto.charAt(i) != "1" && texto.charAt(i) !="2" && texto.charAt(i) != "3" && texto.charAt(i) != "4" && texto.charAt(i) !="5" && texto.charAt(i) != "6" && texto.charAt(i) != "7" && texto.charAt(i) !="8" && texto.charAt(i) != "9" ) 
    {
      //alert("El valor ingresado no corresponde a un RUT válido.");
      createWindow('Advertencia', 'El valor ingresado no corresponde a un RUT válido.' ,250, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
      
		obj_rut.select();
		obj_dv.value = "";
		obj_rut.focus();
		return false;
    }
  }

obj_rut.value = texto;

  
  if ((obj_rut.value==0)&&(obj_dv.value==0))
	{
		//alert("El RUT no es válido.");
		createWindow('Advertencia', 'El RUT no es válido' ,255, '#D6E1F5', 1, 1, 220, 50,"alerticon.gif","alert","");
		obj_rut.value="";
		obj_dv.value = "";
		obj_rut.focus();
		return false;
	}
  else
	{
	
	if (chequearIngDV(obj_dv))
  		{
  		
		if (obj_dv.value == "k")
			{
				obj_dv.value="K"		
			}
		
		if ( chequearDV(obj_rut,obj_dv) ){
			
  			obj_rut.value = InvertidoRut(texto);  	
	
	  		return true;
		   }
		else
		   {  
			return false;
		   }
  		}
	}
}
}


var nav4 = window.Event ? true : false;

function acceptNum(evt){ 
// NOTE: Backspace = 8, Enter = 13, '0' = 48, '9' = 57 
var key = nav4 ? evt.which : evt.keyCode; 
return (key <= 13 || (key >= 48 && key <= 57)); 
}

/**
* script para validar fechas en una caja de texto.
*/

/**
* definimos las varables globales que van a contener la fecha completa, cada una de sus partes
* y los dias correspondientes al mes de febrero segun sea el año bisiesto o no
*/
var fecha_valida, mes_valida, dia_valida, anyo, febrero;

/**
* funcion para comprobar si una año es bisiesto
* argumento anyo > año extraido de la fecha introducida por el usuario
*/
function anyoBisiesto(anyo)
{
/**
* si el año introducido es de dos cifras lo pasamos al periodo de 1900. Ejemplo: 25 > 1925
*/
if (anyo < 100)
var fin = anyo + 1900;
else
var fin = anyo ;

/*
* primera condicion: si el resto de dividir el año entre 4 no es cero > el año no es bisiesto
* es decir, obtenemos año modulo 4, teniendo que cumplirse anyo mod(4)=0 para bisiesto
*/
if (fin % 4 != 0)
return false;
else
{
if (fin % 100 == 0)
{
/**
* si el año es divisible por 4 y por 100 y divisible por 400 > es bisiesto
*/
if (fin % 400 == 0)
{
return true;
}
/**
* si es divisible por 4 y por 100 pero no lo es por 400 > no es bisiesto
*/
else
{
return false;
}
}
/**
* si es divisible por 4 y no es divisible por 100 > el año es bisiesto
*/
else
{
return true;
}
}
}

/**
* funcion principal de validacion de la fecha
* argumento fecha > cadena de texto de la fecha introducida por el usuario
*/
function validacionFecha(fecha_valida )
{
/**
* obtenemos la fecha introducida y la separamos en dia, mes y año
*/

dia_valida=fecha_valida.split("/")[0];
mes_valida=fecha_valida.split("/")[1];
anyo=fecha_valida.split("/")[2];
if( (isNaN(dia_valida)==true) || (isNaN(mes_valida)==true) || (isNaN(anyo)==true) )
{
createWindow('Advertencia', "Formato incorrecto, la fecha introducida debe estar formada sólo por números separados por / ",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
if(anyoBisiesto(anyo))
febrero=29;
else
febrero=28;
/**
* si el mes introducido es negativo, 0 o mayor que 12 > alertamos y detenemos ejecucion
*/
if ((mes_valida<1) || (mes_valida>12))
{

createWindow('Advertencia', "El mes introducido no es valido. Por favor, introduzca un mes correcto",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
/**
* si el mes introducido es febrero y el dia es mayor que el correspondiente
* al año introducido > alertamos y detenemos ejecucion
*/
if ((mes_valida==2) && ((dia_valida<1) || (dia_valida>febrero)))
{
createWindow('Advertencia', "El dia introducido no es valido. Por favor, introduzca un dia correcto",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
/**
* si el mes introducido es de 31 dias y el dia introducido es mayor de 31 > alertamos y detenemos ejecucion
*/
if (((mes_valida==1) || (mes_valida==3) || (mes_valida==5) || (mes_valida==7) || (mes_valida==8) || (mes_valida==10) || (mes_valida==12)) && ((dia_valida<1) || (dia_valida>31)))
{
createWindow('Advertencia', "El dia introducido no es valido. Por favor, introduzca un dia correcto",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
/**
* si el mes introducido es de 30 dias y el dia introducido es mayor de 301 > alertamos y detenemos ejecucion
*/
if (((mes_valida==4) || (mes_valida==6) || (mes_valida==9) || (mes_valida==11)) && ((dia_valida<1) || (dia_valida>30)))
{
createWindow('Advertencia', "El dia introducido no es valido. Por favor, introduzca un dia correcto",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
/**
* si el mes año introducido es menor que 1900 o mayor que 2010 > alertamos y detenemos ejecucion
* NOTA: estos valores son a eleccion vuestra, y no constituyen por si solos fecha erronea
*/
if ((anyo<1900) || (anyo>2100))
{
createWindow('Advertencia', "El año introducido no es valido. Por favor, introduzca un año entre 1900 y 2100",255, '#D6E1F5', 1, 1,150,150,"alerticon.gif","alert","");
return false;
}
/**
* en caso de que todo sea correcto > enviamos los datos del formulario
* para ello debeis descomentar la ultima sentencia
*/
else
{
//alert("La fecha introducida es correcta. Gracias por su colaboración");
}

} 



function urlencode_element(str) {
		str = escape(str);
		str = str.replace('+', '%2B');
		str = str.replace('%20', '+');
		str = str.replace('*', '%2A');
		str = str.replace('/', '%2F');
		str = str.replace('@', '%40');
		return str;
}

function RecorrerForm(frm)
{	try
	{
	var sStr = "";
	var frm=document.forms[frm].name;
	var numelement = document.forms[frm].elements.length;
	
	for (i=0;i<numelement;i++)
	{
	
	sStr = document.forms[frm].elements[i].name + "=" + urlencode_element(document.forms[frm].elements[i].value) + "&" + sStr;
	
	}
	
	}catch(e){ alert("error")};
	sStr=sStr.substring(0,sStr.length - 1);
	return sStr;
}


function DeshabilitaForm(frm)
{	
	var sStr = "";
	var frm=document.forms[frm].name;
	var numelement = document.forms[frm].elements.length;
	
	for (i=0;i<numelement;i++)
	{
	try{
	var id = document.forms[frm].elements[i].id;
	document.getElementById(id).disabled="true";
	
	}catch(e){};
	}
	
	
}





//
//-----------------------------------------------------------------------------
// Funciones de conversión entre VBScript y JavaScript				(15/Mar/99)
//
// (c)Guillermo 'guille' Som, 1999
//
//-----------------------------------------------------------------------------
// Las funciones son:
//		Left, Right, Mid, LTrim, RTrim, Trim, InStr, RInStr, Space, 
//		jString (esta se llamará así, ya que String es una palabra reservada)
//		UCase, LCase, Len, 
// Otras funciones adicionales:
//		StrReverse
// Constantes:
//		vbCrLf, vbCr, vbLf, vbTab, 
//
//-----------------------------------------------------------------------------
// Códigos escape:
//
// \b = Backspace
// \f = Form feed
// \n = Line feed
// \r = Carriage return
// \t = Horizontal tab
//-----------------------------------------------------------------------------
// 
// Nota: 
// Para que todo funcione bien, hay que respetar el estado de las instrucciones
// es decir: cuidado con las mayúsculas/minúsculas.
//
//-----------------------------------------------------------------------------
//

//
//-----------------------------------------------------------------------------
// Constantes



function tabla_count(tablaID)
{

	return tablaID.rows.length;


}

function tabla_celda(tablaID,x,y)
{

	return tablaID.rows[x].cells[y].innerHTML;

}

function valorID(numID)
{

var dato;
try
{
 var dato = document.getElementById(numID).value;

}
catch(e)
{
 dato = "";
}

return dato;

}


function objID(numID)
{
return document.getElementById(numID);


}


var vbCr = "\r";
var vbLf = "\n";
var vbCrLf = vbCr+vbLf;
var vbTab = "\t";

function Left(s, n){
	// Devuelve los n primeros caracteres de la cadena
	if(n>s.length)
		n=s.length;
		
	return s.substring(0, n);
}
function Right(s, n){
	// Devuelve los n últimos caracteres de la cadena
	var t=s.length;
	if(n>t)
		n=t;
		
	return s.substring(t-n, t);
}
function Mid(s, n, c){
	// Devuelve una cadena desde la posición n, con c caracteres
	// Si c = 0 devolver toda la cadena desde la posición n
	
	var numargs=Mid.arguments.length;
	
	// Si sólo se pasan los dos primeros argumentos
	if(numargs<3)
		c=s.length-n+1;
		
	if(c<1)
		c=s.length-n+1;
	if(n+c >s.length)
		c=s.length-n+1;
	if(n>s.length)
		return "";
		
	return s.substring(n-1,n+c-1);
}
function LTrim(s){
	// Devuelve una cadena sin los espacios del principio
	var i=0;
	var j=0;
	
	// Busca el primer caracter <> de un espacio
	for(i=0; i<=s.length-1; i++)
		if(s.substring(i,i+1) != ' '){
			j=i;
			break;
		}
	return s.substring(j, s.length);
}
function RTrim(s){
	// Quita los espacios en blanco del final de la cadena
	var j=0;
	
	// Busca el último caracter <> de un espacio
	for(var i=s.length-1; i>-1; i--)
		if(s.substring(i,i+1) != ' '){
			j=i;
			break;
		}
	return s.substring(0, j+1);
}
function Trim(s){
	// Quita los espacios del principio y del final
	return LTrim(RTrim(s));
}
function InStr(n, s1, s2){
	// Devuelve la posición de la primera ocurrencia de s2 en s1
	// Si se especifica n, se empezará a comprobar desde esa posición
	// Sino se especifica, los dos parámetros serán las cadenas
	var numargs=InStr.arguments.length;
	
	if(numargs<3)
		return n.indexOf(s1)+1;
	else
		return s1.indexOf(s2, n)+1;
}
function RInStr(n, s1, s2){
	// Devuelve la posición de la última ocurrencia de s2 en s1
	// Si se especifica n, se empezará a comprobar desde esa posición
	// Sino se especifica, los dos parámetros serán las cadenas
	var numargs=RInStr.arguments.length;
	
	if(numargs<3)
		return n.lastIndexOf(s1)+1;
	else
		return s1.lastIndexOf(s2, n)+1;
}
function Space(n){
	// Devuelve una cadena con n espacios
	var t="";
	
	for(var i=1; i<=n; i++)
		t=t+" ";
	
	return t;
}
function jString(n, c){
	// Devuelve n veces el caracter c
	var t="";
	
	for(var i=1; i<=n; i++)
		t=t+c;
	return t;
}
function UCase(s){
	// Devuelve la cadena convertida a mayúsculas
	return s.toUpperCase();
}
function LCase(s){
	// Devuelve la cadena convertida en minúsculas
	return s.toLowerCase();
}
function Len(s){
	// Devuelve la longitud de la cadena s
	return s.length;
}
function StrReverse(s){
	// Invierte la cadena
	var i=s.length;
	var t="";
	
	while(i>-1){
		t=t+ s.substring(i,i+1);
		i--;
	}
	return t;
}


function ExtraeNumerico(Expression)
{

		var temp = Expression;
		var resultado = "";
		var a;
		var i

		for (var i = 0; i <= Expression.length; i++)
		{
			a =Mid(Expression,i,1);
			if (esNumerico(a))
			resultado = resultado + a;

		}

		return resultado;

}


function ocultarFila(tablaID,num,ver) {
  dis= ver ? '' : 'none';
  tab=document.getElementById(tablaID);
  tab.getElementsByTagName('tr')[num].style.display=dis;
}


function ocultarColumna(tablaID,num,ver) {
  dis= ver ? '' : 'none';
  fila=document.getElementById(tablaID).getElementsByTagName('tr');
  for(i=0;i<fila.length;i++)
    fila[i].getElementsByTagName('td')[num].style.display=dis;

}

function ocultarCelda(tablaID,fil,col,ver)
{

	dis= ver ? '' : 'none';
	
  	celda=document.getElementById(tablaID).getElementsByTagName('tr');
  
    	celda[fil].getElementsByTagName('td')[col].style.display=dis;

}

function ocultaFila(tablaID,num,ver) {
  dis= ver ? '' : 'none';
  tablaID.getElementsByTagName('tr')[num].style.display=dis;
}

function ocultaColumna(tablaID,num,ver) {
  dis= ver ? '' : 'none';
  fila=tablaID.getElementsByTagName('tr');
  for(i=0;i<fila.length;i++)
    fila[i].getElementsByTagName('td')[num].style.display=dis;

}


/*****************************************************************************************/
function checkCDV( dvr )
{
  dv = dvr + ""
  if ( dv != '0' && dv != '1' && dv != '2' && dv != '3' && dv != '4' && dv != '5' && dv != '6' && dv != '7' && dv != '8' && dv != '9' && dv != 'k'  && dv != 'K')
  {  
    return false;
  }
  return true;
}

/*****************************************************************************************/
function checkDV( obj_rut,obj_dv )
{ 
  texto = Replace(obj_rut.value,'.','') + obj_dv.value;
  
  
  var tmpstr = "";
  for ( i=0; i < texto.length ; i++ )
    if ( texto.charAt(i) != ' ' && texto.charAt(i) != '.' && texto.charAt(i) != '-' )
      tmpstr = tmpstr + texto.charAt(i);
  texto = tmpstr;
	  
  largo = texto.length;
  if ( largo < 2 )
  {
    //alert("Debe ingresar el rut completo.");
    createWindow('Advertencia', 'Debe ingresar el rut completo.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
    obj_rut.focus();
    obj_rut.select();
    return false;
  }

  if ( largo > 2 )
    rut = texto.substring(0, largo - 1);
  else
    rut = texto.charAt(0);
  dv = texto.charAt(largo-1);
  if (!checkCDV(dv))
  {
	//alert("Debe ingresar un dígito verificador válido.");
	createWindow('Advertencia', 'Debe ingresar un dígito verificador válido.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
    obj_dv.focus();
    obj_dv.select();
  }

  if ( rut == null || dv == null )
      return 0

  var dvr = '0'

  suma = 0
  mul  = 2

  for (i= rut.length -1 ; i >= 0; i--)
  {
    suma = suma + rut.charAt(i) * mul
    if (mul == 7)
      mul = 2
    else    
      mul++
  }


  res = suma % 11
  if (res==1)
    dvr = 'k'
  else if (res==0)
    dvr = '0'
  else
  {
    dvi = 11-res
    dvr = dvi + ""
  }



  if ( dvr != dv.toLowerCase() )
  {
    //alert("EL RUT es incorrecto.");
    createWindow('Advertencia', 'EL RUT es incorrecto.' ,255, '#D6E1F5', 1, 1,1,1,"alerticon.gif","alert","");
    obj_rut.value = "";
    obj_dv.value = "";
    obj_rut.focus();
    return false
  }
      return true
}

/*****************************************************************************************/
function checkRutField(obj_rut,obj_dv)
{
//Quitar Ceros   
  var auxRut=obj_rut.value;
  var auxLargo=auxRut.length;
    
  if (auxLargo>1)
  {
	while ((auxRut.substring(0,1)=="0") || (auxRut.substring(0,1)=="."))
	{
		auxRut=auxRut.substring(1,auxLargo);
		auxLargo=auxRut.length
	}
  }

  obj_rut.value=auxRut;
  
//Fin Quitar Ceros

  //VALIDAR DV PARA ESPACIO, PUNTO Y GUION
  if((obj_dv.value==" ")||(obj_dv.value==".")||(obj_dv.value=="-"))
	{
		//alert("El dígito verificador no es válido.");
		createWindow('Advertencia', 'EL dígito verificador es inválido.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
		obj_dv.value="";
		obj_dv.focus();
		return false;	
	}


  texto = obj_rut.value + obj_dv.value
	 	   
  var tmpstr = "";
  
  if ((obj_rut.value==0)&&(obj_dv.value==0))
	{
		//alert("El RUT no es válido.");
		createWindow('Advertencia', 'EL RUT no es válido.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
		obj_rut.value="";
		obj_dv.value = "";
		obj_rut.focus();
		return false;
	}	  

  for ( i=0; i < texto.length ; i++ )
    if ( texto.charAt(i) != ' ' && texto.charAt(i) != '.' && texto.charAt(i) != '-' )
      tmpstr = tmpstr + texto.charAt(i);
  texto = tmpstr;
	  
  largo = texto.length;

  if ( largo < 2 )
  {
    //alert("Debe ingresar el RUT completo.")
    createWindow('Advertencia', 'Debe ingresar el Rut completo.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
    obj_rut.select();
    obj_dv.value = "";
    obj_rut.focus();
    return false;
  }


  for (i=0; i < largo ; i++ )
  { 
    if ( texto.charAt(i) !="0" && texto.charAt(i) != "1" && texto.charAt(i) !="2" && texto.charAt(i) != "3" && texto.charAt(i) != "4" && texto.charAt(i) !="5" && texto.charAt(i) != "6" && texto.charAt(i) != "7" && texto.charAt(i) !="8" && texto.charAt(i) != "9" && texto.charAt(i) !="k" && texto.charAt(i) != "K" ) 
    {
      //alert("El valor ingresado no corresponde a un RUT válido.");
      createWindow('Advertencia', 'EL valor ingresado no corresponde a un RUT válido.' ,255, '#D6E1F5', 1, 1, 1, 1,"alerticon.gif","alert","");
		obj_rut.select();
		obj_dv.value = "";
		obj_rut.focus();
		return false;
    }
  }

	if (obj_dv.value == "k")
	{
		obj_dv.value="K"		
	}

	if ( checkDV(obj_rut,obj_dv) )
	  return true;
		  
	return false;
}

/*****************************************************************************************/
function ForRutsinDV(obj_rut)
{
	var invertido = "";
	var texto="";
	var tmpstr="";
	
	texto=obj_rut.value
	largoRut=texto.length
	
	for ( i=0; i < largoRut ; i++ )
	{
		if ( texto.charAt(i) != ' ' && texto.charAt(i) != '.' && texto.charAt(i) != '-' )
		{
			tmpstr = tmpstr + texto.charAt(i);
		}
	}
	texto = tmpstr;
	largoRut=texto.length
	
	
	for ( i=(largoRut-1),j=0; i>=0; i--,j++ )
	{
	  invertido = invertido + texto.charAt(i);
	}
	var dtexto = "";
	
	
	//dtexto = dtexto + invertido.charAt(0);
	//dtexto = dtexto + '-';
	cnt = 0;
	

	for ( i=0,j=1; i<largoRut; i++,j++ )
	{
	  if ( cnt == 3 )
	  {
	    dtexto = dtexto + '.';
	    j++;
		  dtexto = dtexto + invertido.charAt(i);
	    cnt = 1;
	  }
	  else
	  { 
	    dtexto = dtexto + invertido.charAt(i);
	    cnt++;
	  }
	}

	invertido = "";

	for ( i=(dtexto.length-1),j=0; i>=0; i--,j++ )
		if (dtexto.charAt(i) == "k")
			invertido = invertido + "K";		
		else
			invertido = invertido + dtexto.charAt(i);

	obj_rut.value = Trim(invertido);  

}

/*****************************************************************************************/
function Trim(strTxt)
	{
	//	alert(strTxt);
		pos1 = 0;
		pos2 = strTxt.length-1;
		for (i=0; i<strTxt.length; i++)
		{
			if (strTxt.charAt(i) == ' ') pos1 = pos1 + 1;
			else break;
		}
		if (pos1 != (pos2+1))
		{
			for (i=strTxt.length-1; i>0; i--)
			{
				if (strTxt.charAt(i) == ' ') pos2 = pos2 - 1
				else break;
			}
		}
		return strTxt.substring(pos1,pos2+1);
	}

/*****************************************************************************************/
function FormateaNumero(Numero, Separador, Cantidad)
	{
		if (Numero=="")
			{
			cnt=0;
			return cnt; 
			}
		else
			{
			arr=Numero.split(Separador)
			
			if (arr.length==1)
			
				{
					Formateado=FormatEntero(Numero)
					return Formateado;
				}
			else
				{
					if (parseInt(Cantidad)==0)
						{	
							Num=arr[0]
							Formateado=FormatEntero(Num)
							return Formateado;
						}	
					
					else
					
						{	
							decimal=arr[1]
							Num=arr[0]
							Formateado=FormatEntero(Num)+ "," + decimal.substring(0,Cantidad)
							return Formateado;
						}	
				}		
			}		 		  
	}

/*****************************************************************************************/
function FormatEntero(num)
	{
				largoRut=num.length;
				texto=num;
				cnt=0;		
				dtexto="";
				for (i=(largoRut-1); i >= 0 ; i-- )
					{
					 if ( cnt == 3 )
							{
								dtexto = dtexto + '.';
								dtexto = dtexto + texto.charAt(i);
								cnt = 1;
							}
						else
							{ 
								dtexto = dtexto + texto.charAt(i);
								cnt++;
							}
				    }		  
				
				var invertido=""
				for ( i=(dtexto.length-1); i>=0; i--)
					{
					  invertido = invertido + dtexto.charAt(i);
					}
							    
			return invertido ;	 
				 		  
	}

/*======================================================================================
Función que verifica que la entrada sea de un determinado tipo de dato
InStrin :	String a evaluar
tipo	:	9 - Numerico 
			A - Alfabetico
			X - AlfaNumerico
Retorna : Un Booleano
*/
function SoloTipo(InString, tipo)
		{
		for (Cont=0; Cont < InString.length; Cont++) {
    		Char = InString.charAt(Cont);
    		if (tipo == '9') {
    			if(!esNumerico(Char))
    				return false;
    		}
    		else if (tipo == 'A') {
    			if(!esAlfabetico(Char))
    				return false;
    		}
    		else if (tipo == 'X') {
    			if(!esAlfaNumerico(Char))
    				return false;
    		}
    		else if (tipo == 'H') {
    			if(!esHexa(Char))
    				return false;
    		}
		}
    	return true;
 }

/*======================================================================================    
Funcion que verifica si un caracter es Numerico
Char	:	Caracter a evaluar.
Retorna : Un Booleano
*/
function esNumerico(Char) {		
    	if(Char.length!=1) 
    		return false;
    	RefString="1234567890";
    	if (RefString.indexOf(Char, 0) == -1) 
    		return false;
    	return true;
}

/*======================================================================================
Funcion que verifica si un caracter es Alfabetico (Acepta blancos)
Char	:	Caracter a evaluar.
Oservación: Si se necesita que esta funcion acepte otro caracter 
agregarlo al String de Referencia (RefString)
Retorna : Un Booleano
*/
    
function esAlfabetico(Char) {
    	if(Char.length!=1) 
    		return false;
    	Char=Char.toLowerCase();
    	RefString='abcdefghijklmnñopqrstuvwxyz áéíóúü';
    	if (RefString.indexOf (Char.toLowerCase(), 0) == -1) 
    		return false;
    	return true;
}
/*======================================================================================    
Funcion que verifica si un caracter es AlfaNumerico (Acepta Blancos)
Char	:	Caracter a evaluar.
Retorna : Un Booleano
*/
function esAlfaNumerico(Char) {
    	if(Char.length != 1) 
    		return false;
    	Char=Char.toLowerCase();
    	RefString='1234567890abcdefghijklmnñopqrstuvwxyz áéíóúü-';
    	if (RefString.indexOf(Char,0) == -1) 
    		return false;
    	return true;
}


/*======================================================================================    
Funcion que verifica si un caracter pertenece al rango de Hexadecimal
Char	:	Caracter a evaluar.
Retorna : Un Booleano
*/
function esHexa(Char) {
    	if(Char.length!=1) 
    		return false;
    	Char=Char.toLowerCase();
    	RefString="1234567890abcdef";
    	if (RefString.indexOf(Char, 0) == -1) 
    		return false;
    	return true;
}


/*****************************************************************************************/
function ValidarNumero(dato,minimo,max) 
{
	if (dato == "") 
	{
		//alert("Ingrese valores Año,Mes,Día");
		createWindow('Advertencia', 'Ingrese valores Año,Mes,Día.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
      return false;
   }
   for (var i=0; i<dato.length; i++) 
	{
      var caracter = dato.substring(i,i+1);
      if (caracter < "0" || caracter > "9")
		{
         //alert("Fecha inexistente, ["+valor + "] valor debe ser numérico");
         return false;
   	}
	}
   var valor = parseInt(dato,10)
   if (valor<minimo || valor>max) 
	{
      //alert("Fecha inexistente, valor fuera de rango: ["+valor+"]   (Mínimo:"+minimo+" Máximo:"+max+")");
      return false;
   }
   return true
}

	function valFechas(a, m ,d)
	{
		if(QueDia(a+m+d)==true)
			return true;
		else
			return false;		
	}  

	Meses = new Array 
		("Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio","Agosto","Septiembre","Octubre","Noviembre","Diciembre");
	Dias= new Array 
		("Lunes","Martes","Miércoles","Jueves","Viernes","Sábado","Domingo");
	MaxDia = new Array
		(31,29,31,30,31,30,31,31,30,31,30,31);
	var abc 		= "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
	var abc2 	= "abcdefghijklmnopqrstuvwxyz";


/*****************************************************************************************/
function QueDia(Fec8) 
{	//recibo string en formato AAAAMMDD
	var AAAA = Fec8.substring(0,4);
	var Mes 	= Fec8.substring(4,6);
	var Dia 	= Fec8.substring(6,8);

	if (! ValidarNumero(Mes,1,12))
	{
		return false;
	}
	if (! ValidarNumero(Dia,1,MaxDia[Mes-1]))
	{
		return false;
	}

	if (Mes == 2 && Dia == 29)  // Verificacion de Bisiesto 
	{
		if	(((AAAA % 4 == 0) && (AAAA % 100 != 0)) || (AAAA % 400 == 0)) 
		{
			return true;
		}
		else
		{
			//window.alert("Fecha inexistente, año " + AAAA + " no es bisiesto");
			return false;
		}
	}
	//Fecha = new Date(AAAA,Mes - 1,Dia -1);
	//var DiaSem = Fecha.getDay();
	//form.DiaSemana.value = Dias[DiaSem] + " "+ Dia + " de " + Meses[Mes - 1]+" de "+AAAA;
	return true;
}
	

/*****************************************************************************************/
	function getFullYearParam(yr)
	{
		var y = yr.getYear();
		if (y < 1000) y += 1900;
		return y;
	}


/*=======================================================================================
	CACULO DE LA EDAD
=========================================================================================*/	
					
function CalculaEdad(a,m,d)
{
					
	var yourage;
	var mm = m;
	var bday = d;
	var byear = a;
	var year = new Date();
	var year2 = year.getYear();
	var year3 = (year < 2000) ? year2 + 1900 : year2;
	thedate = new Date();
	mm2 = thedate.getMonth() + 1;
	dd2 = thedate.getDate();
	yy2 = thedate.getYear();
	if (yy2 < 100) yy2 += 1900
	yourage = yy2 - byear;
	if (mm2 < mm) yourage--;
	if ((mm2 == mm) && (dd2 < bday)) yourage--;

	return yourage;
}

/*****************************************************************************************/
function CaracterValidoEmail(Char)
{
	//Codigo valida caracteres del mail, 5 feb	
	if(Char.length!=1) 
    		return false;
    Char=Char.toLowerCase();
    RefString='abcdefghijklmnopqrstuvwxyz.@_1234567890';
    if (RefString.indexOf (Char.toLowerCase(), 0) == -1) 
    	return false;
    return true;
}

/*****************************************************************************************/
function CaracterNoValEmail(Char)
{
	//Codigo valida caracteres del mail, 5 feb	
	if(Char.length!=1) 
    		return false;
    Char=Char.toLowerCase();
    RefString='|°!#$%&/()=?\¿¡*][{}^:;,<>+';
    if (RefString.indexOf (Char.toLowerCase(), 0) == -1) 
    	return false;
    return true;
}

/*****************************************************************************************/
function ValidaEmail2(email)
{
	//alert(email);
	var posArroba=email.indexOf("@")
	var posPunto=email.indexOf(".")
	var largo=email.length
	
	for (Cont=0; Cont < email.length; Cont++) 
	{
    	StrChar = email.charAt(Cont);	
		if(CaracterNoValEmail(StrChar))
    		return false;
	}	
				
	if (posArroba==-1)
	{
		return false;
	}
	if (posPunto==-1)
	{
		return false;
	}
	if (posArroba < 1)
	{
		return false;
	}
	
	return true;
}


//**********************************************************
function ValidaEmail2_OLD(email)
{
	//alert(email);
	var posArroba=email.indexOf("@")
	var posPunto=email.indexOf(".")
	var largo=email.length
		
		
	for (Cont=0; Cont < email.length; Cont++) 
	{
    	StrChar = email.charAt(Cont);	
		if(!CaracterValidoEmail(StrChar))
    		return false;
	}	
		
	if (largo < 6)
	{
		return false;
	}
	if (posArroba==-1)
	{
		return false;
	}
	if (posPunto==-1)
	{
		return false;
	}
	if (posArroba < 1)
	{
		return false;
	}
	
	/*if (posPunto < posArroba)
	{
		return false;
	}*/
	
	/*if (posPunto <= posArroba+2)
	{
		return false;
	}*/
	
	var strEmailSig = email.substring(largo,posArroba+1);
	var posPunto2 = strEmailSig.indexOf(".");
	
	//alert(posPunto2);
	
	if(posPunto2<=0)
		{
			return false;
		}
	
	if((email.substring(largo,largo-1)==".")||(email.substring(largo,largo-1)=="@"))
	{
		return false;
	}
	
	if (largo <= posPunto+2)
	{
		return false;
	}
	//alert("OK");
	return true;
}

//*********************************************************


function PasarTodasMayusculas(strValor)
{
	strValor = Trim(strValor);
	if (strValor != '')
	{
		strValor = strValor.toUpperCase();
	}
	return strValor;
}


/*****************************************************************************************/
function Comparar_Fecha(String1,String2,Formato)
{
 // String1:objeto que contiene la primera fecha 
 // String2: objeto que contiene la segunda fecha 


   // Si los dia y los meses llegan con un valor menor que 10 
	// Se concatena un 0 a cada valor dentro del string  
	if (String1.substring(1,2)=="/") {
	  String1="0"+String1
	}
	if (String1.substring(4,5)=="/"){
	  String1=String1.substring(0,3)+"0"+String1.substring(3,9)
	}
	
	if (String2.substring(1,2)=="/") {
	  String2="0"+String2
	}
	if (String2.substring(4,5)=="/"){
	  String2=String2.substring(0,3)+"0"+String2.substring(3,9)
	 
	}
	
   if (Formato == "dma"){
		dia1=String1.substring(0,2);
		mes1=String1.substring(3,5);
		anyo1=String1.substring(6,10);
		dia2=String2.substring(0,2);
		mes2=String2.substring(3,5);
		anyo2=String2.substring(6,10);
   }

   if (Formato=="amd"){
   		dia1=String1.substring(8,10);
		mes1=String1.substring(5,7);
		anyo1=String1.substring(0,4);
		dia2=String2.substring(8,10);
		mes2=String2.substring(5,7);
		anyo2=String2.substring(0,4);
   }
   if (Formato == "mda"){
   		mes1=String1.substring(0,2);
		dia1=String1.substring(3,5);
		anyo1=String1.substring(6,10);
		mes2=String2.substring(0,2);
		dia2=String2.substring(3,5);
		anyo2=String2.substring(6,10);
   }
   
   if (dia1 == "08")	// parseInt("08") == 10		base octogonal
		dia1 = "8";
	if (dia1 == '09')	// parseInt("09") == 11		base octogonal
		dia1 = "9";
	if (mes1 == "08")	// parseInt("08") == 10		base octogonal
		mes1 = "8";
	if (mes1 == "09")	// parseInt("09") == 11		base octogonal
		mes1 = "9";
	if (dia2 == "08")	// parseInt("08") == 10		base octogonal
		dia2 = "8";
	if (dia2 == '09')	// parseInt("09") == 11		base octogonal
		dia2 = "9";
	if (mes2 == "08")	// parseInt("08") == 10		base octogonal
		mes2 = "8";
	if (mes2 == "09")	// parseInt("09") == 11		base octogonal
		mes2 = "9";
   dia1=parseInt(dia1);
   dia2=parseInt(dia2);
   mes1=parseInt(mes1);
   mes2=parseInt(mes2);
   anyo1=parseInt(anyo1);
   anyo2=parseInt(anyo2);
   
   
   if (anyo1>anyo2)
		{
		return false;
		}
	if ((anyo1==anyo2) && (mes1>mes2))
		{
		return false;
		}
	if ((anyo1==anyo2) && (mes1==mes2) && (dia1>dia2))
		{
		return false;
		}	  
					  
	 return true;

}


/*****************************************************************************************/
function Mascara(InString, Mask) {
    	LenStr = InString.length;
    	LenMsk = Mask.length;
    	if ((LenStr==0) || (LenMsk==0))
    		return false;
    	if (LenStr != LenMsk)
    		return false;
    	TempString=""
    	for (Cont=0; Cont < InString.length; Cont++) {
    		StrChar = InString.charAt(Cont);
    		MskChar = Mask.charAt(Cont);
    		if (MskChar == '9') {
    			if(!esNumerico(StrChar))
    				return false;
    		}
    		else if (MskChar == 'A') {
    			if(!esAlfabetico(StrChar))
    				return false;
    		}
    		else if (MskChar == 'X') {
    			if(!esAlfaNumerico(StrChar))
    				return false;
    		}
    		else {
    			if (MskChar != StrChar) // compara otros caracteres
    				return false;		// ej: los / de la fecha
    		}
    	}
    	return true;
}


/*======================================================================================    
Funcion que verifica si una fecha es valida
InString: String a evaluar
Formato:	dma (dia mes ano)
			mda (mes dia ano)
			amd (ano mes dia)
Retorna : Un Booleano
*/
function EsFecha(InString,formato) {
		//Agrega ceros a la fecha		
		if (InString.substring(1,2)=="/") {
		  InString="0"+InString
		}
		if (InString.substring(4,5)=="/"){
		  InString=InString.substring(0,3)+"0"+InString.substring(3,9)
		}
	
		
		if (formato == "dma"){
			dia=InString.substring(0,2);
			mes=InString.substring(3,5);
			anyo=InString.substring(6,10);
		}
		if (formato == "mda"){
			mes=InString.substring(0,2);
			dia=InString.substring(3,5);
			anyo=InString.substring(6,10);
		}
		if (formato == "amd"){
			anyo=InString.substring(0,4);
			mes=InString.substring(5,7);
			dia=InString.substring(8,10);
		}
		if (dia == '08') dia = '8';	// parseInt("08") == 10		base octogonal
		if (dia == '09') dia = '9';	// parseInt("09") == 11		base octogonal
		if (mes == '08') mes = '8';	// parseInt("08") == 10		base octogonal
		if (mes == '09') mes = '9'; // parseInt("09") == 11		base octogonal
		dia=parseInt(dia);
		mes=parseInt(mes);
		anyo=parseInt(anyo);
		if (anyo < 1900) return false;    // Anyo mayor a 1900 (por la Base de Datos)
		mes = mes - 1;  // El mes se representa del 0 al 11 (solo para la validación)
		esfecha = new Date(anyo,mes,dia);
		if (dia == esfecha.getDate()){
			if(mes == esfecha.getMonth()){
				if(anyo == esfecha.getFullYear()){
					return true;
				}
			}
		}
		return false;
}

/*======================================================================================
Funcion que solo permite el ingreso de datos en un determinado formato
InString	:	String a evaluar.
Mask		:	Formato que debe poseer el String a evaluar
				Ej: '99/99/9999' mascara para una fecha
				'9' - Numero
				'A' - Alfabetico
				'X' - AlfaNumerico
Retorna : Un Booleano
*/

function Mascara2(obj, Mask) {
		InString = obj.value;
    	LenStr = InString.length;
    	LenMsk = Mask.length;
    	if ((LenStr==0) || (LenMsk==0))
    		return false;	
    	
    	if (LenStr != LenMsk && ( Mascara(Mask,'99/99/9999')==true ||Mascara(Mask,'99-99-9999')==true) ){
    		//Agrega ceros a la fecha		
			if (InString.substring(1,2)=="/" || InString.substring(1,2)=="-") {
				InString="0"+InString
			}
			if (InString.substring(4,5)=="/" || InString.substring(4,5)=="-" ){
				InString=InString.substring(0,3)+"0"+InString.substring(3,9)
			}
			LenStr = InString.length;
    		LenMsk = Mask.length;
    	}	
    	if (LenStr != LenMsk){
    		return false;
    	}
    	TempString=""
    	for (Cont=0; Cont < InString.length; Cont++) {
    		StrChar = InString.charAt(Cont);
    		MskChar = Mask.charAt(Cont);
    		if (MskChar == '9') {
    			if(!esNumerico(StrChar))
    				return false;
    		}
    		else if (MskChar == 'A') {
    			if(!esAlfabetico(StrChar))
    				return false;
    		}
    		else if (MskChar == 'X') {
    			if(!esAlfaNumerico(StrChar))
    				return false;
    		}
    		else {
    			if (MskChar != StrChar) // compara otros caracteres
    				return false;		// ej: los / de la fecha
    		}
    	}
    	obj.value = InString;
    	return true;
    	
}

/*****************************************************************************************/
function Replace(Expression, Find, Replace)
{
	var temp = Expression;
	var a = 0;
	var i
	
	for (var i = 0; i < Expression.length; i++) 
	{
		a = temp.indexOf(Find);
		if (a == -1)
			break
		else
			temp = temp.substring(0, a) + Replace + temp.substring((a + Find.length));
	}
	return temp;
	
}

/*****************************************************************************************/
//Agregado 05 febrero 2004**************************************************
function esAlfanumerico2(Char) {
    	if(Char.length!=1) 
    		return false;
    	Char=Char.toLowerCase();
    	RefString='abcdefghijklmnñopqrstuvwxyz áéíóúü.-/()0123456789';
    	if (RefString.indexOf (Char.toLowerCase(), 0) == -1) 
    		return false;
    	return true;
}

/*****************************************************************************************/
function ValidaCaracteres(Campo)
{
	if (Campo.length==0)
		return false
		
	for (Cont=0; Cont < Campo.length; Cont++) 
	{
    	StrChar = Campo.charAt(Cont);	
		if(!esAlfanumerico2(StrChar))
    		return false;
	}
	
	return true;
}
//************************************************************************

function ValidaFecha(Obj,Tipo)
		{
			if (Obj.value=='')
				return true;
		
		
			if (Tipo=='Fecha')
			{
				//DEBEN SER SOLO NUMEROS
				if (Mascara2(Obj,'99/99/9999')==false && Mascara2(Obj, '99-99-9999')==false)
				{
					var Msg = 'Debe Ingresar una Fecha Válida';
					createWindow('Advertencia', Msg ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
					Obj.value='';
					Obj.focus();	
					return false;			
				}	
				
				strAuxDia=Obj.value.substring(2,0);
				strAuxMes=Obj.value.substring(5,3);
				strAuxAno=Obj.value.substring(10,6);
				
				if (valFechas(strAuxAno, strAuxMes, strAuxDia)==false)
				{
					var Msg = 'Debe Ingresar una Fecha Válida';
					createWindow('Advertencia', Msg ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
					Obj.select();
					Obj.focus();	
					return false;			
				}		
				
				//NO DEBE SER MAYOR A LA FECHA ACTUAL
				if(!Comparar_Fecha(Obj.value,document.form1.FECHAHOY.value,"dma"))
				{
					var Msg = 'La Fecha no debe ser mayor a Hoy.';
					
					createWindow('Advertencia', Msg ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
					Obj.select();
					Obj.focus();	
					return false;
				}
			}
			else
			{
				//VALIDAR FORMATO
				if (Mascara2(Obj,'99/9999')==false && Mascara2(Obj,'99-9999')==false)
				{
					
					createWindow('Advertencia', 'Debe ingresar un período de pago con formato válido' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
					Obj.value='';
					Obj.focus();	
					return false;			
				}
				
				strAuxMes = Obj.value.substring(2,0);
				strAuxAno = Obj.value.substring(7,3);
				
				if(strAuxAno==window.document.form1.FECHAHOY.value.substring(10,6))
				{
					if(strAuxMes>=window.document.form1.FECHAHOY.value.substring(5,3))
					{
						
						createWindow('Advertencia', 'Período debe ser menor a fecha actual.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
						Obj.value='';
						Obj.focus();	
						return false;			
					}
				}
				else
				{
					if (strAuxAno>window.document.form1.FECHAHOY.value.substring(10,6))
					{
						//alert('Período debe ser menor a fecha actual.');
						createWindow('Advertencia', 'Período debe ser menor a fecha actual.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
						
						Obj.value='';
						Obj.focus();	
						return false;
					}
				}	
			}		
						
			if (strAuxAno < 2002)
			{
				//alert('Debe ingresar una Fecha mayor o igual que 10/2002');
				createWindow('Advertencia', 'Debe ingresar una Fecha mayor o igual que 10/2002.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
				Obj.value='';
				Obj.focus();	
				return false;				
			}
				
			//SI AÑO ES 2002 VALIDAR QUE MES SEA MAYOR O IGUAL A 10
			if(strAuxAno==2002)
			{
				if(strAuxMes < 10)
				{
					//alert('Debe Ingresar una Fecha mayor o igual que 10/2002');
					createWindow('Advertencia', 'Debe ingresar una Fecha mayor o igual que 10/2002.' ,255, '#D6E1F5', 1, 1, 220, 140,"alerticon.gif","alert","");
					Obj.value='';
					Obj.focus();	
					return false;				
				}			
			}
			
			
		}
		
/*======================================================================================    
Funcion que verifica si el número ingresado está en el Rango de los Enteros de Sql
Char	:	Caracter a evaluar.
Retorna : Un Booleano
*/
function esRangoEnteroSql(numero) {
		if( numero < -2147483647 || numero > 2147483647 )
			return false;
		else
			return true;
}

function getYear(d) {
return (d < 1000) ? d + 1900 : d;
}

function isDate (year, month, day) {
// month argument must be in the range 1 - 12
month = month - 1; // javascript month range : 0- 11
var tempDate = new Date(year,month,day);
if ( (getYear(tempDate.getYear()) == year) &&
(month == tempDate.getMonth()) &&
(day == tempDate.getDate()) )
return true;
else
return false
}

function GeneraDv(T)
{
T = T.replace('.','');

T = T.replace(',','');

var M=0,S=1;
for(;T;T=Math.floor(T/10))
S=(S+T%10*(9-M++%6))%11;
return S?S-1:'k';
}


function ordenar_select_numerico(o) 
{
    var v=new Array();
    for (var i=0; i<o.options.length; i++) {
        v[v.length]=new Array(o[i].text,o[i].value);
    }
    v.sort(compara_option);
    for (var i=0; i<o.options.length; i++) {
        o[i]=new Option(v[i][0],v[i][1],false,false);
    }
}

function compara_option(a, b) 
{
    return ( parseFloat(a[1]) < parseFloat(b[1]) ? "-1":"1");
}

function getObjInnerText (obj) {
	return (obj.innerText) ? obj.innerText : (obj.textContent) ? obj.textContent : "";
} 
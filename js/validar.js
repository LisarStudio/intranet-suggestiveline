function replacestring(strxml,stringval,stringrep)
{

	strxml+=stringval;
	var strxmlsp=strxml.split(stringval);
	var strreturn="";
	for(var i=0;i<strxmlsp.length;i++)
	{
		var reemp="";
		if(i<(strxmlsp.length-2))
		{
			reemp=stringrep;
		}
		strreturn+=strxmlsp[i]+reemp;
	}
	return(strreturn);
}



  var separator = ",";  // use comma as 000's separator
  var decpoint = ".";  // use period as decimal point
  var percent = "%";
  var currency = "$";  // use dollar sign for currency

  function formatNumber(number, format, print) {  // use: formatNumber(number, "format")
    if (print) document.write("formatNumber(" + number + ", \"" + format + "\")<br>");

    if (number - 0 != number) return null;  // if number is NaN return null
    var useSeparator = format.indexOf(separator) != -1;  // use separators in number
    var usePercent = format.indexOf(percent) != -1;  // convert output to percentage
    var useCurrency = format.indexOf(currency) != -1;  // use currency format
    var isNegative = (number < 0);
    number = Math.abs (number);
    if (usePercent) number *= 100;
    format = strip(format, separator + percent + currency);  // remove key characters
    number = "" + number;  // convert number input to string

     // split input value into LHS and RHS using decpoint as divider
    var dec = number.indexOf(decpoint) != -1;
    var nleftEnd = (dec) ? number.substring(0, number.indexOf(".")) : number;
    var nrightEnd = (dec) ? number.substring(number.indexOf(".") + 1) : "";

     // split format string into LHS and RHS using decpoint as divider
    dec = format.indexOf(decpoint) != -1;
    var sleftEnd = (dec) ? format.substring(0, format.indexOf(".")) : format;
    var srightEnd = (dec) ? format.substring(format.indexOf(".") + 1) : "";

     // adjust decimal places by cropping or adding zeros to LHS of number
    if (srightEnd.length < nrightEnd.length) {
      var nextChar = nrightEnd.charAt(srightEnd.length) - 0;
      nrightEnd = nrightEnd.substring(0, srightEnd.length);
      if (nextChar >= 5) nrightEnd = "" + ((nrightEnd - 0) + 1);  // round up

 // patch provided by Patti Marcoux 1999/08/06
      while (srightEnd.length > nrightEnd.length) {
        nrightEnd = "0" + nrightEnd;
      }

      if (srightEnd.length < nrightEnd.length) {
        nrightEnd = nrightEnd.substring(1);
        nleftEnd = (nleftEnd - 0) + 1;
      }
    } else {
      for (var i=nrightEnd.length; srightEnd.length > nrightEnd.length; i++) {
        if (srightEnd.charAt(i) == "0") nrightEnd += "0";  // append zero to RHS of number
        else break;
      }
    }

     // adjust leading zeros
    sleftEnd = strip(sleftEnd, "#");  // remove hashes from LHS of format
    while (sleftEnd.length > nleftEnd.length) {
      nleftEnd = "0" + nleftEnd;  // prepend zero to LHS of number
    }

    if (useSeparator) nleftEnd = separate(nleftEnd, separator);  // add separator
    var output = nleftEnd + ((nrightEnd != "") ? "." + nrightEnd : "");  // combine parts
    output = ((useCurrency) ? currency : "") + output + ((usePercent) ? percent : "");
    if (isNegative) {
      // patch suggested by Tom Denn 25/4/2001
      output = (useCurrency) ? "(" + output + ")" : "-" + output;
    }

	output = replacestring(output,",","z");
    output = replacestring(output,".",",");
	output = replacestring(output,"z",".");
    return output;
  }

  function strip(input, chars) {  // strip all characters in 'chars' from input
    var output = "";  // initialise output string
    for (var i=0; i < input.length; i++)
      if (chars.indexOf(input.charAt(i)) == -1)
        output += input.charAt(i);
    return output;
  }

  function separate(input, separator) {  // format input using 'separator' to mark 000's
    input = "" + input;
    var output = "";  // initialise output string
    for (var i=0; i < input.length; i++) {
      if (i != 0 && (input.length - i) % 3 == 0) output += separator;
      output += input.charAt(i);
    }
    return output;
  }


function mayorque(dblvalor1, dblvalor2)
{
	return(dblvalor1>dblvalor2);
}

function menorque(dblvalor1, dblvalor2)
{
	return(dblvalor1<dblvalor2);
}

function menorigual(dblvalor1, dblvalor2)
{
	return(dblvalor1<=dblvalor2);
}

function mayus(e) {
    e.value = e.value.toUpperCase();
}

 //
// Function para limitar key presses para texto numero, fono,
// zip codes, letters, etc.  To use:
// <input ... onKeyPress="return valkey2( this, 'numero', event )">
//
function valkeyx( selectObj, type, evt )
 {




  var keyCode = 0;
  var ret_val = true;

  if (evt) {
    keyCode = evt.keyCode || evt.which;
   }
  else {
    // The old version of this file did not use the evt parameter
    // and would only work under IE.
    keyCode = window.event.keyCode;
   }
//alert(keyCode);
  // Allow special characters: BACKSPACE, TAB, RETURN, LEFT ARROW,
  // RIGHT ARROW to go through
  if ((keyCode == 8) || (keyCode == 9) || (keyCode == 13)
   || (keyCode == 37) ) {
    return (ret_val);
   }

  if (type == 'telefono') {
    // Numeric values and punctuation are OK
	ret_val = ((keyCode >= 48) && (keyCode <= 57))
	|| (keyCode == 45)
			|| (keyCode == 46)
			|| (keyCode == 40)
			|| (keyCode == 41);

   }
  else if (type == 'observacion') {

    ret_val = ((keyCode >= 48) && (keyCode <= 57))
            || ((keyCode >= 65) && (keyCode <= 90))
            || ((keyCode >= 97) && (keyCode <= 122))
			|| (keyCode == 32)
			|| (keyCode == 64)
			|| (keyCode == 44)
			|| (keyCode == 45)
			|| (keyCode == 46)
            || (keyCode == 47)
			|| (keyCode == 59)
			|| (keyCode == 40)
			|| (keyCode == 41)
			|| (keyCode == 36)
			|| (keyCode == 37)
			|| (keyCode == 209)
			|| (keyCode == 241)
			;
/*
			espacio 32
@ 64
, 44
- 45
. 46
/ 47
; 59
( 40
) 41
$ 36
% 37
Ñ 209
ñ 241
*/
	if (ret_val)
	{
        ret_val=mayuscula(evt);
        if (ret_val)
            {
                if (!window.event)
                    {
                     ret_val=false;
                    }
            }
	}

   }
else if (type == 'nombre_informatico') {

    ret_val = ((keyCode >= 48) && (keyCode <= 57))
            || ((keyCode >= 65) && (keyCode <= 90))
            || ((keyCode >= 97) && (keyCode <= 122))
			|| (keyCode == 32)
			|| (keyCode == 64)
			|| (keyCode == 44)
			|| (keyCode == 45)
			|| (keyCode == 46)
            || (keyCode == 47)
			|| (keyCode == 59)
			|| (keyCode == 40)
			|| (keyCode == 41)
			|| (keyCode == 36)
			|| (keyCode == 37)
			|| (keyCode == 38)
			|| (keyCode == 164)
			|| (keyCode == 165)
			|| (keyCode == 95)
			;
/*
			espacio 32
@ 64
, 44
- 45
. 46
/ 47
; 59
( 40
) 41
$ 36
% 37
Ñ 209
ñ 241
*/
	if (ret_val)
	{

        if (ret_val)
            {
                if (!window.event)
                    {
                     //ret_val=false;
                     ret_val = ret_val;
                    }
            }
	}

   }

   else if (type == 'observacion2') {

    ret_val = ((keyCode >= 48) && (keyCode <= 57))
            || ((keyCode >= 65) && (keyCode <= 90))
            || ((keyCode >= 97) && (keyCode <= 122))
			|| (keyCode == 32)
			|| (keyCode == 64)
			|| (keyCode == 44)
			|| (keyCode == 45)
			|| (keyCode == 46)
            || (keyCode == 47)
			|| (keyCode == 59)
			|| (keyCode == 40)
			|| (keyCode == 41)
			|| (keyCode == 36)
			|| (keyCode == 35)
			|| (keyCode == 42)
			|| (keyCode == 37)
			|| (keyCode == 38)
			|| (keyCode == 39)
			|| (keyCode == 164)
			|| (keyCode == 165)
			|| (keyCode == 95)
			|| (keyCode == 209)
			|| (keyCode == 241)
			|| (keyCode == 226)
			|| (keyCode == 233)
			|| (keyCode == 237)
			|| (keyCode == 243)
			|| (keyCode == 250)
			;
/*
			espacio 32
@ 64
, 44
- 45
. 46
/ 47
; 59
( 40
) 41
$ 36
% 37
Ñ 209
ñ 241
*/
	if (ret_val)
	{



        ret_val =cambiar_comilla(evt);
	}

   }
  else if (type == 'numero') {
    // Simply test for a numeric value
    ret_val = ((keyCode >= 48) && (keyCode <= 57))
            || (keyCode == 44)
			|| (keyCode == 45)
			|| (keyCode == 46);
    if (ret_val)
	{
        ret_val=cambiar_punto(evt);

	}
   }
   else if (type == 'fecha') {
    // Simply test for a numeric value
    ret_val = ((keyCode >= 48) && (keyCode <= 57))
            || (keyCode == 47)
			|| (keyCode == 45);
   }
   else if (type == 'formato') {
    // Simply test for a numeric value
    ret_val =  (keyCode == 35)
            || (keyCode == 46);
   }
   else if (type == 'digito') {
	    // Simply test for a numeric value

	    if ( keyCode ==107)
	    		keyCode =75;

	    ret_val = ((keyCode >= 48) && (keyCode <= 57))
	            || (keyCode == 75);
  }
   else if (type == 'hora') {
	    ret_val = ((keyCode >= 48) && (keyCode <= 58));
  }

  return (ret_val);

 } // End of limit_keys()


 function mayuscula(evt) {
  tecla = (document.all) ? evt.keyCode : evt.which;
  if(tecla == 9 || tecla == 0) return false;
  if(tecla == 8) return true;
  if(window.Event){

      var pst1 = evt.currentTarget.selectionStart;
      var string_start = evt.currentTarget.value.substring(0,pst1);
      var pst2 = evt.currentTarget.selectionEnd;
      var string_end = evt.currentTarget.value.substring(pst2 ,evt.currentTarget.value.length);
      evt.currentTarget.value = string_start+ String.fromCharCode(tecla).toUpperCase()+ string_end;
      evt.currentTarget.selectionStart = pst1 + 1;
      evt.currentTarget.selectionEnd = pst1 + 1;
      evt.stopPropagation();
      return false;
  }
  else if (window.event){

  return evt.keyCode =   String.fromCharCode( evt.keyCode ).toUpperCase().charCodeAt(0);
  }
}


 function cambiar_punto(evt) {
  tecla = (document.all) ? evt.keyCode : evt.which;
  if(tecla == 9 || tecla == 0) return false;
  if(tecla == 8) return true;
  if(window.Event){
      if (evt.keyCode==46)
        {
          var pst1 = evt.currentTarget.selectionStart;
          var string_start = evt.currentTarget.value.substring(0,pst1);
          var pst2 = evt.currentTarget.selectionEnd;
          var string_end = evt.currentTarget.value.substring(pst2 ,evt.currentTarget.value.length);
          evt.currentTarget.value = string_start+ ","+ string_end;
          evt.currentTarget.selectionStart = pst1 + 1;
          evt.currentTarget.selectionEnd = pst1 + 1;
          evt.stopPropagation();
          return false;
        }
        else
            return true;

  }
  else if (window.event){
    if (evt.keyCode==46)
        {
         evt.keyCode = 44;
        }
  return true;
  }
}

function cambiar_comilla(evt) {
  tecla = (document.all) ? evt.keyCode : evt.which;
  if(tecla == 9 || tecla == 0) return false;
  if(tecla == 8) return true;
  if(window.Event){
      if (evt.keyCode==39)
        {
          var pst1 = evt.currentTarget.selectionStart;
          var string_start = evt.currentTarget.value.substring(0,pst1);
          var pst2 = evt.currentTarget.selectionEnd;
          var string_end = evt.currentTarget.value.substring(pst2 ,evt.currentTarget.value.length);
          evt.currentTarget.value = string_start+ getcharesp(7) + string_end;
          evt.currentTarget.selectionStart = pst1 + 1;
          evt.currentTarget.selectionEnd = pst1 + 1;
          evt.stopPropagation();
          return false;
        }
        else
            return true;

  }
  else if (window.event){
    if (evt.keyCode==39)
        {
         evt.keyCode = 180;
        }
  return true;
  }
}
function valor(strvalor)
{
	var strv= replacestring(strvalor," ","");
	strv=replacestring(strv,"%","");
	strv=replacestring(strv,".","");
	strv=replacestring(strv,",",".");
	strv=replacestring(strv,"$","");
	if (strv=="")
	{
		strv="0";
	}
	return(parseFloat(strv));
}


function valida_fecha(varcontrol)
{
	var fecha = varcontrol.value;
	var cont =0;
	var dia="";
	var mes="";
	var anyo="";

	if (fecha=="" || fecha=="0")
	{
		return;
	}

	for (var i=0;i<fecha.length ; i++)
	{
		if (fecha.charAt(i)=="-")
		{
			cont++;
		}
	}

//////////////////////////////
	if ( cont == 0)
	{
		if (fecha.length == 6)  //  010103
		{
			dia=fecha.substring(4,2);
			mes=fecha.substring(2,2);
			anyo=fecha.substring(0,2);
		}
		else
		{
			if ( fecha.length ==8) // 01012003
			{
				dia=fecha.substring(6,2);
				mes=fecha.substring(4,4);
				anyo=fecha.substring(0,4);
			}
			else
			{
                alert("Fecha no valida formato aaaa-mm-dd");
                varcontrol.value="";
				return;
			}
		}
	}
	else
	{
		if (cont == 2)
		{
			var arrfecha = fecha.split("-");
			dia = arrfecha[2];
			mes = arrfecha[1];
			anyo= arrfecha[0];
		}

		else
		{
			alert("Fecha no valida formato aaaa-mm-dd");
            varcontrol.value="";
		}
	}


	if ((dia=="") || (mes=="") || (anyo==""))
	{
		alert("Fecha no valida formato aaaa-mm-dd");
        varcontrol.value="";
		return ;
	}


	if (dia.length==1)	dia = "0" +dia;
	if (mes.length==1)	mes = "0" + mes;
	if (anyo.length==2)
	{
		if (anyo<40 )
		{
			anyo = "20" + anyo;
		}
		else
		{
			anyo = "19" + anyo;
		}
	}

	var	fechadesp = anyo+"-"+mes+"-"+dia;
	if (dia == '08') dia = '8';
	if (dia == '09') dia = '9';
	if (mes == '08') mes = '8';
	if (mes == '09') mes = '9';

	dia=parseInt(dia);
	mes=parseInt(mes);
	anyo=parseInt(anyo);

	if((anyo< 1900) || (anyo > 2100) || (mes < 1) || (mes > 12) || (dia < 1) || (dia > 31))
	{
        alert("Fecha no valida formato aaaa-mm-dd");
        varcontrol.value="";
		return ;
	}
	else
	{
	   if((anyo%4 != 0) && (mes == 2) && (dia > 28))
           {
            alert("Fecha no valida formato aaaa-mm-dd");
            varcontrol.value="";
            return ;

           }

	   else
	   {
		  if ((((mes == 4) || (mes == 6) || (mes == 9) || (mes==11)) && (dia>30)) || ((mes==2) && (dia>29)))
              {
                  alert("Fecha no valida formato aaaa-mm-dd");
                  varcontrol.value="";
                  return ;
              }

	   }
	}

	varcontrol.value =fechadesp

}


function valida_numero(varcontrol)
{
	var strnumero = varcontrol.value;

	var cont =0;

	if (strnumero=="")
	{
		return;
	}

    strnumero=replacestring(strnumero,".","");

	for (var i=0;i<strnumero.length ; i++)
	{
		if (strnumero.charAt(i)==",")
		{
			cont++;
		}
	}

//////////////////////////////
	if ( cont > 1)
	{
        alert("Numero no valido");
        varcontrol.value="";
        return;

	}


	varcontrol.value =strnumero

}


  function flechas (field, evt) {
       var keyCode = document.layers ? evt.which : document.all ? evt.keyCode : evt.keyCode;

       if (keyCode !=40)
	   {
		   if (keyCode != 38 )
		   {
			 return true;
			}
		   else {

			 var el=getPrevElement(field);
			 if (el.type!='hidden')
                 {
                el.focus();
                el.select();
                 }

			 else
                 {
                     while (el.type=='hidden')
                        {
                         el=getPrevElement(el);
                        }
                        el.focus();
                        el.select();

                 }

			 return false;
		   }
	    }
       else {

         var el=getNextElement(field);
         if (el.type!='hidden')
             {
                 el.focus();
                 el.select();
             }

         else
             {
            while (el.type=='hidden')
                {
                el=getNextElement(el);
                }

            el.focus();
            el.select();
             }

         return false;
       }
     }
//onkeydown="return tabOnEnter(this, event)"
  function tabOnEnter (field, evt) {
       var keyCode = document.layers ? evt.which : document.all ? evt.keyCode : evt.keyCode;

       if (keyCode == 13)
		{

         var el=getNextElement(field);
         if (el.type!='hidden')
           {
            el.focus();
			if (el.type=='text') el.select();
           }
         else
             {
            while (el.type=='hidden')
                {
               el=getNextElement(el);
                }
            el.focus();
            if (el.type=='text') el.select();
             }
         return false;
       }
     }


  function tabOnEnter2 (field, evt) {
       var keyCode = document.layers ? evt.which : document.all ? evt.keyCode : evt.keyCode;

       if (keyCode != 13 && keyCode !=9 && keyCode !=40)
	   //if (keyCode != 13)
		{
		   if (keyCode != 38 )
		   {
			 return true;
			}
		   else {

			 var el=getPrevElement(field);
			 if (el.type!='hidden')
                 {
				el.focus();
                if (el.type=='text') el.select();
                 }
			 else
                 {
				while (el.type=='hidden')
                    {
                   el=getPrevElement(el);
                    }

				el.focus();
                if (el.type=='text') el.select();
                 }
			 return false;
		   }
	    }
       else {

         var el=getNextElement(field);
         if (el.type!='hidden')
           {
            el.focus();
			if (el.type=='text') el.select();
           }
         else
             {
            while (el.type=='hidden')
                {
               el=getNextElement(el);
                }
            el.focus();
            if (el.type=='text') el.select();
             }
         return false;
       }
     }

	function getNextElement (field) {
       var form = field.form;
       for (var e = 0; e < form.elements.length; e++) {
         if (field == form.elements[e])
             break;
       }
       return form.elements[++e % form.elements.length];
     }


	 function getPrevElement (field) {
       var form = field.form;
       for (var e = 0; e < form.elements.length; e++) {
         if (field == form.elements[e])
             break;
       }
	   if (e>0)
	   {
            e--;
	   }
	   else
	   {
            e=form.elements.length-1;
	   }
       return form.elements[e];
     }



//onblur="valtexto("nombre",40)"
function valtexto(tipo,longitud)
{

	var varcontrol=window.event.srcElement;
	var scrcampo = varcontrol.value;
	scrcampo.toUpperCase();
//	if ((scrcampo > longitud)  || (scrcampo.length == 0) )
	if (scrcampo.length > longitud)
	{
		alert ("Largo m"+getcharesp(0)+"ximo permitido "+longitud+ " Caracteres");
		varcontrol.value=scrcampo.substring(0,longitud);
		varcontrol.focus();
		return;
	}
	if (valblanco(scrcampo))
	{
		varcontrol.value="";
		return;
	}

	switch(tipo)
	{
		case "entero":
			{
				if (validastring (scrcampo,"0123456789.") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value=formatNumber(replacestring(varcontrol.value,".",""),"#,##0");
				}

			return;
			}
		case "negativo":
			{
				if (validastring (scrcampo,"0123456789-") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
			return;
			}
		case "numero":
			{
				if (validastring (scrcampo,"-0123456789.,") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
			return;
			}
		case "digito":
			{
				if (validastring (scrcampo,"0123456789Kk") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "nombre":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ ?a" ) == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "nombre_informatico":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz_-0123456789" ) == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "telefono":
			{
				if (validastring (scrcampo,"0123456789-()") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					var cont1=0;
					var cont2=0;
					for (var i=0; i < scrcampo.length; i++ )
					{
						if (scrcampo.charAt(i)== "(" )
						{
							cont1++;
						}
						else
						{
							if (scrcampo.charAt(i)== ")")
							{
								cont2++;
							}
						}
					}
					if (cont1 != cont2)
					{
						alert ("Campo in"+getcharesp(0)+"alido")
						varcontrol.value="";
						varcontrol.focus();
						return(false);
					}
				}
			return;
			}
		case "observacion":
			{
//				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_()$?a") == false)
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_/()$%?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "observacion2":
			{
//				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_()$?a") == false)
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZa"+getcharesp(0)+getcharesp(1)+getcharesp(2)+getcharesp(3)+getcharesp(4)+getcharesp(5)+getcharesp(6)+"bcdefghijklmnopqrstuvwxyz .-0123456789#,:;_/\()$%@?a") == false)

				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
				return true;
			}

		case "sitio":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ.-0123456789,:;_/\\?=") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "mail":
			{
				if (validamail (scrcampo,"abcdefghijklmnopqrstuvwxyz.-0123456789:;_@") == false)
				{
					alert ("E-mail incorrecto");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "departamento":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "fecha":
			{
				if (validastring (scrcampo,"0123456789-/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if (valfecha(scrcampo)== false)
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
					else
					{

						if(Comparar_Fecha(varcontrol.value,txtfecha_sistema.value,'dma')==true)
						{
							return;
						}
						else
						{
							alert ("La fecha ingresada no puede ser mayor a la fecha actual");
							varcontrol.value="";
							varcontrol.focus();
							return;
						}

					}
				}
			}
		case "fechaesp":
			{
				if (validastring (scrcampo,"0123456789-/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if (valfecha(scrcampo)== false)
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
				}
				break;
			}
		case "hora":
			{
				if (validastring (scrcampo,"0123456789:") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if(valhora(scrcampo)==false||scrcampo==":")
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
				}
				break;
			}
		case "clave":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "periodo":
			{
				if (validastring (scrcampo,"0123456789/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}

		default:
			window.alert("Parametros de funci"+getcharesp(3)+"n valtexto incorrecto");
			return;
	}
}


function valtexto2(tipo,longitud,evt) // Funcion compatible con firefox y otros navegadores
{


	if (window.event) { // el navegador es IE

		var varcontrol=window.event.srcElement;
	}
	else // Otro navegador
	{
		var varcontrol=evt.target || evt.srcElement;
	}




	var scrcampo = varcontrol.value;
	scrcampo.toUpperCase();
//	if ((scrcampo > longitud)  || (scrcampo.length == 0) )
	if (scrcampo.length > longitud)
	{
		alert ("Largo m"+getcharesp(0)+"ximo permitido "+longitud+ " Caracteres");
		varcontrol.value=scrcampo.substring(0,longitud);
		varcontrol.focus();
		return;
	}
	if (valblanco(scrcampo))
	{
		varcontrol.value="";
		return;
	}

	switch(tipo)
	{
		case "entero":
			{
				if (validastring (scrcampo,"0123456789.") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value=formatNumber(replacestring(varcontrol.value,".",""),"#,##0");
				}

			return;
			}
		case "negativo":
			{
				if (validastring (scrcampo,"0123456789-") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
			return;
			}
		case "numero":
			{
				if (validastring (scrcampo,"-0123456789.,") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
			return;
			}
		case "digito":
			{
				if (validastring (scrcampo,"0123456789Kk") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "nombre":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ ?a" ) == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "nombre_informatico":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz_-0123456789" ) == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "telefono":
			{
				if (validastring (scrcampo,"0123456789-()") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					var cont1=0;
					var cont2=0;
					for (var i=0; i < scrcampo.length; i++ )
					{
						if (scrcampo.charAt(i)== "(" )
						{
							cont1++;
						}
						else
						{
							if (scrcampo.charAt(i)== ")")
							{
								cont2++;
							}
						}
					}
					if (cont1 != cont2)
					{
						alert ("Campo in"+getcharesp(0)+"alido")
						varcontrol.value="";
						varcontrol.focus();
						return(false);
					}
				}
			return;
			}
		case "observacion":
			{
//				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_()$?a") == false)
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_/()$%?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "observacion2":
			{
//				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789,:;_()$?a") == false)
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZa"+getcharesp(0)+getcharesp(1)+getcharesp(2)+getcharesp(3)+getcharesp(4)+getcharesp(5)+getcharesp(6)+getcharesp(7)+"bcdefghijklmnopqrstuvwxyz .-0123456789,:;_/()$%*#@?a&") == false)

				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
				return true;
			}

		case "sitio":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ.-0123456789,:;_/\\?=") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "mail":
			{
				if (validamail (scrcampo,"abcdefghijklmnopqrstuvwxyz.-0123456789:;_@") == false)
				{
					alert ("E-mail incorrecto");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "departamento":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ .-0123456789?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "fecha":
			{
				if (validastring (scrcampo,"0123456789-/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if (valfecha2(scrcampo,evt)== false)
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
					else
					{
						/*
						if(Comparar_Fecha(varcontrol.value,txtfecha_sistema.value,'dma')==true)
						{
							return;
						}
						else
						{
							alert ("La fecha ingresada no puede ser mayor a la fecha actual");
							varcontrol.value="";
							varcontrol.focus();
							return;
						}
						*/
					}
				}
			}
		case "fechaesp":
			{
				if (validastring (scrcampo,"0123456789-/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if (valfecha2(scrcampo,evt)== false)
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
				}
				break;
			}
		case "hora":
			{
				if (validastring (scrcampo,"0123456789:") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					if(valhora(scrcampo)==false||scrcampo==":")
					{
						alert ("Campo inv"+getcharesp(0)+"lido");
						varcontrol.value="";
						varcontrol.focus();
						return;
					}
				}
				break;
			}
		case "clave":
			{
				if (validastring (scrcampo,"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789?a") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}
		case "periodo":
			{
				if (validastring (scrcampo,"0123456789/") == false)
				{
					alert ("Campo inv"+getcharesp(0)+"lido");
					varcontrol.value="";
					varcontrol.focus();
					return;
				}
				else
				{
					varcontrol.value = scrcampo;
					return;
				}
			}

		default:
			window.alert("Parametros de funci"+getcharesp(3)+"n valtexto incorrecto");
			return;
	}
}




function validastring (strtexto,strtextopermitido)
{
	var swok=0;

	for (var i=0 ; i < strtexto.length ; i++ )
	{
		swok=0;
		for (var j=0 ; j < strtextopermitido.length; j++ )
		{
			charc=strtextopermitido.charCodeAt(j);
			if (charc==1121)
			{
				charc=209;
			}


			if ( strtexto.charCodeAt(i) == charc )
			{
				swok++;
				break;
			}

		}
		if (swok == 0 )
		{
			return (false);
		}
	}
	return (true);
}


function getcharesp(numero)
{
	try
	{
		var strget=String.fromCharCode(225,233,237,243,250,241,209,180);
	}
	catch (e)
	{
		var strget='áéíóúñÑ';
	}



	var arrstr=strget.split("");
	return(arrstr[numero]);
}


//retorna true si el campo tiene solo espacios en blanco
function valblanco(strcampo)
{
	var strtexto;
	strtexto=replacestring(strcampo," ","");
	if (strtexto.length==0)
	{
		return(true);
	}
	else
	{
		return(false);
	}
}


function valfecha()
{

	var varcontrol=window.event.srcElement;
	var fecha = varcontrol.value;
	var cont =0;
	var dia="";
	var mes="";
	var anyo="";

	if (fecha=="" || fecha=="0")
	{
		return;
	}

	for (var i=0;i<fecha.length ; i++)
	{
		if (fecha.charAt(i)=="/")
		{
			cont++;
		}
	}

//////////////////////////////
	if ( cont == 0)
	{
		if (fecha.length == 6)  //  010103
		{
			dia=fecha.substring(0,2);
			mes=fecha.substring(2,4);
			anyo=fecha.substring(4,6);
		}
		else
		{
			if ( fecha.length ==8) // 01012003
			{
				dia=fecha.substring(0,2);
				mes=fecha.substring(2,4);
				anyo=fecha.substring(4,8);
			}
			else
			{
				return(false);
			}
		}
	}
	else
	{
		if (cont == 2)
		{
			var arrfecha = fecha.split("/");
			dia = arrfecha[0];
			mes = arrfecha[1];
			anyo= arrfecha[2];
		}

		else
		{
			return(false);
		}
	}


	if ((dia=="") || (mes=="") || (anyo==""))
	{
		return (false);
	}

	if (dia.length==1)	dia = "0" +dia;
	if (mes.length==1)	mes = "0" + mes;
	if (anyo.length==2)
	{
		if (anyo<40 )
		{
			anyo = "20" + anyo;
		}
		else
		{
			anyo = "19" + anyo;
		}
	}

	var	fechadesp = dia+"/"+mes+"/"+anyo;

	if (dia == '08') dia = '8';
	if (dia == '09') dia = '9';
	if (mes == '08') mes = '8';
	if (mes == '09') mes = '9';

	dia=parseInt(dia);
	mes=parseInt(mes);
	anyo=parseInt(anyo);

	if((anyo< 1900) || (anyo > 2100) || (mes < 1) || (mes > 12) || (dia < 1) || (dia > 31))
	{
		return (false);
	}
	else
	{
	   if((anyo%4 != 0) && (mes == 2) && (dia > 28))
			return (false);
	   else
	   {
		  if ((((mes == 4) || (mes == 6) || (mes == 9) || (mes==11)) && (dia>30)) || ((mes==2) && (dia>29)))
		   return (false);
	   }
	}

	varcontrol.value =fechadesp
	return(true);
}


function valfecha2(scrcampo,evt)
{
	if (window.event) { // el navegador es IE

		var varcontrol=window.event.srcElement;
	}
	else // Otro navegador
	{
		var varcontrol=evt.target || evt.srcElement;
	}

	//var varcontrol=window.event.srcElement;

	var fecha = varcontrol.value;
	var cont =0;
	var dia="";
	var mes="";
	var anyo="";

	if (fecha=="" || fecha=="0")
	{
		return;
	}

	for (var i=0;i<fecha.length ; i++)
	{
		if (fecha.charAt(i)=="/")
		{
			cont++;
		}
	}

//////////////////////////////
	if ( cont == 0)
	{
		if (fecha.length == 6)  //  010103
		{
			dia=fecha.substring(0,2);
			mes=fecha.substring(2,4);
			anyo=fecha.substring(4,6);
		}
		else
		{
			if ( fecha.length ==8) // 01012003
			{
				dia=fecha.substring(0,2);
				mes=fecha.substring(2,4);
				anyo=fecha.substring(4,8);
			}
			else
			{
				return(false);
			}
		}
	}
	else
	{
		if (cont == 2)
		{
			var arrfecha = fecha.split("/");
			dia = arrfecha[0];
			mes = arrfecha[1];
			anyo= arrfecha[2];
		}

		else
		{
			return(false);
		}
	}


	if ((dia=="") || (mes=="") || (anyo==""))
	{
		return (false);
	}

	if (dia.length==1)	dia = "0" +dia;
	if (mes.length==1)	mes = "0" + mes;
	if (anyo.length==2)
	{
		if (anyo<40 )
		{
			anyo = "20" + anyo;
		}
		else
		{
			anyo = "19" + anyo;
		}
	}

	var	fechadesp = dia+"/"+mes+"/"+anyo;

	if (dia == '08') dia = '8';
	if (dia == '09') dia = '9';
	if (mes == '08') mes = '8';
	if (mes == '09') mes = '9';

	dia=parseInt(dia);
	mes=parseInt(mes);
	anyo=parseInt(anyo);

	if((anyo< 1900) || (anyo > 2100) || (mes < 1) || (mes > 12) || (dia < 1) || (dia > 31))
	{
		return (false);
	}
	else
	{
	   if((anyo%4 != 0) && (mes == 2) && (dia > 28))
			return (false);
	   else
	   {
		  if ((((mes == 4) || (mes == 6) || (mes == 9) || (mes==11)) && (dia>30)) || ((mes==2) && (dia>29)))
		   return (false);
	   }
	}

	varcontrol.value =fechadesp
	return(true);
}

function Comparar_Fecha(Obj1,Obj2,Formato) {
 // Obj1: objeto que contiene la primera fecha
 // Obj2: objeto que contiene la segunda fecha
   String1 = Obj1
   String2 = Obj2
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


function verificarutok (NumRut,Dv)
{
	var T_Factor = new Array(10);
	var T_Dv = new Array(10);
	var Suma;
	var Resto;
	var Ind;
	var i;

	if ((NumRut.length == 0) || (Dv.length == 0))
	{
		return (false);
	}

	var larrut = 9 - NumRut.length;
	for (i=0; i < larrut ; i++)
	{
		NumRut = "0" + NumRut;
	}

	for  (i=0; i< NumRut.length ; i++)
	{
		if ((parseInt(NumRut.charAt(i)) < 0) || (parseInt(NumRut.charAt(i)) > 9))
			{
			alert ("Rut incorrecto");
			return (false);
			}
	}

	T_Factor[0] = 4;
	T_Factor[1] = 3;
	T_Factor[2] = 2;
	T_Factor[3] = 7;
	T_Factor[4] = 6;
	T_Factor[5] = 5;
	T_Factor[6] = 4;
	T_Factor[7] = 3;
	T_Factor[8] = 2;

	for (i = 0; i <= 10; i++)
	{
		switch (i)
		{
		case 9:
			T_Dv[i] = "K";
			break
		case 10:
			T_Dv[i] = "0";
			break
		default:
			T_Dv[i] = 1 + i;
		}
	}
	Suma = 0;
	for (i = 0;  i<=(parseInt(NumRut.length)-1); i++)
	{
		Suma = (Suma + (NumRut.charAt(i) * T_Factor[i]));
	}

	Resto = (Suma % 11);
		Ind = 11 - Resto;

//	if (Ind==10) Ind="K";
//	if (Ind==11) Ind="0";
	if (T_Dv[Ind - 1] == Dv)
//	if (Ind == Dv)
	{
		//document.formprueba.numerorut.value=NumRut;
		return (true);
	}
	else
	{
		return (false);
	}
}


function valrut(varcontroldigito,varcontrolrut)
{

	if (varcontroldigito.value=="")
	{
		return true;
	}
	if(verificarutok(varcontrolrut.value,varcontroldigito.value)==false)
	{
		alert("Rut Inv"+getcharesp(0)+"lido");
		varcontroldigito.value="";
		varcontroldigito.focus();
		return false;
	}
	return true;

}


/////  formatea el numero, concatenando la parte entera
////   con la decimal y agregandole puntos y coma donde corresponda
function formateanumero (numentero,numdecimal,decimales)
{
	var boolnegativo =false;
	if(numentero.charAt(0)=="-")
	{
		numentero=replacestring(numentero,"-","")
		boolnegativo=true;
	}
	//alert("numentero=" + numentero + "\nnumdecimal=" + numdecimal +"\ndecimales="+decimales);
	if(numentero=="")
	{
		numentero="0";
	}
	if(numentero==""|| numentero==null)
		{
			return ("");
		}
	if(numentero.length > 3)
	{
		var contcero=0;
		var numenteropaso="";
		if(numentero==""||numentero==null)
		{
			return ("");
		}
		numentero = ""+numentero+"";
		//Elimina los ceros a la izquierda
		for (i=0; i<numentero.length ;i++ )
		{
			if (numentero.charAt(i) == "0" && contcero == 0)
			{
				numenteropaso += "";
				if (numentero.length-1 == i)
				{
					numenteropaso=0;
				}
			}
			else
			{
				contcero ++;
				numenteropaso += numentero.charAt(i);
			}
		}
		numentero=numenteropaso;

	////////////////////////
		var restopuntos   = (numentero.length % 3);
		var contcar       = 0;
		var numconformato ="";

		if (numentero.length > 3)
		{
				switch (restopuntos)
				{
					case 0:
						if (numentero.length>3)
						{
							for (i=0; i<numentero.length ;i++ )
								{
									contcar++;
									numconformato +=numentero.charAt(i);
									if ((contcar/3==1) && (numentero.charAt(i+1)!=""))
									{
										numconformato +=".";
										contcar=0;
									}
								}
						}
						else
						{
							numconformato=numentero;
						}
					break;

					case 1:
						numconformato +=numentero.charAt(0) + ".";

						for (i=1; i< numentero.length ;i++ )
						{
							contcar++;
							numconformato +=numentero.charAt(i);
							if ((contcar/3==1) && (numentero.charAt(i+1)!=""))
							{
								numconformato +=".";
								contcar=0;
							}
						}
					break;

					default:
						numconformato +=numentero.charAt(0);
						numconformato +=numentero.charAt(1) + ".";
						for (i=2; i<numentero.length ;i++ )
						{
							contcar++;
							numconformato +=numentero.charAt(i);
							if ((contcar/3==1) && (numentero.charAt(i+1)!=""))
							{
								numconformato +=".";
								contcar=0;
							}
						}
				}
				if (decimales >0)
				{
					numconformato +=","+numdecimal;
				}
		}
		else
		{
			if (numdecimal !="")
			{
				numconformato = numentero + "," + numdecimal;
			}
			else
			{
				numconformato = numentero;
			}
		}
		if(boolnegativo==true)
		{
			numconformato="-"+numconformato;
		}
		return (numconformato);
	}
	else
	{
		return(numentero);
	}
}

function validamail (strtexto,strtextopermitido)
{
	var swok=0;
	var cont=0;
	var cont2=0;

	for (var i=0 ; i < strtexto.length ; i++ )
	{
		swok=0;
		if (strtexto.length > 1)
		{
			if ( strtexto.charCodeAt(i) == 64)
			{
				cont++;
			}
		}

		for (var j=0 ; j < strtextopermitido.length; j++ )
		{
			charc=strtextopermitido.charCodeAt(j);
			if (charc==1121)
			{
				charc=209;
			}

			if ( strtexto.charCodeAt(i) == charc )
			{
				swok++;
				break;
			}

		}

		if (swok == 0 )
		{
			return (false);
		}
	}

	if (strtexto.length > 1)
	{
		if ((cont != 1))
		{
		return (false);
		}
	}

	return (true);
}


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

function format_numero(dato)
{
	 var number = '' + dato;

     var result = '';

     while( number.length > 3 )

     {

      result = '.' + number.substr(number.length - 3) + result;

      number = number.substring(0, number.length - 3);

     }

     result = number + result;

     return replacestring(result,"-.","-");


}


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


function custom_alert(output_msg, title_msg)
{
    if (!title_msg)
        title_msg = 'Alert';

    if (!output_msg)
        output_msg = 'No Message to Display.';

    $("<div></div>").html(output_msg).dialog({
        title: title_msg,
        resizable: false,
        modal: true,
        buttons: {
            "Ok": function()
            {
                $( this ).dialog( "close" );
            }
        }
    });
}


function Fecha_amd( fecha )
{


		fecha = Mid(fecha, 7, 4) + Mid(fecha, 4, 2) + Mid(fecha, 1, 2);

		return fecha;

}

function  validar_fechas(fecha1,fecha2)
{
	if	( fecha1.length > 0 || fecha2.length > 0 )
	{

	if ( parseFloat(fecha1) < parseFloat(fecha2) || parseFloat(fecha1) == parseFloat(fecha2) )
	{
		return true;
	}
	else
	{

		return false;

	}
	}else
	{
		return true;
	}


}

function numero(amount, decimals) {





    amount = amount + ''; // por si pasan un numero en vez de un string
    amount=Trim(amount);

	var signo = Left(amount,1);

	if ( amount == '0')
	{

		document.write(amount);

	}else
	{



	if ( signo != '-')
		signo= '';







	amount = parseFloat(amount.replace(/[^0-9\.]/g, '')); // elimino cualquier cosa que no sea numero o punto

    decimals = decimals || 0; // por si la variable no fue fue pasada

    // si no es un numero o es igual a cero retorno el mismo cero
    if (isNaN(amount) || amount === 0)
        return parseFloat(0).toFixed(decimals);

    // si es mayor o menor que cero retorno el valor formateado como numero
    amount = '' + amount.toFixed(decimals);

    var amount_parts = amount.split('.'),
        regexp = /(\d+)(\d{3})/;

    while (regexp.test(amount_parts[0]))
        amount_parts[0] = amount_parts[0].replace(regexp, '$1' + ',' + '$2');

	var resultado=amount_parts.join('.');

	resultado=replacestring(resultado,',','*');
	resultado=replacestring(resultado,'.',',');
	resultado=replacestring(resultado,'*','.');



	document.write(signo + resultado);
    //return amount_parts.join('.');
	}
}


function numero2(amount, decimals) {





    amount = amount + ''; // por si pasan un numero en vez de un string
    amount=Trim(amount);

	var signo = Left(amount,1);



	if ( signo != '-')
		signo= '';







	amount = parseFloat(amount.replace(/[^0-9\.]/g, '')); // elimino cualquier cosa que no sea numero o punto

    decimals = decimals || 0; // por si la variable no fue fue pasada

    // si no es un numero o es igual a cero retorno el mismo cero
    if (isNaN(amount) || amount === 0)
        return parseFloat(0).toFixed(decimals);

    // si es mayor o menor que cero retorno el valor formateado como numero
    amount = '' + amount.toFixed(decimals);

    var amount_parts = amount.split('.'),
        regexp = /(\d+)(\d{3})/;

    while (regexp.test(amount_parts[0]))
        amount_parts[0] = amount_parts[0].replace(regexp, '$1' + ',' + '$2');

	var resultado=amount_parts.join('.');

	resultado=replacestring(resultado,',','*');
	resultado=replacestring(resultado,'.',',');
	resultado=replacestring(resultado,'*','.');
	var respuesta = signo + resultado;
	return respuesta;
    //return amount_parts.join('.');
}


function porcentaje( dato)
{

var redondea = parseFloat(dato)*100;



var formato = numero2(redondea,2);

if ( formato == '0.00')
		formato ='0';

document.write(formato);



}

function porcentaje2( dato)
{

var redondea = parseFloat(dato)*100;



var formato = numero2(redondea,2);

if ( formato == '0.00')
		formato ='0';



return formato;



}


function des_porcentaje2( dato)
{
dato=replacestring(dato,".","");
dato=replacestring(dato,",",".");

var redondea = parseFloat(dato)/100;



var formato = numero2(redondea,4);
formato=replacestring(formato,".","");
formato=replacestring(formato,",",".");

return formato;



}

function formatea_numero( campo,decimal)
	{

		var valor = $( "#" + campo ).val();
		valor =numero2(valor,decimal);

		if ( valor=='0.00')
			valor = '0';

		$( "#" + campo ).val(valor);

	}




function formatea_porcentaje( campo)
	{

		var valor = $( "#" + campo ).val();
		valor =porcentaje2(valor);

		$( "#" + campo ).val(valor);

	}


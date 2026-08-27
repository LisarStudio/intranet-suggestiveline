
function Llenar_Combo(idcombo,arreglo) {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;
	combo.options[i]= new Option("--","","","selected");
	for (i=0;i < largo;i++) {
		value=arreglo[i][0];
		name=arreglo[i][1];
		combo.options[i + 1]= new Option(name,value);
	} 
}

function Llenar_Combo_Estandar(idcombo,arreglo,cName,cValue) {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;
	combo.options[i]= new Option("--","0","","selected");
	for (i=0;i < largo;i++) {
		value=arreglo[i][cValue];
		name=arreglo[i][cName];
		combo.options[i + 1]= new Option(name,value);
	} 
}

//Llena el combo con los elementos del arreglo desde el elemento 0
function Llenar_Combo2(idcombo,arreglo) {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;
	for (i=0;i < largo;i++) {
		value=arreglo[i][0];
		name=arreglo[i][1];
		combo.options[i]= new Option(name,value);
	} 
}

function Llenar_Sucursal(idcombo,arreglo) {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;
	combo.options[i]= new Option("--","","","selected");
	for (i=0;i < largo;i++) {
		value=arreglo[i][0];
		name="Region:" + arreglo[i][1]+ ' Comuna:' + arreglo[i][2] + ' - ' + arreglo[i][3];
		combo.options[i + 1]= new Option(name,value);
	} 
}

function Llenar_UnidadAct(idcombo,arreglo)  {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;

	if (arreglo[0][2]==1) {
		combo.options[i]= new Option("--","","","selected");
	}

	for (i=0;i < largo;i++) {
		value=arreglo[i][0];
		name=arreglo[i][1];
		combo.options[combo.length]= new Option(name,value);
	}
}

function Llenar_PerfilAct(idcombo,arreglo) {
	var combo=document.getElementById(idcombo);
	combo.length=0;
	var largo=arreglo.length;
	var value,name;
	var i=0;

	if (arreglo[0][2]==1) {
		combo.options[i]= new Option("--","","","selected");
	}

	for (i=0;i < largo;i++) {
		value=arreglo[i][0];
		name=arreglo[i][1];
		combo.options[combo.length]= new Option(name,value);
	} 
}

function Ajax_retorna_array(urlpagina,rutaxml) {
	var Datos = new Array();
	if(window.ActiveXObject) { // Si es internet explorer
		var xmlPage = new ActiveXObject("Microsoft.XMLDOM");
		xmlPage.async = false;
		xmlPage.load(urlpagina);
		//alert(rutaxml);
		//prompt("c",xmlPage.xml);
		var data=xmlPage.getElementsByTagName(rutaxml);
		largo = data.length;
		//alert(largo);
		for ( i=0; i < largo; i++) {
			atributos =data[i].attributes;
			largp = atributos.length;
			Datos[i]=new Array();
			for(j=0;j<largp;j++) {
				if (atributos[j].nodeValue ) {	
					Datos[i][j]=atributos[j].nodeValue;
				}
			}
		}
	} else if (document.implementation && document.implementation.createDocument) {		
		var urlfirefox = urlpagina.substring
		http_request = new XMLHttpRequest();
		if (http_request.overrideMimeType){
			http_request.overrideMimeType('text/xml');
		}
		if (!http_request) {
			alert('No se puede crear la instancia para mozilla');
		}
		http_request.onload =  function loadXML() {
			var xmldoc = http_request.responseXML;
			doc = new DOMParser().parseFromString(http_request.responseText,"text/xml");
			var data=xmldoc.getElementsByTagName(rutaxml);
			largo = data.length;
			for ( i=0; i < largo; i++) {
				atributos =data[i].attributes;
				largp = atributos.length;
				Datos[i]=new Array();
				for (j=0;j<largp;j++) {
					if (atributos[j].nodeValue ) {	
						Datos[i][j]=atributos[j].nodeValue;
					}

				}		
			}
		};
		http_request.open('GET', urlpagina, false);
		http_request.send(null);
	}
	return Datos;
}

// Funcion para transformar XML con XSL
function transformXML(source,stylesheet,id) {
	if (document.implementation && document.implementation.createDocument) {
		try {
			var xslStylesheet;
			var xsltProcessor = new XSLTProcessor();
			var myDOM;
			var xmlDoc;

			//load the xslt file
			var myXMLHTTPRequest = new XMLHttpRequest();
			if (myXMLHTTPRequest.overrideMimeType) {
				myXMLHTTPRequest.overrideMimeType('text/xml');
			}

			myXMLHTTPRequest.open("GET", stylesheet, false);
			myXMLHTTPRequest.send(null);

			xslStylesheet = myXMLHTTPRequest.responseXML;
			xsltProcessor.importStylesheet(xslStylesheet);

			//load the xml file
			myXMLHTTPRequest = new XMLHttpRequest();

			if (myXMLHTTPRequest.overrideMimeType) {
				myXMLHTTPRequest.overrideMimeType('text/xml');
			}

			myXMLHTTPRequest.open("GET", source, false);
			myXMLHTTPRequest.send(null);
			xmlDoc = myXMLHTTPRequest.responseXML;
			var fragment = xsltProcessor.transformToFragment(xmlDoc, document);
			document.getElementById(id).innerHTML = "";
			myDOM = fragment;
			document.getElementById(id).appendChild(fragment);
		} catch(e) {
			alert(e.description);
		}
	} else if(window.ActiveXObject) {
		//IE
		try {
			//Load XML
			var xml= new ActiveXObject("Microsoft.XMLDOM");
			xml.async = false
			xml.load(source)
			//Load XSL
			var xsl= new ActiveXObject("Microsoft.XMLDOM");
			xsl.async = false
			xsl.load(stylesheet)
			//Transform
			document.getElementById(id).innerHTML=xml.transformNode(xsl);
		} catch(e) {
			alert(e.description);
		}
	} else { // Browser unknown
		alert("Browser unknown");
	}
}

function Ajax_retorna_array2(urlpagina,rutaxml) {
	var Datos = new Array();
	if(window.ActiveXObject) { // Si es internet explorer
		var xmlPage = new ActiveXObject("Microsoft.XMLDOM");
		xmlPage.async = false;
		xmlPage.load(urlpagina);
		//alert(rutaxml);
		//prompt("c",xmlPage.xml);
		var data=xmlPage.getElementsByTagName(rutaxml);
		largo = data.length;
		//alert(largo);
		for ( i=0; i < largo; i++) {
			hijos=data[i].childNodes;
			largp = hijos.length;
			Datos[i]=new Array();
			for (j=0;j<largp;j++) {
				if (hijos[j].text ) {	
					Datos[i][j]=hijos[j].text;
				}
			}
		}
	} else if (document.implementation && document.implementation.createDocument) {		
		var urlfirefox = urlpagina.substring
		http_request = new XMLHttpRequest();
		if (http_request.overrideMimeType) {
			http_request.overrideMimeType('text/xml');
		}
		if (!http_request) {
			alert('No se puede crear la instancia para mozilla');
		}
		http_request.onload =  function loadXML() {
			var xmldoc = http_request.responseXML;
			doc = new DOMParser().parseFromString(http_request.responseText,"text/xml");
			var data=xmldoc.getElementsByTagName(rutaxml);
			largo = data.length;
			for ( i=0; i < largo; i++) {
				hijos =data[i].childNodes;
				largp = hijos.length;
				Datos[i]=new Array();

				for(j=0;j<largp;j++) {
					if (hijos[j].firstChild.data ) {	
						Datos[i][j]=hijos[j].firstChild.data;
					}
				}
			}
		}
		http_request.open('GET', urlpagina, false);
		http_request.send(null);
	}
	return Datos;
}

/* Este Ajax retorna el texto que imprime el html */
function Ajax_Texto(url,parametros,metodo) {
	var respuesta = null;
	http_request = false;

	if (window.XMLHttpRequest) { // Mozilla, Safari,...
		http_request = new XMLHttpRequest();
		if (http_request.overrideMimeType) {
			http_request.overrideMimeType('text/xml');
			// Ver nota sobre esta linea al final
		}
	} else if (window.ActiveXObject) { // IE
		try {
			http_request = new ActiveXObject("Msxml2.XMLHTTP");
		} catch (e) {
			try {
				http_request = new ActiveXObject("Microsoft.XMLHTTP");
			} catch (e) {}
		}
	}

	if (!http_request) {
		alert('Falla :( No es posible crear una instancia XMLHTTP');
		return false;
	}

	if (!window.ActiveXObject){
		http_request.onload = function On_Load() { respuesta = http_request.responseText; };
	} else {
		http_request.onreadystatechange = function On_Change() {
			if (http_request.readyState == 4) {
				if (http_request.status == 200) {
					respuesta = http_request.responseText;
				} else {
					//alert("Error : XML mal formado");
					createWindow("Error", "Error : XML mal formado" ,255, '#D6E1F5', 1, 1, 200,200,"alerticon.gif","alert","");
				}
			}
		};
	}

	http_request.open(metodo, url, false); 
	http_request.setRequestHeader('Content-Type','application/x-www-form-urlencoded');
	http_request.send(parametros);

	respuesta=unescape(respuesta);
	respuesta=respuesta.replace(/\+/gi," ");
	return respuesta;
}

function urlencode(str) {
	 str = escape(str);
	 str = str.replace('+', '%2B');
	 str = str.replace('%20', '+');
	 str = str.replace('*', '%2A');
	 str = str.replace('/', '%2F');
	 str = str.replace('@', '%40');
	 return str;
}

function urldecode(str) {
	str = str.replace('+', ' ');
	str = unescape(str);
	return str;
}

/* Este Ajax que graba datos */
function Ajax_Grabar(url,parametros,metodo) {
	var respuesta = null;
	http_request = false;

	if (window.XMLHttpRequest) { // Mozilla, Safari,...
		http_request = new XMLHttpRequest();
		if (http_request.overrideMimeType) {
			http_request.overrideMimeType('text/xml');
			// Ver nota sobre esta linea al final
		}
	} else if (window.ActiveXObject) { // IE
		try {
			http_request = new ActiveXObject("Msxml2.XMLHTTP");
		} catch (e) {
			try {
				http_request = new ActiveXObject("Microsoft.XMLHTTP");
			} catch (e) {}
		}
	}

	if (!http_request) {
		alert('Falla :( No es posible crear una instancia XMLHTTP');
		return false;
	}

	if (!window.ActiveXObject){
		http_request.onload = function On_Load() { respuesta = http_request.responseText; };
	} else {
		http_request.onreadystatechange = function On_Change() {
			if (http_request.readyState == 4) {
				if (http_request.status == 200) {
					respuesta = http_request.responseText;
				} else {
					//alert("Error : XML mal formado");
					createWindow("Error", "Error : XML mal formado" ,255, '#D6E1F5', 1, 1, 200,200,"alerticon.gif","alert","");
				}
			}

		};
	}

	http_request.open(metodo, url, false);
	http_request.setRequestHeader('Content-Type','application/x-www-form-urlencoded');
	http_request.send(parametros);

	respuesta=unescape(respuesta);
	respuesta=respuesta.replace(/\+/gi," ");
	return respuesta;
}
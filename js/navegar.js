//muestra el contenido de la tabla
var navini=0,navfin=0;

function navegar(desde)
{
	
	var strhtml="";
	//calcular filas a mostrar
	var f=maxfilas+desde;
	
	

	if (dtabla.length<f)
	{
		f=dtabla.length;
	}

	navini=desde;
	navfin=f-1;

	for (i=desde;i<f ; i++ )
	{
		strhtml+=dtabla[i].html();
	}

	return strhtml;

}

function ini()
{
	var strhtml=encabezado();
	strhtml+=navegar(0);
	strhtml+=cerrartabla();
	
	document.getElementById("tabla").innerHTML=strhtml;
}

function sig()
{
	var f=navfin+1;
	
	if (f<dtabla.length)
	{	
		var strhtml=encabezado();
		strhtml+=navegar(f);
		strhtml+=cerrartabla();
	
		document.getElementById("tabla").innerHTML=strhtml;
	}
}

function ant()
{
	var f=navini-maxfilas;
	if (f<0)
	{
		f=0;
	}
	var strhtml=encabezado();
	strhtml+=navegar(f);
	strhtml+=cerrartabla();
	
	document.getElementById("tabla").innerHTML=strhtml;

}

function fin()
{
	var f=dtabla.length-maxfilas;
	if (f>0)
	{
		var strhtml=encabezado();
		strhtml+=navegar(f);
		strhtml+=cerrartabla();
		document.getElementById("tabla").innerHTML=strhtml;
	}
}


var maxfilas=3;
	
function navegar(dtabla,desde)
{

	var strhtml="";
	//calcular filas a mostrar
	var f=maxfilas+desde;

	if (dtabla.length<f)
	{
		f=dtabla.length;
	}

	if (dtabla.length>0)
	{
		dtabla[0].navini=desde;
		dtabla[0].navfin=f-1;
	}

	for (var i=desde;i<f ; i++ )
	{
		strhtml+=dtabla[i].html();
	}

	return strhtml;
}

function ini(dtabla, nombre)
{
	var strhtml=dtabla[0].encabezado();
	strhtml+=navegar(dtabla,0);
	strhtml+=dtabla[0].cerrartabla();

	document.getElementById(nombre).innerHTML=strhtml;
}

function sig(dtabla, nombre)
{
	var f=dtabla[0].navfin+1;

	if (f<dtabla.length)
	{	
		var strhtml=dtabla[0].encabezado();
		strhtml+=navegar(dtabla,f);
		strhtml+=dtabla[0].cerrartabla();

		document.getElementById(nombre).innerHTML=strhtml;
	}
}

function ant(dtabla, nombre)
{
	var f=dtabla[0].navini-maxfilas;
	if (f<0)
	{
		f=0;
	}
	var strhtml=dtabla[0].encabezado();
	strhtml+=navegar(dtabla,f);
	strhtml+=dtabla[0].cerrartabla();

	document.getElementById(nombre).innerHTML=strhtml;

}

function fin(dtabla, nombre)
{
	var f=dtabla.length-maxfilas;
	if (f>0)
	{
		var strhtml=dtabla[0].encabezado();
		strhtml+=navegar(dtabla,f);
		strhtml+=dtabla[0].cerrartabla();
		document.getElementById(nombre).innerHTML=strhtml;
	}
}


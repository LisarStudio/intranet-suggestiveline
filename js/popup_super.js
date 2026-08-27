
function mensaje_exito()
{
	
	
	document.getElementById('btningresar0').style.display='none';
	
	Swal.fire({
  title: '',
  html:
    'Carga programada, por favor espere 5 minutos para revisarla una vez que se haya cargado ' +
    '' +
    '',
  showDenyButton: false,
  showCancelButton: false,
  confirmButtonText: 'OK',
  denyButtonText: `Don't save`,
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    Swal.fire('Programada', '', 'exito');
	window.close();
  } else if (result.isDenied) {
    Swal.fire('Changes are not saved', '', 'info')
	window.close();
  }
});
			
	
	
}

function mensaje_pop ( mensaje)
{
	
	
	
	Swal.fire({
  title: '',
  html:
    mensaje +
    '' +
    '',
  showDenyButton: false,
  showCancelButton: false,
  confirmButtonText: 'OK',
  denyButtonText: `Don't save`,
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    
  } else if (result.isDenied) {
    
  }
});
	
	
	
}


function mensaje_pop_imagen( mensaje,url,ancho,alto)
{
	
	
	
	Swal.fire({
  title: '',
  html:
    mensaje +
    '' +
    '',
	imageUrl: url,
	imageWidth: ancho,
  imageHeight: alto,
  showDenyButton: false,
  showCancelButton: false,
  confirmButtonText: 'OK',
  denyButtonText: `Don't save`,
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    
  } else if (result.isDenied) {
    
  }
});
	
	
	
}



  







function message_box_caja( strmensaje)
{

var mensaje =strmensaje;

Swal.fire({
  title: '',
  html: mensaje ,
  showDenyButton: true,
  showCancelButton: true,
  cancelButtonText: 'Cerrar Mensaje',
  confirmButtonText: 'Manual',
  denyButtonText: 'Automática',
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    funcion1();
  } else if (result.isDenied) {
    funcion2();
  }
});


}




function confirm_borrar( strmensaje)
{
	
	
	//document.getElementById('btningresar0').style.display='none';
	
	Swal.fire({
  title: '',
  html:
    strmensaje +
    '' +
    '',
  showDenyButton: true,
  showCancelButton: true,
  confirmButtonText: 'SI',
  denyButtonText: 'NO',
  cancelButtonText: 'Cerrar Mensaje',
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    
	
	funcion_borrar();
	
	
	
	
	
	
  } else if (result.isDenied) {
    
  }
});
			
	
	
}



function mensaje_borrado()
{
	
	
	//document.getElementById('btningresar0').style.display='none';
	
	Swal.fire({
  title: '',
  html:
    'los registros han sido eliminados' +
    '' +
    '',
  showDenyButton: false,
  showCancelButton: false,
  confirmButtonText: 'OK',
  denyButtonText: '',
}).then((result) => {
  /* Read more about isConfirmed, isDenied below */
  if (result.isConfirmed) {
    funcion_buscar();
  } else if (result.isDenied) {
    funcion_buscar2();
  }
});
			
	
	
}

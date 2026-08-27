// Valida y ejecuta la búsqueda de conceptos.
function buscar()
{
    
    document.frmbuscar.action = 'buscar.aspx';
    document.frmbuscar.submit();
}

// Abre el formulario para crear un nuevo concepto.
function agregar()
{
    document.frmbuscar.action = 'agregar.aspx';
    document.frmbuscar.submit();
}

// Envía el identificador seleccionado a la pantalla de modificación.
function modificar(id)
{
    document.frmbuscar.txtid.value = id;
    document.frmbuscar.action = 'modificar.aspx';
    document.frmbuscar.submit();
}

function grabar()
{
    var formulario = document.frmagregar;
    if (formulario.txtnombre.value.trim() == '') { custom_alert('Ingrese nombre', 'Advertencia'); return; }
    formulario.submit();
}

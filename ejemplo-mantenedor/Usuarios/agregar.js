function grabar()
{
    var formulario = document.frmagregar;
    if (formulario.txtusuario.value.trim() == '') { custom_alert('Ingrese usuario', 'Advertencia'); return; }
    if (formulario.txtnombre.value.trim() == '') { custom_alert('Ingrese nombre', 'Advertencia'); return; }
    if (formulario.txtpasswordhash.value.trim() == '') { custom_alert('Ingrese password', 'Advertencia'); return; }
    formulario.submit();
}

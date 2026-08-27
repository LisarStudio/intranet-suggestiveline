function grabar()
{
    var formulario = document.frmmodificar;
    if (formulario.txtnombre.value.trim() == '') { custom_alert('Ingrese nombre', 'Advertencia'); return; }
    formulario.submit();
}

function grabar()
{
    var formulario = document.frmmodificar;
    if (formulario.txtusuario.value.trim() == '') { custom_alert('Ingrese usuario', 'Advertencia'); return; }
    if (formulario.txtnombre.value.trim() == '') { custom_alert('Ingrese nombre', 'Advertencia'); return; }
    formulario.submit();
}

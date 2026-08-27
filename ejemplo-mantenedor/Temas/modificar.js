function grabar()
{
    var formulario = document.frmmodificar;
    if (formulario.txtidarea.value == '') { custom_alert('Seleccione un área', 'Advertencia'); return; }
    if (formulario.txtnombre.value.trim() == '') { custom_alert('Ingrese nombre', 'Advertencia'); return; }
    formulario.submit();
}

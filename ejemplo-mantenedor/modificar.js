// Controla los combos de fondos según el valor de usa_fondo.
function cambiarFondos()
{
    var usa = document.frmmodificar.txtusa_fondo.value;
    var ids = [
        'general',
        'sep',
        'pie',
        'proretencion',
        'internado',
        'refuerzo',
        'sinfondo'
    ];

    for (var i = 0; i < ids.length; i++)
    {
        var elemento = document.getElementById(
            'txtid_libro_colegio_' + ids[i]);

        if (elemento)
        {
            elemento.disabled =
                (usa == 'N' && ids[i] != 'sinfondo') ||
                (usa == 'S' && ids[i] == 'sinfondo');
        }
    }
}

// Muestra solamente los campos de liquidación del tipo seleccionado.
function filtrarLiquidacion()
{
    var tipo = document.frmmodificar.txttipo_movimiento.value;
    var combo = document.frmmodificar.txtcampo_liquidacion;

    for (var i = 0; i < combo.options.length; i++)
    {
        var opcion = combo.options[i];
        var tipoOpcion = opcion.getAttribute('data-tipo');

        opcion.style.display =
            (opcion.value == '' || tipoOpcion == tipo) ? '' : 'none';
    }
}

// Valida y envía el formulario de modificación.
function grabar()
{
    var formulario = document.frmmodificar;

    if (formulario.txtnombre.value == '')
    {
        custom_alert('Ingrese nombre', 'Advertencia');
        return;
    }

    if (formulario.txttipo_movimiento.value == '')
    {
        custom_alert('Seleccione tipo de movimiento', 'Advertencia');
        return;
    }

    if (formulario.txtcampo_liquidacion.value == '')
    {
        custom_alert('Seleccione campo de liquidación', 'Advertencia');
        return;
    }

    if (formulario.txtorden.value == '')
    {
        custom_alert('Ingrese orden', 'Advertencia');
        return;
    }

    formulario.submit();
}

// Inicializa los combos cuando la pantalla ya está cargada.
window.onload = function()
{
    if (document.frmmodificar)
    {
        filtrarLiquidacion();
        cambiarFondos();
    }
};

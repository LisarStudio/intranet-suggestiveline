function buscar() { document.frmbuscar.action = 'buscar.aspx'; document.frmbuscar.submit(); }
function agregar() { document.frmbuscar.action = 'agregar.aspx'; document.frmbuscar.submit(); }
function modificar(id) { document.frmbuscar.txtid.value = id; document.frmbuscar.action = 'modificar.aspx'; document.frmbuscar.submit(); }

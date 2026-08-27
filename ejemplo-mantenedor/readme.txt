CONTEXTO DEL MANTENEDOR: concepto_colegio
============================================================

OBJETIVO
--------
Mantenedor de conceptos generales de colegios. Permite buscar, agregar y modificar conceptos de la tabla concepto_colegio_general.

ARCHIVOS
--------
agregar.aspx       Carga combos y transforma el XML con agregar.xsl.
agregar.xsl        Pantalla de ingreso de conceptos.
agregar_gra.aspx   Valida y graba un concepto nuevo.
buscar.aspx        Recibe filtros y consulta conceptos.
buscar.xsl         Pantalla de búsqueda y enlace al modificar.
modificar.aspx     Carga el concepto seleccionado.
modificar.xsl      Pantalla de modificación.
modificar_gra.aspx Valida y actualiza el concepto.
agregar.js         Validaciones y comportamiento de la pantalla agregar.
modificar.js       Validaciones y comportamiento de modificar.
validar.js         Validaciones comunes de fondos y campos obligatorios.
concepto_colegio.aspx Biblioteca local de búsquedas, inserción y modificación.
concepto_colegio.css Estilos de pantalla y diálogos.
mensaje.xsl        Presentación de mensajes.

TABLA QUE SE GRABA
------------------
concepto_colegio_general.
La clave es id_concepto. El id se obtiene con MAX(id_concepto)+1.

CAMPOS ESPECIALES
-----------------
proporcional: combo SI/NO en pantalla; se graba S/N; por defecto S.
col_trabajador: texto VARCHAR(30); por defecto vacío; si queda vacío se graba NULL.

REGLAS
------
- tipo_movimiento: H=Haber, D=Descuento, A=Aporte empleador.
- usa_fondo: S/N.
- Si usa_fondo=N, los libros de fondos se graban NULL y se utiliza sin fondo.
- Si usa_fondo=S, sin fondo debe quedar NULL.
- Los combos de libros usan libro_colegio_config.
- campo_liquidacion usa col_liquidacion.
- SI/NO se muestran en mayúsculas, pero se graban S/N.
- Las comparaciones de nombre deben ignorar mayúsculas/minúsculas.
- No crear eliminación para este mantenedor.

ESTILO TÉCNICO
--------------
- Mantener el estilo ASPX existente.
- Usar los includes y funciones existentes de lib_xml.aspx.
- Armar XML como string y usar writexml().
- Usar query() y update(); no crear una nueva capa de acceso.
- Mantener los XSL tabulados, comentados y legibles.
- Los ASPX con includes requieren los imports de System.Xml, Xsl, XPath, Data, OleDb y rjc.

VALIDACIONES IMPORTANTES
------------------------
- Nombre obligatorio y único.
- Tipo de movimiento obligatorio.
- Campo de liquidación y orden válidos.
- Validar coherencia entre usa_fondo y los libros seleccionados.
- Proporcional solo acepta S o N.
- col_trabajador vacío debe convertirse a NULL.

ESTADO ACTUAL
-------------
Agregar y modificar incluyen proporcional y col_trabajador. Los XSL fueron validados con XslCompiledTransform.
No modificar tablas ni lógica existente sin confirmar primero el alcance.

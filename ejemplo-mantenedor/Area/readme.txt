CONTEXTO DEL MANTENEDOR: Area
============================================================

OBJETIVO
--------
Mantenedor de áreas. Permite buscar, agregar y modificar registros de la tabla dbo.Areas.

ARCHIVOS
--------
agregar.aspx       Carga la pantalla de ingreso mediante agregar.xsl.
agregar.xsl        Pantalla de ingreso de áreas.
agregar_gra.aspx   Valida y graba un área nueva.
buscar.aspx        Recibe filtros y consulta áreas.
buscar.xsl         Pantalla de búsqueda y enlace a modificar.
modificar.aspx     Carga el área seleccionada.
modificar.xsl      Pantalla de modificación.
modificar_gra.aspx Valida y actualiza el área.
agregar.js         Validaciones y comportamiento de agregar.
buscar.js          Navegación entre búsqueda, agregar y modificar.
modificar.js       Validaciones y comportamiento de modificar.
area.aspx          Biblioteca local de búsquedas, inserción y modificación.
area.css           Estilos de pantalla y diálogos.
mensaje.xsl        Presentación de mensajes.

TABLA QUE SE GRABA
------------------
dbo.Areas. La clave es IdArea IDENTITY(1,1), por lo que no se inserta manualmente.

CAMPOS
------
Nombre: NVARCHAR(50), obligatorio y único sin distinguir mayúsculas/minúsculas.
EsGeneral: BIT obligatorio; en pantalla se muestra como SI/NO y se graba como 1/0.

REGLAS
------
- No crear eliminación para este mantenedor.
- Mantener el estilo ASPX existente.
- Usar los includes y funciones existentes de lib_xml.aspx.
- Armar XML como string y usar writexml().
- Usar query() y update(); no crear una nueva capa de acceso.
- Mantener los XSL tabulados, comentados y legibles.
- Los ASPX con includes requieren los imports de System.Xml, Xsl, XPath, Data, OleDb y rjc.

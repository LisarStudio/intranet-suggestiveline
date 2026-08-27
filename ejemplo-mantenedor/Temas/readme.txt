CONTEXTO DEL MANTENEDOR: Temas
============================================================

OBJETIVO
--------
Mantenedor de temas. Permite buscar, agregar y modificar registros de la tabla dbo.Temas.

ARCHIVOS
--------
agregar.aspx       Carga la pantalla de ingreso mediante agregar.xsl.
agregar.xsl        Pantalla de ingreso de temas.
agregar_gra.aspx   Valida y graba un tema nuevo.
buscar.aspx        Recibe filtros y consulta temas.
buscar.xsl         Pantalla de búsqueda y enlace a modificación.
modificar.aspx     Carga el tema seleccionado.
modificar.xsl      Pantalla de modificación.
modificar_gra.aspx Valida y actualiza el tema.
agregar.js         Validaciones y comportamiento de agregar.
buscar.js          Navegación entre búsqueda, agregar y modificar.
modificar.js       Validaciones y comportamiento de modificar.
temas.aspx         Biblioteca local de búsquedas, inserción y modificación.
temas.css          Estilos de pantalla y diálogos.
mensaje.xsl        Presentación de mensajes.

TABLA QUE SE GRABA
------------------
dbo.Temas. La clave es IdTema IDENTITY(1,1), por lo que no se inserta manualmente.

CAMPOS
------
IdArea: INT obligatorio y relacionado con dbo.Areas(IdArea).
Nombre: NVARCHAR(150), obligatorio y único dentro de cada área.

REGLAS
------
- No crear eliminación para este mantenedor.
- Mantener el estilo ASPX existente.
- Usar los includes y funciones existentes de lib_xml.aspx.
- Armar XML como string y usar writexml().
- Usar query() y update(); no crear una nueva capa de acceso.
- Mantener los XSL tabulados, comentados y legibles.
- Los ASPX con includes requieren los imports de System.Xml, Xsl, XPath, Data, OleDb y rjc.

CONTEXTO DEL MANTENEDOR: Usuarios
============================================================

OBJETIVO
--------
Mantenedor de usuarios. Permite buscar, agregar y modificar registros de dbo.Usuarios.

ARCHIVOS
--------
agregar.aspx       Carga la pantalla de ingreso mediante agregar.xsl.
agregar.xsl        Pantalla de ingreso de usuarios.
agregar_gra.aspx   Valida y graba un usuario nuevo.
buscar.aspx        Recibe filtros y consulta usuarios.
buscar.xsl         Pantalla de búsqueda y enlace a modificar.
modificar.aspx     Carga el usuario seleccionado.
modificar.xsl      Pantalla de modificación.
modificar_gra.aspx Valida y actualiza el usuario.
agregar.js         Validaciones y comportamiento de agregar.
buscar.js          Navegación entre búsqueda, agregar y modificar.
modificar.js       Validaciones y comportamiento de modificar.
usuarios.aspx      Entrada del mantenedor; redirige a la búsqueda.
usuarios_lib.aspx  Biblioteca local de búsquedas, inserción y modificación.
usuarios.css       Estilos de pantalla y diálogos.
mensaje.xsl        Presentación de mensajes.

TABLA QUE SE GRABA
------------------
dbo.Usuarios. La clave es IdUsuario IDENTITY(1,1), por lo que no se inserta manualmente.
FechaCreacion utiliza el DEFAULT SYSDATETIME() y se muestra como solo lectura.

CAMPOS
------
Usuario: NVARCHAR(100), obligatorio y único sin distinguir mayúsculas/minúsculas.
Nombre: NVARCHAR(150), obligatorio.
Password: se almacena en PasswordHash (NVARCHAR(255)); obligatorio al crear.
TipoUsuario: CHAR(1), obligatorio; L=Usuario y P=Administrador.
Activo: BIT obligatorio; en pantalla se muestra como SÍ/NO y se graba como 1/0.

Áreas: relación opcional con dbo.Areas mediante dbo.UsuariosAreas; se pueden seleccionar una o varias áreas desde agregar y modificar.

REGLAS
------
- No crear eliminación para este mantenedor.
- El Administrador tiene acceso a todos los mantenedores.
- El Usuario queda restringido a las áreas asignadas por el Administrador.
- En modificación el Password nunca se muestra; se presenta enmascarado y se conserva el valor actual.
- Mantener el estilo ASPX existente.
- Usar los includes y funciones existentes de lib_xml.aspx.
- Armar XML como string y usar writexml().
- Usar query() y update(); no crear una nueva capa de acceso.
- Mantener los XSL tabulados, comentados y legibles.
- Los ASPX con includes requieren los imports de System.Xml, Xsl, XPath, Data, OleDb y rjc.
- Al modificar un usuario se sincronizan sus relaciones en dbo.UsuariosAreas.

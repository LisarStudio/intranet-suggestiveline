CONTEXTO DEL MANTENEDOR: Publicaciones
============================================================

OBJETIVO
--------
Mantenedor de publicaciones. Permite buscar, agregar y modificar noticias en dbo.Publicaciones mediante un editor enriquecido con formato e imágenes.

ARCHIVOS
--------
publicaciones.aspx      Entrada del mantenedor; redirige a la búsqueda.
buscar.aspx / buscar.xsl / buscar.js
                         Filtros, resultados y navegación.
agregar.aspx / agregar.xsl / agregar.js
                         Formulario de alta y editor enriquecido.
agregar_gra.aspx         Valida, crea el registro y guarda el JSON.
modificar.aspx / modificar.xsl / modificar.js
                         Carga y edición de una publicación existente.
modificar_gra.aspx       Valida, actualiza el registro y reemplaza el JSON.
publicaciones_lib.aspx   Consultas e inserción/modificación siguiendo el patrón existente.
subir_imagen.aspx        Recibe imágenes y devuelve la URL para insertarla en el editor.
archivos_gra.aspx         Carga archivos asociados a una publicación existente.
archivo_accion.aspx       Marca una imagen como portada o elimina un archivo asociado.
publicaciones.css        Estilos del editor y de las imágenes.
mensaje.xsl              Presentación de mensajes.
contenido/               Se crea al guardar; contiene un JSON por publicación.
imagenes/                Se crea al cargar la primera imagen.
archivos/<IdPublicacion>/ Se crea al cargar adjuntos de una publicación.

TABLA QUE SE GRABA
------------------
dbo.Publicaciones.
IdPublicacion es IDENTITY y se obtiene con SCOPE_IDENTITY().
FechaCreacion y FechaModificacion quedan a cargo de SQL Server.

CAMPOS
------
IdTema: opcional; se selecciona desde dbo.Temas.
Titulo: obligatorio, máximo 200 caracteres.
Resumen: obligatorio, máximo 1000 caracteres.
RutaJson: ruta relativa al JSON de contenido enriquecido.
IdUsuarioCreador: obligatorio; se selecciona desde dbo.Usuarios activos.
Publicado: Borrador o Publicado.

CONTENIDO Y RUTAJSON
--------------------
El contenido se guarda en contenido/publicacion_<IdPublicacion>.json con titulo, resumen, html y fecha de actualización.
La columna RutaJson conserva esa ruta relativa. No se guarda HTML largo dentro de la tabla.

IMÁGENES
--------
El editor permite JPG, JPEG, PNG, GIF y WEBP de hasta 5 MB. Cada imagen se guarda con un nombre GUID en Publicaciones/imagenes y el HTML conserva una URL relativa.
El servidor IIS debe tener permiso de escritura sobre las carpetas contenido e imagenes.

ARCHIVOS ADJUNTOS
-----------------
La tabla dbo.PublicacionArchivos se administra desde la pantalla de modificación de una publicación.
Se permiten PDF, imágenes, documentos Office, TXT y ZIP de hasta 20 MB por archivo. El nombre visible conserva el nombre original, pero el archivo físico se guarda con GUID para evitar colisiones y rutas manipuladas.
TipoArchivo se asigna en servidor como PDF, IMAGEN u OTRO. Solo las imágenes pueden ser portada; al marcar una portada se desmarca la anterior dentro de una transacción SQL.
La eliminación valida que el archivo pertenezca a la publicación antes de borrar el registro y el archivo físico.

REGLAS
------
- No se crea eliminación, igual que en Temas.
- Se mantienen los includes, query(), update() y writexml() del proyecto.
- Se valida nuevamente en servidor, aunque también existe validación JavaScript.
- El usuario creador se muestra como selector porque la tabla lo exige y los mantenedores actuales no exponen una función común para obtener la sesión autenticada.
- Si posteriormente existe una cookie/sesión estándar para IdUsuario, el selector puede reemplazarse por un campo oculto sin cambiar la tabla.

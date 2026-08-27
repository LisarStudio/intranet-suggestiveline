<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" />
  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Modificar publicación</title>
        <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />
        <link rel="stylesheet" href="publicaciones.css?v=20260824" />
        <script src="../js/validar.js"></script>
        <script src="modificar.js?v=20260824"></script>
      </head>
      <body class="container">
        <form name="frmmodificar" method="post" action="modificar_gra.aspx" enctype="multipart/form-data">
          <input type="hidden" name="txtid" value="{documento/tabla/fila/IdPublicacion}" />
          <h2 class="text-primary mt-2">Modificar publicación</h2>
          <div class="card mb-2">
            <div class="card-header bg-secondary text-white"><h4>Datos de la publicación</h4></div>
            <div class="card-body">
              <div class="form-row">
                <div class="form-group col-md-8"><label>Título *</label><input name="txttitulo" maxlength="200" class="form-control" value="{documento/tabla/fila/Titulo}" /></div>
                <div class="form-group col-md-4"><label>Estado *</label><select name="txtpublicado" class="form-control"><option value="0"><xsl:if test="documento/tabla/fila/Publicado='0' or documento/tabla/fila/Publicado='False' or documento/tabla/fila/Publicado='false'"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>Borrador</option><option value="1"><xsl:if test="documento/tabla/fila/Publicado='1' or documento/tabla/fila/Publicado='True' or documento/tabla/fila/Publicado='true'"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>Publicado</option></select></div>
              </div>
              <div class="form-row">
                <div class="form-group col-md-6"><label>Tema</label><select name="txtidtema" class="form-control"><option value="">Sin tema</option><xsl:for-each select="documento/temas/fila"><option value="{IdTema}"><xsl:if test="IdTema=/documento/tabla/fila/IdTema"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if><xsl:value-of select="Nombre" /></option></xsl:for-each></select></div>
                <div class="form-group col-md-6"><label>Usuario creador *</label><select name="txtidusuariocreador" class="form-control"><option value="">Seleccione...</option><xsl:for-each select="documento/usuarios/fila"><option value="{IdUsuario}"><xsl:if test="IdUsuario=/documento/tabla/fila/IdUsuarioCreador"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if><xsl:value-of select="Nombre" /></option></xsl:for-each></select></div>
              </div>
              <div class="form-group"><label>Áreas destinatarias</label><div class="areas-selector"><xsl:for-each select="documento/areas/fila"><label class="area-option"><input type="checkbox" name="txtareas" value="{IdArea}"><xsl:if test="IdArea=/documento/areaspublicacion/fila/IdArea"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if></input><span><xsl:value-of select="Nombre" /></span></label></xsl:for-each></div><small class="form-text text-muted">Haz clic en una o varias áreas para seleccionar el público destinatario.</small></div>
              <div class="form-group cover-upload"><label for="txtportada">Imagen de portada</label><xsl:for-each select="documento/archivos/fila[EsPortada='1' and TipoArchivo='IMAGEN']"><img class="current-cover-preview" src="{RutaArchivo}" alt="Portada actual" /></xsl:for-each><input id="txtportada" name="txtportada" type="file" accept="image/jpeg,image/png,image/webp" class="form-control-file"/><small class="form-text text-muted">Sube una imagen nueva para reemplazar la portada actual. Recomendado: 1200 x 675 px (relaciÃ³n 16:9). JPG, PNG o WEBP, mÃ¡ximo 5 MB.</small></div>
              <div class="form-group"><label>Resumen *</label><textarea name="txtresumen" maxlength="1000" rows="4" class="form-control"><xsl:value-of select="documento/tabla/fila/Resumen" /></textarea></div>
              <div class="form-group">
                <label>Contenido *</label>
                <div class="editor-toolbar"><button type="button" class="btn btn-sm btn-outline-secondary" onclick="formato('bold')"><b>Negrita</b></button><button type="button" class="btn btn-sm btn-outline-secondary" onclick="formato('italic')"><i>Cursiva</i></button><button type="button" class="btn btn-sm btn-outline-secondary" onclick="formato('underline')"><u>Subrayado</u></button><button type="button" class="btn btn-sm btn-outline-primary mb-0" onclick="abrirSelectorImagen()">Insertar imagen</button></div>
                <div id="editor" class="editor" contenteditable="true" spellcheck="true" tabindex="0"></div>
                <textarea id="txtcontenido" name="txtcontenido" hidden="hidden"><xsl:value-of select="documento/contenido" /></textarea>
                <div id="image-status" class="image-status mt-1">Puede usar formato, listas, títulos e imágenes.</div>
              </div>
            </div>
          </div>
          <div class="text-right mb-3"><button type="button" class="btn btn-primary mr-2" onclick="grabar()">Grabar</button><button type="button" class="btn btn-secondary" onclick="history.back()">Cancelar</button></div>
        </form>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Formulario de ingreso de conceptos de colegios. -->
    <xsl:template match="/">
        <html>
            <head>
                <meta name="viewport" content="width=device-width, initial-scale=1" />
                <title>Agregar concepto</title>
                <script src="../js/jquery.js"></script>
                <script src="../js/jquery-ui.min.js"></script>
                <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />
                <link rel="stylesheet" type="text/css" href="concepto_colegio.css" />
                <script src="../js/validar.js"></script>
                <script src="../bootstrap4/bootstrap.min.js"></script>
                <script src="agregar.js"></script>
            </head>
            <body class="container">
                <form name="frmagregar" method="post" action="agregar_gra.aspx">
                    <h2 class="text-primary mb-2 mt-2">Agregar concepto</h2>
                    <div class="card mb-2">
                        <div class="card-header bg-secondary text-white">
                            <h4>Identificación</h4>
                        </div>
                        <div class="card-body">
                            <div class="form-group row">
                                <label class="col-sm-2 col-form-label">Nombre:</label>
                                <div class="col-sm-4">
                                    <input id="txtnombre" name="txtnombre" maxlength="100" class="form-control" />
                                </div>
                                <label class="col-sm-2 col-form-label">Tipo movimiento:</label>
                                <div class="col-sm-3">
                                    <select id="txttipo_movimiento" name="txttipo_movimiento" class="form-control" onchange="filtrarLiquidacion();">
                                        <option value="">Seleccione</option>
                                        <option value="H">Haberes</option>
                                        <option value="D">Descuentos</option>
                                        <option value="A">Aportes empleador</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="col-sm-2 col-form-label">Usa fondo:</label>
                                <div class="col-sm-2">
                                    <select id="txtusa_fondo" name="txtusa_fondo" class="form-control" onchange="cambiarFondos();">
                                        <option value="N">NO</option>
                                        <option value="S">SI</option>
                                    </select>
                                </div>
                                <label class="col-sm-2 col-form-label">Campo liquidación:</label>
                                <div class="col-sm-5">
                                    <select id="txtcampo_liquidacion" name="txtcampo_liquidacion" class="form-control">
                                        <option value="">Seleccione</option>
                                        <xsl:for-each select="documento/liquidacion/fila">
                                            <option>
                                                <xsl:attribute name="value">
                                                    <xsl:value-of select="campo" />
                                                </xsl:attribute>
                                                <xsl:attribute name="data-tipo">
                                                    <xsl:value-of select="tipo_movimiento" />
                                                </xsl:attribute>
                                                <xsl:value-of select="campo" />
                                            </option>
                                        </xsl:for-each>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Combos de libros filtrados por fondo. -->
                    <div class="card mb-2">
                        <div class="card-header bg-secondary text-white">
                            <h4>Libros de colegio</h4>
                        </div>
                        <div class="card-body">
                            <div class="form-group row">
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">general</xsl:with-param>
                                    <xsl:with-param name="titulo">General</xsl:with-param>
                                    <xsl:with-param name="filtro">GENERAL</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">sep</xsl:with-param>
                                    <xsl:with-param name="titulo">SEP</xsl:with-param>
                                    <xsl:with-param name="filtro">SEP</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">pie</xsl:with-param>
                                    <xsl:with-param name="titulo">PIE</xsl:with-param>
                                    <xsl:with-param name="filtro">PIE</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">proretencion</xsl:with-param>
                                    <xsl:with-param name="titulo">Proretención</xsl:with-param>
                                    <xsl:with-param name="filtro">PRORETENCION</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">internado</xsl:with-param>
                                    <xsl:with-param name="titulo">Internado</xsl:with-param>
                                    <xsl:with-param name="filtro">INTERNADO</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-fondo">
                                    <xsl:with-param name="nombre">refuerzo</xsl:with-param>
                                    <xsl:with-param name="titulo">Refuerzo</xsl:with-param>
                                    <xsl:with-param name="filtro">REFUERZO</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <label class="col-sm-2 col-form-label">Sin fondo:</label>
                                <div class="col-sm-4">
                                    <select id="txtid_libro_colegio_sin_fondo" name="txtid_libro_colegio_sin_fondo" class="form-control">
                                        <option value="">No aplica</option>
                                        <xsl:for-each select="documento/tabla/fila[fondo='HABERNOREND' or fondo='DESCUENTO' or fondo='TOTALDESCUENTO' or fondo='LIQUIDO']">
                                            <option>
                                                <xsl:attribute name="value">
                                                    <xsl:value-of select="id" />
                                                </xsl:attribute>
                                                <xsl:value-of select="id" /> - <xsl:value-of select="descripcion" /></option>
                                        </xsl:for-each>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Parámetros que se almacenan en concepto_colegio_general. -->
                    <div class="card mb-2">
                        <div class="card-header bg-secondary text-white">
                            <h4>Características</h4>
                        </div>
                        <div class="card-body">
                            <div class="form-group row">
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">tipo_periodicidad</xsl:with-param>
                                    <xsl:with-param name="titulo">Periodicidad</xsl:with-param>
                                    <xsl:with-param name="opciones">M|Mensual|A|Anual|P|Periodo indicado</xsl:with-param>
                                </xsl:call-template>
                                <label class="col-sm-1 col-form-label">Mes:</label>
                                <div class="col-sm-2">
                                    <input id="txtmes" name="txtmes" maxlength="2" class="form-control" onkeypress="return valkeyx(this,'entero',event)" />
                                </div>
                                <label class="col-sm-1 col-form-label">Año:</label>
                                <div class="col-sm-3">
                                    <input id="txtanio" name="txtanio" maxlength="4" class="form-control" onkeypress="return valkeyx(this,'entero',event)" />
                                </div>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">imponible</xsl:with-param>
                                    <xsl:with-param name="titulo">Imponible</xsl:with-param>
                                    <xsl:with-param name="opciones">S|SI|N|NO</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">tributable</xsl:with-param>
                                    <xsl:with-param name="titulo">Tributable</xsl:with-param>
                                    <xsl:with-param name="opciones">S|SI|N|NO</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">tipo_personal</xsl:with-param>
                                    <xsl:with-param name="titulo">Tipo personal</xsl:with-param>
                                    <xsl:with-param name="opciones">D|Docente|A|Asistente Educación|T|Todos</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">sistema</xsl:with-param>
                                    <xsl:with-param name="titulo">Sistema</xsl:with-param>
                                    <xsl:with-param name="opciones">C|Carrera Docente|E|Estatuto Docente|T|Transversal</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">origen</xsl:with-param>
                                    <xsl:with-param name="titulo">Origen</xsl:with-param>
                                    <xsl:with-param name="opciones">L|Liquidación|M|Manual|I|MINEDUC|C|Calculado</xsl:with-param>
                                </xsl:call-template>
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">es_rendible</xsl:with-param>
                                    <xsl:with-param name="titulo">Es rendible</xsl:with-param>
                                    <xsl:with-param name="opciones">S|SI|N|NO</xsl:with-param>
                                </xsl:call-template>
                            </div>
                            <div class="form-group row">
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">proporcional</xsl:with-param>
                                    <xsl:with-param name="titulo">Proporcional</xsl:with-param>
                                    <xsl:with-param name="opciones">S|SI|N|NO</xsl:with-param>
                                </xsl:call-template>
                                <label class="col-sm-2 col-form-label">Campo trabajador:</label>
                                <div class="col-sm-3">
                                    <input id="txtcol_trabajador" name="txtcol_trabajador" maxlength="30" class="form-control" value="" />
                                </div>
                            </div>
                            <div class="form-group row">
                                <label class="col-sm-2 col-form-label">Orden:</label>
                                <div class="col-sm-2">
                                    <input id="txtorden" name="txtorden" maxlength="5" class="form-control" onkeypress="return valkeyx(this,'entero',event)" />
                                </div>
                                <xsl:call-template name="combo-simple">
                                    <xsl:with-param name="id">activo</xsl:with-param>
                                    <xsl:with-param name="titulo">Activo</xsl:with-param>
                                    <xsl:with-param name="opciones">S|SI|N|NO</xsl:with-param>
                                </xsl:call-template>
                            </div>
                        </div>
                    </div>
                    <div class="text-right mb-3">
                        <button type="button" class="btn btn-primary mr-2" onclick="grabar();">Grabar</button>
                        <button type="button" class="btn btn-secondary" onclick="history.back();">Cancelar</button>
                    </div>
                </form>
            </body>
        </html>
    </xsl:template>
    <xsl:template name="combo-fondo">
        <xsl:param name="nombre" />
        <xsl:param name="titulo" />
        <xsl:param name="filtro" />
        <label class="col-sm-2 col-form-label">
            <xsl:value-of select="$titulo" />:</label>
        <div class="col-sm-4">
            <select class="form-control">
                <xsl:attribute name="id">txtid_libro_colegio_<xsl:value-of select="$nombre" /></xsl:attribute>
                <xsl:attribute name="name">txtid_libro_colegio_<xsl:value-of select="$nombre" /></xsl:attribute>
                <option value="">No aplica</option>
                <xsl:for-each select="documento/tabla/fila[fondo=$filtro]">
                    <option>
                        <xsl:attribute name="value">
                            <xsl:value-of select="id" />
                        </xsl:attribute>
                        <xsl:value-of select="id" /> - <xsl:value-of select="descripcion" /></option>
                </xsl:for-each>
            </select>
        </div>
    </xsl:template>
    <xsl:template name="combo-simple">
        <xsl:param name="id" />
        <xsl:param name="titulo" />
        <xsl:param name="opciones" />
        <label class="col-sm-2 col-form-label">
            <xsl:value-of select="$titulo" />:</label>
        <div class="col-sm-3">
            <select class="form-control">
                <xsl:attribute name="id">txt<xsl:value-of select="$id" /></xsl:attribute>
                <xsl:attribute name="name">txt<xsl:value-of select="$id" /></xsl:attribute>
                <xsl:call-template name="opciones">
                    <xsl:with-param name="texto" select="$opciones" />
                </xsl:call-template>
            </select>
        </div>
    </xsl:template>
    <xsl:template name="opciones">
        <xsl:param name="texto" />
        <xsl:if test="string-length($texto)&gt;0">
            <xsl:variable name="valor" select="substring-before(concat($texto,'|'),'|')" />
            <xsl:variable name="resto" select="substring-after($texto,'|')" />
            <xsl:variable name="etiqueta" select="substring-before(concat($resto,'|'),'|')" />
            <option>
                <xsl:attribute name="value">
                    <xsl:value-of select="$valor" />
                </xsl:attribute>
                <xsl:value-of select="$etiqueta" />
            </option>
            <xsl:call-template name="opciones">
                <xsl:with-param name="texto" select="substring-after($resto,'|')" />
            </xsl:call-template>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>

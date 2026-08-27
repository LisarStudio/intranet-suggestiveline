<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Pantalla de búsqueda de conceptos por nombre, tipo y activo. -->
    <xsl:template match="/">
        <html>
            <head>
                <meta name="viewport" content="width=device-width, initial-scale=1" />
                <title>Conceptos de colegios</title>
                <script src="../js/jquery.js"></script>
                <script src="../js/jquery-ui.min.js"></script>
                <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />
                <link rel="stylesheet" type="text/css" href="concepto_colegio.css" />
                <script src="../js/validar.js"></script>
                <script src="../bootstrap4/bootstrap.min.js"></script>
                <script src="buscar.js"></script>
            </head>
            <body class="container">
                <form name="frmbuscar" method="post" action="buscar.aspx">
                    <h2 class="text-primary mb-2 mt-2">Conceptos de colegios</h2>
                    <div class="card mb-2">
                        <div class="card-header bg-secondary text-white">
                            <h4>Buscar</h4>
                        </div>
                        <div class="card-body">
                            <div class="form-group row">
                                <label class="col-sm-2 col-form-label">Nombre:</label>
                                <div class="col-sm-3">
                                    <input name="txtnombre_bus" class="form-control">
                                        <xsl:attribute name="value">
                                            <xsl:value-of select="documento/filtros/nombre" />
                                        </xsl:attribute>
                                    </input>
                                </div>
                                <label class="col-sm-2 col-form-label">Tipo:</label>
                                <div class="col-sm-2">
                                    <select name="txttipo_bus" class="form-control">
                                        <option value="">Seleccione</option>
                                        <option value="H">Haberes</option>
                                        <option value="D">Descuentos</option>
                                        <option value="A">Aportes empleador</option>
                                    </select>
                                    <script>document.frmbuscar.txttipo_bus.value='<xsl:value-of select="documento/filtros/tipo" />';</script>
                                </div>
                                <label class="col-sm-1 col-form-label">Activo:</label>
                                <div class="col-sm-2">
                                    <select name="txtactivo_bus" class="form-control">
                                        <option value="">Todos</option>
                                        <option value="S">SI</option>
                                        <option value="N">NO</option>
                                    </select>
                                    <script>document.frmbuscar.txtactivo_bus.value='<xsl:value-of select="documento/filtros/activo" />';</script>
                                </div>
                            </div>
                            <div class="text-right">
                                <button type="button" class="btn btn-primary mr-2" onclick="buscar();">Buscar</button>
                                <button type="button" class="btn btn-success" onclick="agregar();">Agregar concepto</button>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped table-sm table-hover">
                            <xsl:choose>
                                <xsl:when test="count(documento/tabla/fila)=0">
                                    <tr>
                                        <td>NO EXISTEN REGISTROS PARA LA BUSQUEDA</td>
                                    </tr>
                                </xsl:when>
                                <xsl:otherwise>
                                    <thead class="bg-info text-white">
                                        <tr>
                                            <th>ID</th>
                                            <th>Nombre</th>
                                            <th>Tipo</th>
                                            <th>Fondo</th>
                                            <th>Periodicidad</th>
                                            <th>Campo liquidación</th>
                                            <th>Personal</th>
                                            <th>Sistema</th>
                                            <th>Origen</th>
                                            <th>Rendible</th>
                                            <th>Orden</th>
                                            <th>Activo</th>
                                        </tr>
                                    </thead>
                                    <xsl:for-each select="documento/tabla/fila">
                                        <tr>
                                            <td class="text-right">
                                                <button type="button" class="btn btn-link">
                                                    <xsl:attribute name="onclick">
                                                        modificar('<xsl:value-of select="id_concepto" />');
                                                    </xsl:attribute>
                                                    <xsl:value-of select="id_concepto" />
                                                </button>
                                            </td>
                                            <td>
                                                <xsl:value-of select="nombre" />
                                            </td>
                                            <td>
                                                <xsl:choose>
                                                    <xsl:when test="tipo_movimiento='H'">Haberes</xsl:when>
                                                    <xsl:when test="tipo_movimiento='D'">Descuentos</xsl:when>
                                                    <xsl:otherwise>Aportes</xsl:otherwise>
                                                </xsl:choose>
                                            </td>
                                            <td>
                                                <xsl:value-of select="usa_fondo" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="tipo_periodicidad" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="campo_liquidacion" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="tipo_personal" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="sistema" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="origen" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="es_rendible" />
                                            </td>
                                            <td class="text-right">
                                                <xsl:value-of select="orden" />
                                            </td>
                                            <td>
                                                <xsl:value-of select="activo" />
                                            </td>
                                        </tr>
                                    </xsl:for-each>
                                </xsl:otherwise>
                            </xsl:choose>
                        </table>
                    </div>
                    <input type="hidden" name="txtid" />
                </form>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>

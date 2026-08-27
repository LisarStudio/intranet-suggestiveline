<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html><head><meta charset="utf-8"/><title>&#193;reas</title><link href="../bootstrap4/bootstrap.min.css" rel="stylesheet"/><link rel="stylesheet" type="text/css" href="area.css"/><script src="../js/validar.js"></script><script src="buscar.js"></script></head>
        <body class="container"><form name="frmbuscar" method="post" action="buscar.aspx"><input type="hidden" name="txtid"/><h2 class="text-primary mb-2 mt-2">&#193;reas</h2>
            <div class="card mb-2"><div class="card-header bg-secondary text-white"><h4>Buscar</h4></div><div class="card-body">
                <div class="form-group row"><label class="col-sm-2 col-form-label">Nombre:</label><div class="col-sm-5"><input name="txtnombre_bus" maxlength="50" class="form-control"><xsl:attribute name="value"><xsl:value-of select="documento/filtros/nombre"/></xsl:attribute></input></div><label class="col-sm-2 col-form-label">Es general:</label><div class="col-sm-3"><select name="txtesgeneral_bus" class="form-control"><option value="">Todos</option><option value="0"><xsl:if test="documento/filtros/esgeneral='0'"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>NO</option><option value="1"><xsl:if test="documento/filtros/esgeneral='1'"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>S&#205;</option></select></div></div>
                <button type="button" class="btn btn-primary mr-2" onclick="buscar();">Buscar</button><button type="button" class="btn btn-success" onclick="agregar();">Agregar</button>
            </div></div><div class="card mb-2"><div class="card-header bg-secondary text-white"><h4>Resultados</h4></div><div class="card-body"><table class="table table-striped"><thead><tr><th>Id</th><th>Nombre</th><th>Es general</th><th></th></tr></thead><tbody>
                <xsl:for-each select="documento/tabla/fila"><tr><td><xsl:value-of select="IdArea"/></td><td><xsl:value-of select="Nombre"/></td><td><xsl:choose><xsl:when test="EsGeneral='1'">S&#205;</xsl:when><xsl:otherwise>NO</xsl:otherwise></xsl:choose></td><td><button type="button" class="btn btn-sm btn-primary" onclick="modificar('{IdArea}');">Modificar</button></td></tr></xsl:for-each>
            </tbody></table></div></div>
        </form></body></html>
    </xsl:template>
</xsl:stylesheet>

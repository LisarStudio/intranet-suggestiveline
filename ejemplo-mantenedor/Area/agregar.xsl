<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html><head><meta charset="utf-8"/><title>Agregar &#225;rea</title><link href="../bootstrap4/bootstrap.min.css" rel="stylesheet"/><link rel="stylesheet" type="text/css" href="area.css"/><script src="../js/validar.js"></script><script src="agregar.js"></script></head>
        <body class="container"><form name="frmagregar" method="post" action="agregar_gra.aspx"><h2 class="text-primary mb-2 mt-2">Agregar &#225;rea</h2>
            <div class="card mb-2"><div class="card-header bg-secondary text-white"><h4>Datos del &#225;rea</h4></div><div class="card-body">
                <div class="form-group row"><label class="col-sm-2 col-form-label">Nombre:</label><div class="col-sm-6"><input id="txtnombre" name="txtnombre" maxlength="50" class="form-control"/></div></div>
                <div class="form-group row"><label class="col-sm-2 col-form-label">Es general:</label><div class="col-sm-3"><select id="txtesgeneral" name="txtesgeneral" class="form-control"><option value="0">NO</option><option value="1">S&#205;</option></select></div></div>
            </div></div><div class="text-right mb-3"><button type="button" class="btn btn-primary mr-2" onclick="grabar();">Grabar</button><button type="button" class="btn btn-secondary" onclick="history.back();">Cancelar</button></div>
        </form></body></html>
    </xsl:template>
</xsl:stylesheet>

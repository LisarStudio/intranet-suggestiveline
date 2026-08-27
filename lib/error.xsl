<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:decimal-format name="formato_numero" decimal-separator="," grouping-separator="." />
  <xsl:template match="/">
    <html xmlns="http://www.w3.org/1999/xhtml">
      <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Mensaje</title>

        <!-- Bootstrap CSS -->
        <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />

        <!-- JavaScript Bootstrap -->
        <script src="../js/jquery.js"></script>
        <script src="../bootstrap4/bootstrap.min.js"></script>
      </head>
      <body class="container">
        <form name="frmmensaje" method="post" action="agregar_cliente_gra.aspx">
          <div class="card mt-4">
            <div class="card-header bg-secondary text-white">
              <h4>Mensaje</h4>
            </div>
            <div class="card-body">
              <div class="form-group">
                <p class="text-dark">
                  <xsl:value-of select="documento/mensaje" />
                </p>
              </div>
              <div class="text-center mt-4">
                <input type="button" value="Aceptar" class="btn btn-primary"
                  onclick="enviar();" />
              </div>
            </div>
          </div>
        </form>

        <script language="javascript">
          function enviar() {
            frmmensaje.action = "buscar.aspx";
            frmmensaje.submit();
          }
        </script>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
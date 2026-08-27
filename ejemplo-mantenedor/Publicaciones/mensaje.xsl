<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" />
  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8" />
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
        <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />
      </head>
      <body class="container">
        <h2 class="text-primary mt-2">Publicaciones</h2>
        <div class="card">
          <div class="card-body">
            <p><xsl:value-of select="documento/mensaje" /></p>
            <button class="btn btn-primary" onclick="window.location='buscar.aspx'">Aceptar</button>
          </div>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <meta name="viewport" content="width=device-width, initial-scale=1" />
                <title>Mensaje</title>
                <script src="../js/jquery.js"></script>
                <link href="../bootstrap4/bootstrap.min.css" rel="stylesheet" />
                <script src="../bootstrap4/bootstrap.min.js"></script>
            </head>
            <body class="container">
                <h2 class="text-primary mb-2 mt-2">Mensaje</h2>
                <div class="card">
                    <div class="card-body">
                        <p>
                            <xsl:value-of select="documento/mensaje" />
                        </p>
                        <button type="button" class="btn btn-primary" onclick="window.location='buscar.aspx';">Aceptar</button>
                    </div>
                </div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
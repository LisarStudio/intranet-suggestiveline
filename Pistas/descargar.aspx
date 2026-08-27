<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Validar autenticación
        if (!RjcAccess.IsAuthenticated())
        {
            Response.StatusCode = 403;
            Response.Write("Acceso Denegado: Debes iniciar sesión para descargar pistas de audio.");
            Response.End();
            return;
        }

        // 2. Obtener ID de la pista
        int id = 0;
        int.TryParse(Request.QueryString["id"], out id);
        if (id <= 0)
        {
            Response.StatusCode = 404;
            Response.Write("Pista no encontrada.");
            Response.End();
            return;
        }

        PistaModel pista = SuggestiveDb.GetPistaById(id);
        if (pista == null)
        {
            Response.StatusCode = 404;
            Response.Write("La pista solicitada no existe.");
            Response.End();
            return;
        }

        // 3. Validar existencia del archivo físico
        string physicalPath = Server.MapPath(pista.RutaArchivo);
        if (!File.Exists(physicalPath))
        {
            Response.StatusCode = 404;
            Response.Write("El archivo físico no se encuentra disponible en el servidor.");
            Response.End();
            return;
        }

        // 4. Determinar MIME Type seguro
        string mimeType = "application/octet-stream";
        string ext = (pista.Extension ?? "").ToLowerInvariant();
        if (ext == ".mp3") mimeType = "audio/mpeg";
        else if (ext == ".wav") mimeType = "audio/wav";
        else if (ext == ".flac") mimeType = "audio/flac";
        else if (ext == ".m4a") mimeType = "audio/mp4";

        // 5. Entregar archivo para descarga directa
        Response.Clear();
        Response.ContentType = mimeType;
        string safeDownloadName = pista.Nombre.Replace(" ", "_") + ext;
        Response.AddHeader("Content-Disposition", "attachment; filename=\"" + safeDownloadName + "\"");
        Response.AddHeader("Content-Length", new FileInfo(physicalPath).Length.ToString());
        Response.TransmitFile(physicalPath);
        Response.Flush();
        Response.End();
    }
</script>

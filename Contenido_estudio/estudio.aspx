<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
    protected List<ContenidoEstudioModel> estudioList;
    protected List<CancionModel> cancionesList;
    protected bool isAdmin;
    protected int currentUserId;
    protected string currentUserName;
    protected int selectedCancionId = 0;
    protected string feedbackMessage = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        RjcAccess.DisablePrivateCache();
        if (!RjcAccess.RequireAuthenticatedPage()) return;

        isAdmin = RjcAccess.IsAdmin();
        int.TryParse(Convert.ToString(Session[RjcAccess.SessionIdUsuario]), out currentUserId);
        if (currentUserId == 0) currentUserId = 1;
        currentUserName = Convert.ToString(Session[RjcAccess.SessionNombre]);
        if (string.IsNullOrEmpty(currentUserName)) currentUserName = "Peter Pareja";

        if (!string.IsNullOrEmpty(Request.QueryString["cancionId"]))
        {
            int.TryParse(Request.QueryString["cancionId"], out selectedCancionId);
        }

        // Crear material de estudio (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "crear_estudio")
        {
            int? targetCancionId = null;
            int cId = 0;
            if (int.TryParse(Request.Form["cancion_id"], out cId) && cId > 0) targetCancionId = cId;

            string titulo = (Request.Form["titulo"] ?? "").Trim();
            string tipo = (Request.Form["tipo"] ?? "DOCUMENTO").Trim();
            string descripcion = (Request.Form["descripcion"] ?? "").Trim();
            string rutaOUrl = (Request.Form["enlace_url"] ?? "").Trim();

            // Si subió un archivo
            if (Request.Files.Count > 0 && Request.Files[0].ContentLength > 0)
            {
                var file = Request.Files[0];
                string ext = System.IO.Path.GetExtension(file.FileName);
                string safeName = Guid.NewGuid().ToString("N") + ext;
                string relDir = "~/uploads/estudio/";
                string physDir = Server.MapPath(relDir);
                if (!System.IO.Directory.Exists(physDir)) System.IO.Directory.CreateDirectory(physDir);
                file.SaveAs(System.IO.Path.Combine(physDir, safeName));
                rutaOUrl = relDir + safeName;
            }

            if (!string.IsNullOrEmpty(titulo) && !string.IsNullOrEmpty(rutaOUrl))
            {
                ContenidoEstudioModel item = new ContenidoEstudioModel
                {
                    CancionId = targetCancionId,
                    Titulo = titulo,
                    Tipo = tipo,
                    RutaOUrl = rutaOUrl,
                    Descripcion = descripcion,
                    UsuarioId = currentUserId,
                    UsuarioNombre = currentUserName
                };
                SuggestiveDb.AddContenidoEstudio(item);
                feedbackMessage = "¡Material de estudio agregado exitosamente!";
            }
        }

        // Eliminar material (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "eliminar_estudio")
        {
            int eId = 0;
            int.TryParse(Request.Form["estudio_id"], out eId);
            if (eId > 0)
            {
                SuggestiveDb.DeleteContenidoEstudio(eId);
                feedbackMessage = "Material eliminado correctamente.";
            }
        }

        cancionesList = SuggestiveDb.GetCanciones();
        estudioList = SuggestiveDb.GetContenidoEstudio(selectedCancionId > 0 ? (int?)selectedCancionId : null);
    }
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Contenido de Estudio | Suggestive Line</title>
    <link rel="stylesheet" href="../assets/css/rjc-base.css" />
    <link rel="stylesheet" href="../assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
    <%= HeaderHelper.RenderHeader("estudio") %>

    <main class="sl-container">
        <div class="sl-page-header">
            <div>
                <h1 class="sl-title">📚 Contenido de Estudio</h1>
                <p class="sl-subtitle">Partituras, cifrados, audios de referencia, guías y notas por tema.</p>
            </div>
            <% if (isAdmin) { %>
            <button type="button" class="sl-btn sl-btn-primary" onclick="openModal('modalNuevoEstudio')">
                ➕ Nuevo Material
            </button>
            <% } %>
        </div>

        <% if (!string.IsNullOrEmpty(feedbackMessage)) { %>
        <div style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); color: #34d399; padding: 12px 18px; border-radius: 8px; margin-bottom: 24px;">
            ✔ <%= feedbackMessage %>
        </div>
        <% } %>

        <!-- FILTRO DE CANCIONES -->
        <div class="sl-card" style="margin-bottom: 24px; padding: 16px 24px;">
            <form method="get" style="display: flex; align-items: center; gap: 16px; flex-wrap: wrap;">
                <label style="font-weight: 600; color: #fff; margin: 0;">Filtrar por Canción:</label>
                <select name="cancionId" class="sl-select" style="max-width: 320px;" onchange="this.form.submit()">
                    <option value="0">--- Todo el material ---</option>
                    <% foreach (var c in cancionesList) { %>
                    <option value="<%= c.Id %>" <%= selectedCancionId == c.Id ? "selected='selected'" : "" %>><%= c.Titulo %></option>
                    <% } %>
                </select>
                <% if (selectedCancionId > 0) { %>
                <a href="estudio.aspx" style="color: var(--sl-text-muted); font-size: 0.88rem;">Limpiar filtro</a>
                <% } %>
            </form>
        </div>

        <!-- TARJETAS DE CONTENIDO -->
        <% if (estudioList.Count == 0) { %>
        <div class="sl-card" style="text-align: center; padding: 50px 20px;">
            <span style="font-size: 3rem; display: block; margin-bottom: 12px;">📖</span>
            <h3 style="color: #fff; margin: 0 0 8px 0;">No se encontró contenido de estudio</h3>
            <p style="color: var(--sl-text-muted);">
                <%= selectedCancionId > 0 ? "Esta canción no posee material asignado todavía." : "Aún no se ha subido material de estudio a la intranet." %>
            </p>
        </div>
        <% } else { %>
        <div class="sl-grid-3">
            <% foreach (var item in estudioList) { 
                string badgeClass = "sl-badge-ensayo";
                if (item.Tipo == "DOCUMENTO") badgeClass = "sl-badge-lista";
                if (item.Tipo == "AUDIO" || item.Tipo == "IMAGEN") badgeClass = "sl-badge-grabacion";
            %>
            <div class="sl-card" style="display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 12px;">
                        <span class="sl-badge <%= badgeClass %>"><%= item.Tipo %></span>
                        <small style="color: var(--sl-text-dim);"><%= item.FechaCreacion.ToString("dd/MM/yyyy") %></small>
                    </div>
                    
                    <h3 style="font-size: 1.15rem; font-weight: 700; color: #fff; margin: 0 0 4px 0;"><%= item.Titulo %></h3>
                    <span style="color: var(--sl-accent-cyan); font-size: 0.82rem; font-weight: 600; display: block; margin-bottom: 10px;">
                        📌 <%= item.CancionTitulo %>
                    </span>

                    <p style="color: var(--sl-text-muted); font-size: 0.88rem; line-height: 1.45; margin-bottom: 16px;">
                        <%= string.IsNullOrEmpty(item.Descripcion) ? "Sin descripción" : item.Descripcion %>
                    </p>
                </div>

                <div>
                    <% if (item.RutaOUrl.StartsWith("http", StringComparison.OrdinalIgnoreCase)) { %>
                    <a href="<%= item.RutaOUrl %>" target="_blank" class="sl-btn sl-btn-secondary" style="width: 100%;">🔗 Abrir Enlace &rarr;</a>
                    <% } else { %>
                    <a href="<%= ResolveUrl(item.RutaOUrl) %>" download class="sl-btn sl-btn-primary" style="width: 100%;">⬇ Descargar Archivo</a>
                    <% } %>

                    <% if (isAdmin) { %>
                    <form method="post" style="margin-top: 10px; text-align: right;" onsubmit="return confirm('¿Eliminar este contenido?');">
                        <input type="hidden" name="action" value="eliminar_estudio" />
                        <input type="hidden" name="estudio_id" value="<%= item.Id %>" />
                        <button type="submit" class="sl-btn sl-btn-danger" style="width: 100%; padding: 4px 10px; font-size: 0.8rem;">Eliminar</button>
                    </form>
                    <% } %>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>
    </main>

    <!-- Modal Nuevo Material (Admin) -->
    <div id="modalNuevoEstudio" class="sl-modal-overlay">
        <div class="sl-modal">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; font-size: 1.3rem; color: #fff;">Agregar Material de Estudio</h3>
                <button type="button" style="background: none; border: none; color: #aaa; font-size: 1.5rem;" onclick="closeModal('modalNuevoEstudio')">&times;</button>
            </div>
            <form method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="crear_estudio" />
                <div class="sl-form-group">
                    <label>Canción Asociada (Opcional)</label>
                    <select name="cancion_id" class="sl-select">
                        <option value="0">-- General (Toda la banda) --</option>
                        <% foreach (var c in cancionesList) { %>
                        <option value="<%= c.Id %>" <%= selectedCancionId == c.Id ? "selected='selected'" : "" %>><%= c.Titulo %></option>
                        <% } %>
                    </select>
                </div>
                <div class="sl-form-group">
                    <label>Título del Material</label>
                    <input type="text" name="titulo" class="sl-input" placeholder="Ej: Cifrado en PDF, Guía de Acordes, Video de Referencia" required />
                </div>
                <div class="sl-form-group">
                    <label>Tipo de Contenido</label>
                    <select name="tipo" class="sl-select">
                        <option value="DOCUMENTO">Documento / PDF</option>
                        <option value="IMAGEN">Imagen / Cifrado</option>
                        <option value="AUDIO">Audio de Referencia</option>
                        <option value="ENLACE">Enlace Web / YouTube / Drive</option>
                        <option value="NOTA">Nota / Indicación</option>
                    </select>
                </div>
                <div class="sl-form-group">
                    <label>Subir Archivo O Enlace URL</label>
                    <input type="file" name="archivo" class="sl-input" style="margin-bottom: 8px;" />
                    <input type="text" name="enlace_url" class="sl-input" placeholder="O pega una URL (https://...)" />
                </div>
                <div class="sl-form-group">
                    <label>Descripción / Notas</label>
                    <textarea name="descripcion" class="sl-textarea" rows="2" placeholder="Indicaciones para el ensayo o estudio individual..."></textarea>
                </div>
                <div style="display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px;">
                    <button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalNuevoEstudio')">Cancelar</button>
                    <button type="submit" class="sl-btn sl-btn-primary">Guardar Material</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openModal(id) { document.getElementById(id).classList.add('active'); }
        function closeModal(id) { document.getElementById(id).classList.remove('active'); }
    </script>
</body>
</html>

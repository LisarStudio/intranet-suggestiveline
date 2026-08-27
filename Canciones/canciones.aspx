<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
    protected List<CancionModel> cancionesList;
    protected bool isAdmin;
    protected string feedbackMessage = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        RjcAccess.DisablePrivateCache();
        if (!RjcAccess.RequireAuthenticatedPage()) return;
        isAdmin = RjcAccess.IsAdmin();

        if (IsPostBack && isAdmin && Request.Form["action"] == "crear_cancion")
        {
            string titulo = (Request.Form["titulo"] ?? "").Trim();
            string estado = (Request.Form["estado"] ?? "En Ensayo").Trim();
            int bpm = 120;
            int.TryParse(Request.Form["bpm"], out bpm);
            string tonalidad = (Request.Form["tonalidad"] ?? "").Trim();
            string descripcion = (Request.Form["descripcion"] ?? "").Trim();

            if (!string.IsNullOrEmpty(titulo))
            {
                SuggestiveDb.SaveCancion(0, titulo, estado, bpm, tonalidad, descripcion);
                feedbackMessage = "¡Canción agregada exitosamente!";
            }
        }

        cancionesList = SuggestiveDb.GetCanciones();
    }
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Canciones | Suggestive Line Intranet</title>
    <link rel="stylesheet" href="../assets/css/rjc-base.css" />
    <link rel="stylesheet" href="../assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
    <%= HeaderHelper.RenderHeader("canciones") %>

    <main class="sl-container">
        <div class="sl-page-header">
            <div>
                <h1 class="sl-title">Repertorio de Canciones</h1>
                <p class="sl-subtitle">Progreso de ensayo, pistas y material de estudio por cada tema.</p>
            </div>
            <% if (isAdmin) { %>
            <button type="button" class="sl-btn sl-btn-primary" onclick="openModal('modalNuevaCancion')">
                ➕ Agregar Canción
            </button>
            <% } %>
        </div>

        <% if (!string.IsNullOrEmpty(feedbackMessage)) { %>
        <div style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); color: #34d399; padding: 12px 18px; border-radius: 8px; margin-bottom: 24px;">
            ✔ <%= feedbackMessage %>
        </div>
        <% } %>

        <div class="sl-grid-3">
            <% foreach (var c in cancionesList) { 
                string badgeClass = "sl-badge-ensayo";
                if (c.Estado.ToLower().Contains("lista")) badgeClass = "sl-badge-lista";
                if (c.Estado.ToLower().Contains("grab")) badgeClass = "sl-badge-grabacion";
            %>
            <div class="sl-card" style="display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 12px;">
                        <span class="sl-badge <%= badgeClass %>"><%= c.Estado %></span>
                        <span style="color: var(--sl-text-dim); font-size: 0.8rem; font-weight: 600;">
                            <%= c.Bpm > 0 ? c.Bpm + " BPM" : "" %> <%= !string.IsNullOrEmpty(c.Tonalidad) ? "• " + c.Tonalidad : "" %>
                        </span>
                    </div>
                    <h3 style="font-size: 1.25rem; font-weight: 700; color: #fff; margin: 0 0 8px 0;"><%= c.Titulo %></h3>
                    <p style="color: var(--sl-text-muted); font-size: 0.88rem; line-height: 1.4; margin-bottom: 16px;">
                        <%= string.IsNullOrEmpty(c.Descripcion) ? "Sin descripción cargada." : c.Descripcion %>
                    </p>
                </div>

                <div>
                    <div class="sl-progress-wrapper">
                        <div class="sl-progress-header">
                            <span>Progreso General Banda</span>
                            <span style="color: var(--sl-accent-emerald); font-weight: 800;"><%= c.ProgresoGeneral.ToString("0.#") %>%</span>
                        </div>
                        <div class="sl-progress-track">
                            <div class="sl-progress-bar" style="width: <%= c.ProgresoGeneral %>%;"></div>
                        </div>
                    </div>

                    <a href="ver.aspx?id=<%= c.Id %>" class="sl-btn sl-btn-secondary" style="width: 100%; margin-top: 12px;">
                        🔍 Ver Ficha & Progreso &rarr;
                    </a>
                </div>
            </div>
            <% } %>
        </div>
    </main>

    <!-- Modal Nueva Canción (Admin) -->
    <div id="modalNuevaCancion" class="sl-modal-overlay">
        <div class="sl-modal">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; font-size: 1.3rem; color: #fff;">Agregar Nueva Canción</h3>
                <button type="button" style="background: none; border: none; color: #aaa; font-size: 1.5rem;" onclick="closeModal('modalNuevaCancion')">&times;</button>
            </div>
            <form method="post">
                <input type="hidden" name="action" value="crear_cancion" />
                <div class="sl-form-group">
                    <label>Título de la Canción</label>
                    <input type="text" name="titulo" class="sl-input" placeholder="Ej: Hold Me Close in the Hurricane" required />
                </div>
                <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 12px;">
                    <div class="sl-form-group">
                        <label>Estado</label>
                        <select name="estado" class="sl-select">
                            <option value="En Ensayo">En Ensayo</option>
                            <option value="Lista">Lista</option>
                            <option value="Grabación">Grabación</option>
                            <option value="Idea">Idea</option>
                        </select>
                    </div>
                    <div class="sl-form-group">
                        <label>BPM</label>
                        <input type="number" name="bpm" class="sl-input" value="120" />
                    </div>
                    <div class="sl-form-group">
                        <label>Tonalidad</label>
                        <input type="text" name="tonalidad" class="sl-input" placeholder="Ej: Am" />
                    </div>
                </div>
                <div class="sl-form-group">
                    <label>Descripción / Observaciones</label>
                    <textarea name="descripcion" class="sl-textarea" rows="3" placeholder="Notas sobre estructura, dinámica o arreglos..."></textarea>
                </div>
                <div style="display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px;">
                    <button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalNuevaCancion')">Cancelar</button>
                    <button type="submit" class="sl-btn sl-btn-primary">Guardar Canción</button>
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

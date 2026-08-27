<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
    protected List<PistaModel> pistasList;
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

        // Subir pista (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "subir_pista")
        {
            if (Request.Files.Count > 0 && Request.Files[0].ContentLength > 0)
            {
                var file = Request.Files[0];
                int targetCancionId = 0;
                int.TryParse(Request.Form["cancion_id"], out targetCancionId);
                string name = (Request.Form["pista_nombre"] ?? "").Trim();
                if (string.IsNullOrEmpty(name)) name = System.IO.Path.GetFileNameWithoutExtension(file.FileName);
                string desc = (Request.Form["pista_descripcion"] ?? "").Trim();

                string ext = System.IO.Path.GetExtension(file.FileName).ToLowerInvariant();
                string[] allowed = new string[] { ".wav", ".mp3", ".flac", ".m4a", ".ogg", ".aac" };
                bool valid = false;
                foreach (var a in allowed) if (a == ext) valid = true;

                if (targetCancionId > 0 && valid)
                {
                    string safeFileName = Guid.NewGuid().ToString("N") + ext;
                    string relativeDir = "~/uploads/pistas/" + targetCancionId + "/";
                    string physicalDir = Server.MapPath(relativeDir);
                    if (!System.IO.Directory.Exists(physicalDir)) System.IO.Directory.CreateDirectory(physicalDir);

                    string physicalPath = System.IO.Path.Combine(physicalDir, safeFileName);
                    file.SaveAs(physicalPath);

                    PistaModel newPista = new PistaModel
                    {
                        CancionId = targetCancionId,
                        Nombre = name,
                        NombreArchivo = file.FileName,
                        RutaArchivo = relativeDir + safeFileName,
                        Extension = ext,
                        Tamano = file.ContentLength,
                        Descripcion = desc,
                        UsuarioId = currentUserId,
                        UsuarioNombre = currentUserName
                    };

                    SuggestiveDb.AddPista(newPista);
                    feedbackMessage = "¡Pista subida con éxito al Drive interno de la banda!";
                }
                else
                {
                    feedbackMessage = "Error: Verifica haber seleccionado una canción y subir un formato válido (WAV, MP3, FLAC, M4A).";
                }
            }
        }

        // Eliminar pista (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "eliminar_pista")
        {
            int pistaId = 0;
            int.TryParse(Request.Form["pista_id"], out pistaId);
            if (pistaId > 0)
            {
                SuggestiveDb.DeletePista(pistaId);
                feedbackMessage = "Pista eliminada correctamente.";
            }
        }

        cancionesList = SuggestiveDb.GetCanciones();
        pistasList = SuggestiveDb.GetPistas(selectedCancionId > 0 ? (int?)selectedCancionId : null);
    }
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Drive de Pistas | Suggestive Line</title>
    <link rel="stylesheet" href="../assets/css/rjc-base.css" />
    <link rel="stylesheet" href="../assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
    <%= HeaderHelper.RenderHeader("pistas") %>

    <main class="sl-container">
        <div class="sl-page-header">
            <div>
                <h1 class="sl-title">🎧 Drive Interno de Pistas</h1>
                <p class="sl-subtitle">Almacenamiento privado de audios, maquetas, stems y secuencias de la banda.</p>
            </div>
            <% if (isAdmin) { %>
            <button type="button" class="sl-btn sl-btn-primary" onclick="openModal('modalNuevaPista')">
                📤 Subir Pista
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
                    <option value="0">--- Todas las canciones ---</option>
                    <% foreach (var c in cancionesList) { %>
                    <option value="<%= c.Id %>" <%= selectedCancionId == c.Id ? "selected='selected'" : "" %>><%= c.Titulo %></option>
                    <% } %>
                </select>
                <% if (selectedCancionId > 0) { %>
                <a href="pistas.aspx" style="color: var(--sl-text-muted); font-size: 0.88rem;">Limpiar filtro</a>
                <% } %>
            </form>
        </div>

        <!-- LISTADO DE PISTAS TIPO DRIVE -->
        <% if (pistasList.Count == 0) { %>
        <div class="sl-card" style="text-align: center; padding: 50px 20px;">
            <span style="font-size: 3rem; display: block; margin-bottom: 12px;">📁</span>
            <h3 style="color: #fff; margin: 0 0 8px 0;">No se encontraron pistas de audio</h3>
            <p style="color: var(--sl-text-muted);">
                <%= selectedCancionId > 0 ? "La canción seleccionada aún no posee pistas subidas." : "Aún no hay archivos de audio registrados en el Drive." %>
            </p>
        </div>
        <% } else { %>
        <div class="sl-table-wrap">
            <table class="sl-table">
                <thead>
                    <tr>
                        <th>Canción</th>
                        <th>Nombre de Pista</th>
                        <th>Tipo / Extensión</th>
                        <th>Tamaño</th>
                        <th>Fecha de Carga</th>
                        <th>Subido por</th>
                        <th>Reproductor</th>
                        <th style="text-align: right;">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <% foreach (var pista in pistasList) { %>
                    <tr>
                        <td>
                            <a href="../Canciones/ver.aspx?id=<%= pista.CancionId %>" style="color: var(--sl-accent-cyan); font-weight: 600;">
                                <%= pista.CancionTitulo %>
                            </a>
                        </td>
                        <td>
                            <strong style="color: #fff; font-size: 0.95rem;"><%= pista.Nombre %></strong>
                            <% if (!string.IsNullOrEmpty(pista.Descripcion)) { %>
                            <small style="display: block; color: var(--sl-text-muted); margin-top: 2px;"><%= pista.Descripcion %></small>
                            <% } %>
                        </td>
                        <td><span class="sl-badge sl-badge-grabacion"><%= pista.Extension.Replace(".", "").ToUpper() %></span></td>
                        <td><%= pista.TamanoFormateado %></td>
                        <td><%= pista.FechaCreacion.ToString("dd/MM/yyyy HH:mm") %></td>
                        <td><%= pista.UsuarioNombre %></td>
                        <td style="min-width: 180px;">
                            <audio controls class="sl-audio-player" src="<%= ResolveUrl(pista.RutaArchivo) %>"></audio>
                        </td>
                        <td style="text-align: right; white-space: nowrap;">
                            <a href="descargar.aspx?id=<%= pista.Id %>" class="sl-btn sl-btn-primary" style="padding: 6px 12px; font-size: 0.8rem;">
                                ⬇ Descargar
                            </a>
                            <% if (isAdmin) { %>
                            <form method="post" style="display: inline-block; margin-left: 6px;" onsubmit="return confirm('¿Seguro que deseas eliminar esta pista?');">
                                <input type="hidden" name="action" value="eliminar_pista" />
                                <input type="hidden" name="pista_id" value="<%= pista.Id %>" />
                                <button type="submit" class="sl-btn sl-btn-danger" style="padding: 6px 10px; font-size: 0.8rem;" title="Eliminar Pista">🗑</button>
                            </form>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </main>

    <!-- Modal Subir Nueva Pista (Admin) -->
    <div id="modalNuevaPista" class="sl-modal-overlay">
        <div class="sl-modal">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; font-size: 1.3rem; color: #fff;">Subir Pista al Drive</h3>
                <button type="button" style="background: none; border: none; color: #aaa; font-size: 1.5rem;" onclick="closeModal('modalNuevaPista')">&times;</button>
            </div>
            <form method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="subir_pista" />
                <div class="sl-form-group">
                    <label>Asociar a Canción</label>
                    <select name="cancion_id" class="sl-select" required>
                        <option value="">-- Selecciona una canción --</option>
                        <% foreach (var c in cancionesList) { %>
                        <option value="<%= c.Id %>" <%= selectedCancionId == c.Id ? "selected='selected'" : "" %>><%= c.Titulo %></option>
                        <% } %>
                    </select>
                </div>
                <div class="sl-form-group">
                    <label>Nombre de la Pista</label>
                    <input type="text" name="pista_nombre" class="sl-input" placeholder="Ej: Guitarra Solos, Bajo Directo, Beat Metrónomo" required />
                </div>
                <div class="sl-form-group">
                    <label>Archivo de Audio (WAV, MP3, FLAC, M4A)</label>
                    <input type="file" name="archivo" class="sl-input" accept=".wav,.mp3,.flac,.m4a,.ogg,.aac" required />
                </div>
                <div class="sl-form-group">
                    <label>Descripción / Comentarios Opcionales</label>
                    <textarea name="pista_descripcion" class="sl-textarea" rows="2" placeholder="Indicaciones para los integrantes..."></textarea>
                </div>
                <div style="display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px;">
                    <button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalNuevaPista')">Cancelar</button>
                    <button type="submit" class="sl-btn sl-btn-primary">📤 Subir Pista</button>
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

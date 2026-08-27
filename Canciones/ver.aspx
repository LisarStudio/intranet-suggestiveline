<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
    protected CancionModel cancion;
    protected List<ProgresoUsuarioModel> progresos;
    protected List<PistaModel> pistas;
    protected List<ContenidoEstudioModel> estudioList;
    protected double progresoGeneral;
    protected int currentUserId;
    protected string currentUserName;
    protected bool isAdmin;
    protected string feedbackMessage = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        RjcAccess.DisablePrivateCache();
        if (!RjcAccess.RequireAuthenticatedPage()) return;

        isAdmin = RjcAccess.IsAdmin();
        int.TryParse(Convert.ToString(Session[RjcAccess.SessionIdUsuario]), out currentUserId);
        if (currentUserId == 0) currentUserId = 1; // Default a Peter si es sesión de desarrollo

        currentUserName = Convert.ToString(Session[RjcAccess.SessionNombre]);
        if (string.IsNullOrEmpty(currentUserName)) currentUserName = "Peter Pareja";

        int id = 0;
        int.TryParse(Request.QueryString["id"], out id);
        if (id == 0) id = 1; // Default a la primera canción "Hold Me Close in the Hurricane"

        // Manejo de actualización de progreso del integrante
        if (IsPostBack && Request.Form["action"] == "actualizar_progreso")
        {
            int targetUser = currentUserId;
            if (isAdmin && !string.IsNullOrEmpty(Request.Form["target_user_id"]))
            {
                int.TryParse(Request.Form["target_user_id"], out targetUser);
            }
            int nuevoProgreso = 0;
            int.TryParse(Request.Form["progreso_val"], out nuevoProgreso);

            SuggestiveDb.UpdateProgresoUsuario(id, targetUser, nuevoProgreso);
            feedbackMessage = "¡Progreso actualizado correctamente!";
        }

        // Subir pista desde la ficha (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "subir_pista")
        {
            if (Request.Files.Count > 0 && Request.Files[0].ContentLength > 0)
            {
                var file = Request.Files[0];
                string name = (Request.Form["pista_nombre"] ?? "").Trim();
                if (string.IsNullOrEmpty(name)) name = System.IO.Path.GetFileNameWithoutExtension(file.FileName);
                string desc = (Request.Form["pista_descripcion"] ?? "").Trim();

                string ext = System.IO.Path.GetExtension(file.FileName).ToLowerInvariant();
                string[] allowedExts = new string[] { ".wav", ".mp3", ".flac", ".m4a", ".ogg", ".aac" };
                bool isAllowed = false;
                foreach (var a in allowedExts) if (a == ext) isAllowed = true;

                if (isAllowed)
                {
                    string safeFileName = Guid.NewGuid().ToString("N") + ext;
                    string relativeDir = "~/uploads/pistas/" + id + "/";
                    string physicalDir = Server.MapPath(relativeDir);
                    if (!System.IO.Directory.Exists(physicalDir)) System.IO.Directory.CreateDirectory(physicalDir);

                    string physicalPath = System.IO.Path.Combine(physicalDir, safeFileName);
                    file.SaveAs(physicalPath);

                    PistaModel newPista = new PistaModel
                    {
                        CancionId = id,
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
                    feedbackMessage = "¡Pista subida exitosamente al Drive de la canción!";
                }
                else
                {
                    feedbackMessage = "Error: Extensión de audio no permitida. Formatos válidos: WAV, MP3, FLAC, M4A.";
                }
            }
        }

        // Cargar información de la canción
        cancion = SuggestiveDb.GetCancionById(id);
        if (cancion == null)
        {
            Response.Redirect("canciones.aspx");
            return;
        }

        progresos = SuggestiveDb.GetProgresosByCancion(id);
        progresoGeneral = SuggestiveDb.CalculateProgresoGeneral(id);
        pistas = SuggestiveDb.GetPistas(id);
        estudioList = SuggestiveDb.GetContenidoEstudio(id);
    }
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title><%= cancion.Titulo %> | Suggestive Line</title>
    <link rel="stylesheet" href="../assets/css/rjc-base.css" />
    <link rel="stylesheet" href="../assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
    <%= HeaderHelper.RenderHeader("canciones") %>

    <main class="sl-container">
        <div style="margin-bottom: 20px;">
            <a href="canciones.aspx" style="color: var(--sl-text-muted); font-size: 0.9rem;">&larr; Volver al repertorio de canciones</a>
        </div>

        <div class="sl-card" style="margin-bottom: 32px;">
            <div style="display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 16px;">
                <div>
                    <span class="sl-badge sl-badge-ensayo" style="margin-bottom: 8px;"><%= cancion.Estado %></span>
                    <h1 class="sl-title" style="margin-top: 4px;"><%= cancion.Titulo %></h1>
                    <p class="sl-subtitle"><%= string.IsNullOrEmpty(cancion.Descripcion) ? "Sin observaciones" : cancion.Descripcion %></p>
                </div>
                <div style="display: flex; gap: 16px; background: rgba(0,0,0,0.3); padding: 12px 20px; border-radius: 12px; border: 1px solid var(--sl-border);">
                    <div style="text-align: center;">
                        <span style="font-size: 0.75rem; color: var(--sl-text-muted); display: block; text-transform: uppercase;">BPM</span>
                        <strong style="font-size: 1.2rem; color: #fff;"><%= cancion.Bpm > 0 ? cancion.Bpm.ToString() : "-" %></strong>
                    </div>
                    <div style="width: 1px; background: var(--sl-border);"></div>
                    <div style="text-align: center;">
                        <span style="font-size: 0.75rem; color: var(--sl-text-muted); display: block; text-transform: uppercase;">Tonalidad</span>
                        <strong style="font-size: 1.2rem; color: var(--sl-accent-cyan);"><%= !string.IsNullOrEmpty(cancion.Tonalidad) ? cancion.Tonalidad : "-" %></strong>
                    </div>
                </div>
            </div>

            <!-- PROGRESO GENERAL BANDA -->
            <div class="sl-progress-wrapper" style="margin-top: 28px; background: rgba(255,255,255,0.02); padding: 20px; border-radius: 12px; border: 1px solid var(--sl-border);">
                <div class="sl-progress-header" style="font-size: 1.1rem;">
                    <span>PROGRESO GENERAL DE LA BANDA</span>
                    <span style="color: var(--sl-accent-emerald); font-size: 1.4rem; font-weight: 800;"><%= progresoGeneral.ToString("0.#") %>%</span>
                </div>
                <div class="sl-progress-track" style="height: 16px;">
                    <div class="sl-progress-bar" style="width: <%= progresoGeneral %>%;"></div>
                </div>
                <small style="color: var(--sl-text-dim); display: block; margin-top: 8px;">
                    * Calculado automáticamente como el promedio exacto del progreso de los integrantes (<%= progresos.Count %> integrantes).
                </small>
            </div>
        </div>

        <% if (!string.IsNullOrEmpty(feedbackMessage)) { %>
        <div style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); color: #34d399; padding: 12px 18px; border-radius: 8px; margin-bottom: 24px;">
            ✔ <%= feedbackMessage %>
        </div>
        <% } %>

        <!-- SECCIONES EN TABS -->
        <div style="display: flex; gap: 12px; border-bottom: 1px solid var(--sl-border); margin-bottom: 24px;">
            <button type="button" class="sl-nav-link active" id="tabBtnProgreso" onclick="showTab('tabProgreso', 'tabBtnProgreso')">📈 Progreso Integrantes</button>
            <button type="button" class="sl-nav-link" id="tabBtnPistas" onclick="showTab('tabPistas', 'tabBtnPistas')">🎧 Pistas de Audio (<%= pistas.Count %>)</button>
            <button type="button" class="sl-nav-link" id="tabBtnEstudio" onclick="showTab('tabEstudio', 'tabBtnEstudio')">📚 Material de Estudio (<%= estudioList.Count %>)</button>
        </div>

        <!-- TAB 1: PROGRESO INTEGRANTES -->
        <div id="tabProgreso" class="tab-content">
            <div class="sl-grid-2">
                <div class="sl-card">
                    <h3 style="font-size: 1.2rem; color: #fff; margin-top: 0; margin-bottom: 20px;">Progreso por Integrante</h3>
                    <% foreach (var p in progresos) { 
                        bool isMe = p.UsuarioId == currentUserId;
                    %>
                    <div style="margin-bottom: 20px; padding-bottom: 16px; border-bottom: 1px solid rgba(255,255,255,0.05);">
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px;">
                            <strong style="color: #fff; font-size: 1rem;">
                                <%= p.UsuarioNombre %> <%= isMe ? "<span class='sl-badge sl-badge-lista' style='font-size: 0.65rem; margin-left: 6px;'>TÚ</span>" : "" %>
                            </strong>
                            <span style="color: var(--sl-accent-cyan); font-weight: 700; font-size: 1.1rem;"><%= p.Progreso %>%</span>
                        </div>
                        <div class="sl-progress-track">
                            <div class="sl-progress-bar" style="width: <%= p.Progreso %>%;"></div>
                        </div>

                        <% if (isMe || isAdmin) { %>
                        <form method="post" style="margin-top: 10px; display: flex; align-items: center; gap: 12px;">
                            <input type="hidden" name="action" value="actualizar_progreso" />
                            <input type="hidden" name="target_user_id" value="<%= p.UsuarioId %>" />
                            <input type="range" name="progreso_val" min="0" max="100" value="<%= p.Progreso %>" class="sl-progress-slider" oninput="this.nextElementSibling.innerText = this.value + '%'" />
                            <span style="font-size: 0.85rem; font-weight: 700; color: var(--sl-accent-emerald); width: 45px;"><%= p.Progreso %>%</span>
                            <button type="submit" class="sl-btn sl-btn-secondary" style="padding: 4px 12px; font-size: 0.8rem;">Guardar</button>
                        </form>
                        <% } %>
                    </div>
                    <% } %>
                </div>

                <div class="sl-card" style="background: rgba(18, 24, 38, 0.4);">
                    <h3 style="font-size: 1.1rem; color: #fff; margin-top: 0;">ℹ Información del Seguimiento</h3>
                    <p style="color: var(--sl-text-muted); font-size: 0.9rem; line-height: 1.5;">
                        Cada integrante es responsable de actualizar individualmente su porcentaje de dominio (0% al 100%) para <strong><%= cancion.Titulo %></strong>.
                    </p>
                    <ul style="color: var(--sl-text-muted); font-size: 0.88rem; line-height: 1.6; padding-left: 20px;">
                        <li><strong>0% - 30%:</strong> Primeras lecturas y memorización de la estructura.</li>
                        <li><strong>40% - 70%:</strong> Ensayado con metrónomo y ejecución fluida.</li>
                        <li><strong>80% - 100%:</strong> Dominio total, listo para presentación o grabación en vivo.</li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- TAB 2: PISTAS DE AUDIO -->
        <div id="tabPistas" class="tab-content" style="display: none;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; color: #fff;">Pistas y Stems para <%= cancion.Titulo %></h3>
                <% if (isAdmin) { %>
                <button type="button" class="sl-btn sl-btn-primary" onclick="openModal('modalSubirPista')">
                    📤 Subir Nueva Pista
                </button>
                <% } %>
            </div>

            <% if (pistas.Count == 0) { %>
            <div class="sl-card" style="text-align: center; padding: 40px;">
                <span style="font-size: 2.5rem; display: block; margin-bottom: 12px;">🎧</span>
                <h4 style="color: #fff; margin: 0 0 8px 0;">Aún no hay pistas subidas para esta canción</h4>
                <p style="color: var(--sl-text-muted); font-size: 0.9rem;">
                    <%= isAdmin ? "Como administrador, puedes subir pistas en formato WAV, MP3, FLAC o M4A." : "El administrador añadirá pronto las pistas de audio para estudiar." %>
                </p>
            </div>
            <% } else { %>
            <div class="sl-table-wrap">
                <table class="sl-table">
                    <thead>
                        <tr>
                            <th>Nombre de Pista</th>
                            <th>Tipo / Formato</th>
                            <th>Tamaño</th>
                            <th>Subido por</th>
                            <th>Fecha</th>
                            <th>Reproducir</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% foreach (var pista in pistas) { %>
                        <tr>
                            <td>
                                <strong><%= pista.Nombre %></strong>
                                <% if (!string.IsNullOrEmpty(pista.Descripcion)) { %>
                                <small style="display: block; color: var(--sl-text-muted);"><%= pista.Descripcion %></small>
                                <% } %>
                            </td>
                            <td><span class="sl-badge sl-badge-grabacion"><%= pista.Extension.Replace(".", "").ToUpper() %></span></td>
                            <td><%= pista.TamanoFormateado %></td>
                            <td><%= pista.UsuarioNombre %></td>
                            <td><%= pista.FechaCreacion.ToString("dd/MM/yyyy") %></td>
                            <td style="min-width: 200px;">
                                <audio controls class="sl-audio-player" src="<%= ResolveUrl(pista.RutaArchivo) %>"></audio>
                            </td>
                            <td>
                                <a href="../Pistas/descargar.aspx?id=<%= pista.Id %>" class="sl-btn sl-btn-primary" style="padding: 6px 12px; font-size: 0.8rem;">
                                    ⬇ Descargar
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } %>
        </div>

        <!-- TAB 3: MATERIAL DE ESTUDIO -->
        <div id="tabEstudio" class="tab-content" style="display: none;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; color: #fff;">Documentos y Notas de Estudio</h3>
            </div>

            <% if (estudioList.Count == 0) { %>
            <div class="sl-card" style="text-align: center; padding: 40px;">
                <span style="font-size: 2.5rem; display: block; margin-bottom: 12px;">📚</span>
                <h4 style="color: #fff; margin: 0 0 8px 0;">No hay material registrado para esta canción</h4>
                <p style="color: var(--sl-text-muted); font-size: 0.9rem;">
                    Revisa el módulo general de <a href="../Contenido_estudio/estudio.aspx" style="color: var(--sl-accent-emerald);">Contenido de Estudio</a> para ver recursos compartidos.
                </p>
            </div>
            <% } else { %>
            <div class="sl-grid-3">
                <% foreach (var item in estudioList) { %>
                <div class="sl-card">
                    <div style="display: flex; justify-content: space-between; margin-bottom: 12px;">
                        <span class="sl-badge sl-badge-lista"><%= item.Tipo %></span>
                        <small style="color: var(--sl-text-dim);"><%= item.FechaCreacion.ToString("dd/MM/yyyy") %></small>
                    </div>
                    <h4 style="color: #fff; margin: 0 0 8px 0;"><%= item.Titulo %></h4>
                    <p style="color: var(--sl-text-muted); font-size: 0.88rem; margin-bottom: 16px;"><%= item.Descripcion %></p>
                    
                    <% if (item.RutaOUrl.StartsWith("http", StringComparison.OrdinalIgnoreCase)) { %>
                    <a href="<%= item.RutaOUrl %>" target="_blank" class="sl-btn sl-btn-secondary" style="width: 100%;">🔗 Abrir Enlace &rarr;</a>
                    <% } else { %>
                    <a href="<%= ResolveUrl(item.RutaOUrl) %>" download class="sl-btn sl-btn-primary" style="width: 100%;">⬇ Descargar Archivo</a>
                    <% } %>
                </div>
                <% } %>
            </div>
            <% } %>
        </div>
    </main>

    <!-- Modal Subir Pista (Admin) -->
    <div id="modalSubirPista" class="sl-modal-overlay">
        <div class="sl-modal">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; font-size: 1.3rem; color: #fff;">Subir Pista para <%= cancion.Titulo %></h3>
                <button type="button" style="background: none; border: none; color: #aaa; font-size: 1.5rem;" onclick="closeModal('modalSubirPista')">&times;</button>
            </div>
            <form method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="subir_pista" />
                <div class="sl-form-group">
                    <label>Nombre de la Pista / Stem</label>
                    <input type="text" name="pista_nombre" class="sl-input" placeholder="Ej: Guitarra Principal, Guía de Voz, Metrónomo..." required />
                </div>
                <div class="sl-form-group">
                    <label>Archivo de Audio (WAV, MP3, FLAC, M4A)</label>
                    <input type="file" name="archivo" class="sl-input" accept=".wav,.mp3,.flac,.m4a,.ogg,.aac" required />
                </div>
                <div class="sl-form-group">
                    <label>Descripción Opcional</label>
                    <textarea name="pista_descripcion" class="sl-textarea" rows="2" placeholder="Ej: Grabación en ensayo del 25 de agosto, toma 2"></textarea>
                </div>
                <div style="display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px;">
                    <button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalSubirPista')">Cancelar</button>
                    <button type="submit" class="sl-btn sl-btn-primary">📤 Subir Pista</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openModal(id) { document.getElementById(id).classList.add('active'); }
        function closeModal(id) { document.getElementById(id).classList.remove('active'); }

        function showTab(tabId, btnId) {
            document.querySelectorAll('.tab-content').forEach(el => el.style.display = 'none');
            document.querySelectorAll('.sl-nav-link').forEach(el => el.classList.remove('active'));
            document.getElementById(tabId).style.display = 'block';
            document.getElementById(btnId).classList.add('active');
        }
    </script>
</body>
</html>

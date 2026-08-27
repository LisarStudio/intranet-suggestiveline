<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="SuggestiveLine" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
    protected List<CronogramaModel> eventosList;
    protected bool isAdmin;
    protected int currentUserId;
    protected string currentUserName;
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

        // Crear Evento (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "crear_evento")
        {
            string tipo = (Request.Form["tipo_evento"] ?? "Ensayo").Trim();
            string titulo = (Request.Form["titulo"] ?? "").Trim();
            string fecha = (Request.Form["fecha"] ?? "").Trim();
            string hora = (Request.Form["hora"] ?? "").Trim();
            string lugar = (Request.Form["lugar"] ?? "").Trim();
            string descripcion = (Request.Form["descripcion"] ?? "").Trim();

            if (!string.IsNullOrEmpty(titulo) && !string.IsNullOrEmpty(fecha))
            {
                CronogramaModel ev = new CronogramaModel
                {
                    TipoEvento = tipo,
                    Titulo = titulo,
                    Fecha = fecha,
                    Hora = hora,
                    Lugar = lugar,
                    Descripcion = descripcion,
                    UsuarioCreadorId = currentUserId,
                    UsuarioCreadorNombre = currentUserName
                };
                SuggestiveDb.AddCronograma(ev);
                feedbackMessage = "¡Fecha agregada correctamente al cronograma!";
            }
        }

        // Eliminar Evento (Admin)
        if (IsPostBack && isAdmin && Request.Form["action"] == "eliminar_evento")
        {
            int evId = 0;
            int.TryParse(Request.Form["evento_id"], out evId);
            if (evId > 0)
            {
                SuggestiveDb.DeleteCronograma(evId);
                feedbackMessage = "Evento eliminado del cronograma.";
            }
        }

        eventosList = SuggestiveDb.GetCronograma();
    }
</script>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Cronograma de Banda | Suggestive Line</title>
    <link rel="stylesheet" href="../assets/css/rjc-base.css" />
    <link rel="stylesheet" href="../assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
    <%= HeaderHelper.RenderHeader("cronograma") %>

    <main class="sl-container">
        <div class="sl-page-header">
            <div>
                <h1 class="sl-title">📅 Cronograma de Banda</h1>
                <p class="sl-subtitle">Próximos ensayos, fechas de conciertos, sesiones de estudio y reuniones de Suggestive Line.</p>
            </div>
            <% if (isAdmin) { %>
            <button type="button" class="sl-btn sl-btn-primary" onclick="openModal('modalNuevoEvento')">
                ➕ Agendar Evento / Fecha
            </button>
            <% } %>
        </div>

        <% if (!string.IsNullOrEmpty(feedbackMessage)) { %>
        <div style="background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); color: #34d399; padding: 12px 18px; border-radius: 8px; margin-bottom: 24px;">
            ✔ <%= feedbackMessage %>
        </div>
        <% } %>

        <% if (eventosList.Count == 0) { %>
        <div class="sl-card" style="text-align: center; padding: 50px 20px;">
            <span style="font-size: 3rem; display: block; margin-bottom: 12px;">🗓</span>
            <h3 style="color: #fff; margin: 0 0 8px 0;">No hay eventos agendados</h3>
            <p style="color: var(--sl-text-muted);">
                <%= isAdmin ? "Como administrador, puedes programar nuevos ensayos o conciertos." : "El cronograma de ensayos se actualizará en breve." %>
            </p>
        </div>
        <% } else { %>
        <div style="max-width: 900px; margin: 0 auto;">
            <% foreach (var ev in eventosList) { 
                string badgeClass = "sl-badge-ensayo";
                if (ev.TipoEvento.ToLower().Contains("show") || ev.TipoEvento.ToLower().Contains("concierto")) badgeClass = "sl-badge-lista";
                if (ev.TipoEvento.ToLower().Contains("grab")) badgeClass = "sl-badge-grabacion";

                DateTime dParsed;
                string fechaBonita = ev.Fecha;
                if (DateTime.TryParse(ev.Fecha, out dParsed))
                    fechaBonita = dParsed.ToString("dd 'de' MMMM, yyyy");
            %>
            <div class="sl-timeline-card">
                <div class="sl-card">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; flex-wrap: wrap; gap: 12px; margin-bottom: 12px;">
                        <div>
                            <span class="sl-badge <%= badgeClass %>" style="margin-bottom: 6px;"><%= ev.TipoEvento %></span>
                            <h3 style="color: #fff; font-size: 1.3rem; font-weight: 700; margin: 4px 0 0 0;"><%= ev.Titulo %></h3>
                        </div>
                        <div style="text-align: right; background: rgba(0,0,0,0.3); padding: 8px 14px; border-radius: 8px; border: 1px solid var(--sl-border);">
                            <strong style="color: var(--sl-accent-emerald); font-size: 1rem; display: block;">📆 <%= fechaBonita %></strong>
                            <% if (!string.IsNullOrEmpty(ev.Hora)) { %>
                            <span style="color: var(--sl-text-muted); font-size: 0.85rem;">⏰ <%= ev.Hora %></span>
                            <% } %>
                        </div>
                    </div>

                    <% if (!string.IsNullOrEmpty(ev.Lugar)) { %>
                    <div style="margin-bottom: 10px; color: var(--sl-accent-cyan); font-weight: 600; font-size: 0.9rem;">
                        📍 <%= ev.Lugar %>
                    </div>
                    <% } %>

                    <p style="color: var(--sl-text-muted); font-size: 0.92rem; line-height: 1.5; margin-bottom: 16px;">
                        <%= string.IsNullOrEmpty(ev.Descripcion) ? "Sin detalles adicionales." : ev.Descripcion %>
                    </p>

                    <div style="display: flex; justify-content: space-between; align-items: center; pt-3; border-top: 1px solid rgba(255,255,255,0.05); font-size: 0.8rem; color: var(--sl-text-dim);">
                        <span>Agendado por: <%= ev.UsuarioCreadorNombre %></span>
                        <% if (isAdmin) { %>
                        <form method="post" onsubmit="return confirm('¿Eliminar este evento del cronograma?');" style="margin: 0;">
                            <input type="hidden" name="action" value="eliminar_evento" />
                            <input type="hidden" name="evento_id" value="<%= ev.Id %>" />
                            <button type="submit" class="sl-btn sl-btn-danger" style="padding: 4px 10px; font-size: 0.78rem;">🗑 Eliminar</button>
                        </form>
                        <% } %>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>
    </main>

    <!-- Modal Nuevo Evento (Admin) -->
    <div id="modalNuevoEvento" class="sl-modal-overlay">
        <div class="sl-modal">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 style="margin: 0; font-size: 1.3rem; color: #fff;">Agendar Nuevo Evento / Ensayo</h3>
                <button type="button" style="background: none; border: none; color: #aaa; font-size: 1.5rem;" onclick="closeModal('modalNuevoEvento')">&times;</button>
            </div>
            <form method="post">
                <input type="hidden" name="action" value="crear_evento" />
                <div class="sl-form-group">
                    <label>Tipo de Evento</label>
                    <select name="tipo_evento" class="sl-select">
                        <option value="Ensayo">Ensayo</option>
                        <option value="Show / Concierto">Show / Concierto</option>
                        <option value="Grabación">Sesión de Grabación</option>
                        <option value="Reunión">Reunión de Banda</option>
                        <option value="Otro">Otro</option>
                    </select>
                </div>
                <div class="sl-form-group">
                    <label>Título del Evento</label>
                    <input type="text" name="titulo" class="sl-input" placeholder="Ej: Ensayo General, Concierto en Vivo..." required />
                </div>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px;">
                    <div class="sl-form-group">
                        <label>Fecha</label>
                        <input type="date" name="fecha" class="sl-input" required />
                    </div>
                    <div class="sl-form-group">
                        <label>Hora (Ej: 19:00 hrs)</label>
                        <input type="text" name="hora" class="sl-input" placeholder="Ej: 19:00 - 22:00" />
                    </div>
                </div>
                <div class="sl-form-group">
                    <label>Lugar / Sala de Ensayo</label>
                    <input type="text" name="lugar" class="sl-input" placeholder="Ej: Estudio Studio Line, Sala 3" />
                </div>
                <div class="sl-form-group">
                    <label>Notas / Requerimientos</label>
                    <textarea name="descripcion" class="sl-textarea" rows="3" placeholder="Repertorio a revisar, equipos a llevar..."></textarea>
                </div>
                <div style="display: flex; justify-content: flex-end; gap: 12px; margin-top: 24px;">
                    <button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalNuevoEvento')">Cancelar</button>
                    <button type="submit" class="sl-btn sl-btn-primary">Guardar en Cronograma</button>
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

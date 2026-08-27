const http = require('http');
const fs = require('fs');
const path = require('path');
const url = require('url');
const querystring = require('querystring');

const PORT = 3000;
const ROOT_DIR = path.join(__dirname);

// In-Memory Data Store with default Suggestive Line content
let currentSession = {
    isAuthenticated: true,
    user: { id: 1, name: 'Peter Pareja', role: 'ADMIN', email: 'peter@suggestiveline.com' }
};

let songs = [
    { id: 1, title: 'Hold Me Close in the Hurricane', state: 'En Ensayo', bpm: 124, key: 'Am', desc: 'Tema principal del nuevo álbum de Suggestive Line.' },
    { id: 2, title: 'The Samsara Experiment', state: 'Lista', bpm: 118, key: 'Em', desc: 'Sencillo promocional con sintetizadores y guitarras rítmicas (Idea 3.2.0).' },
    { id: 3, title: 'Angel of Death', state: 'Grabación', bpm: 130, key: 'C#m', desc: 'Pista intensa con percusión y armonías de voz.' }
];

let memberProgress = {
    1: [
        { id: 1, name: 'Peter Pareja (TÚ)', progress: 80, isMe: true },
        { id: 2, name: 'Carlos Bass (Integrante 2)', progress: 60, isMe: false },
        { id: 3, name: 'Maria Drums (Integrante 3)', progress: 100, isMe: false }
    ],
    2: [
        { id: 1, name: 'Peter Pareja (TÚ)', progress: 90, isMe: true },
        { id: 2, name: 'Carlos Bass (Integrante 2)', progress: 85, isMe: false },
        { id: 3, name: 'Maria Drums (Integrante 3)', progress: 95, isMe: false }
    ],
    3: [
        { id: 1, name: 'Peter Pareja (TÚ)', progress: 75, isMe: true },
        { id: 2, name: 'Carlos Bass (Integrante 2)', progress: 70, isMe: false },
        { id: 3, name: 'Maria Drums (Integrante 3)', progress: 85, isMe: false }
    ]
};

let tracks = [
    // Song 1: Hold Me Close in the Hurricane (stems extracted from halo voz (Cover) Stems (2).zip)
    { id: 1, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '0 Lead Vocals (Voz Principal)', fileName: '0 Lead Vocals.mp3', relPath: '/uploads/pistas/1/0 Lead Vocals.mp3', ext: 'MP3', size: '2.4 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de Voz Principal en alta resolución.' },
    { id: 2, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '1 Backing Vocals (Coros & Armonías)', fileName: '1 Backing Vocals.mp3', relPath: '/uploads/pistas/1/1 Backing Vocals.mp3', ext: 'MP3', size: '1.8 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de voces secundarias y arreglos.' },
    { id: 3, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '2 Drums (Batería & Percusión)', fileName: '2 Drums.mp3', relPath: '/uploads/pistas/1/2 Drums.mp3', ext: 'MP3', size: '4.3 MB', uploader: 'Maria Drums', date: '26/08/2026', desc: 'Stem de Batería completa.' },
    { id: 4, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '3 Bass (Línea de Bajo)', fileName: '3 Bass.mp3', relPath: '/uploads/pistas/1/3 Bass.mp3', ext: 'MP3', size: '2.8 MB', uploader: 'Carlos Bass', date: '26/08/2026', desc: 'Stem de Bajo eléctrico grabado directo.' },
    { id: 5, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '4 Guitar (Guitarras Rítmicas & Lead)', fileName: '4 Guitar.mp3', relPath: '/uploads/pistas/1/4 Guitar.mp3', ext: 'MP3', size: '4.2 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de guitarras principales.' },
    { id: 6, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '5 Synth (Sintetizadores & Arpegios)', fileName: '5 Synth.mp3', relPath: '/uploads/pistas/1/5 Synth.mp3', ext: 'MP3', size: '3.4 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de teclados y sintetizadores.' },
    { id: 7, songId: 1, songTitle: 'Hold Me Close in the Hurricane', name: '6 Other (Efectos & Secuencias)', fileName: '6 Other.mp3', relPath: '/uploads/pistas/1/6 Other.mp3', ext: 'MP3', size: '1.4 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Pistas de apoyo y secuencias secundarias.' },

    // Song 2: The Samsara Experiment (extracted from idea 3.2.0 2.zip)
    { id: 8, songId: 2, songTitle: 'The Samsara Experiment', name: 'Idea Demo Principal 3.2.0', fileName: 'idea 3.2.0 2.mp3', relPath: '/uploads/pistas/2/idea 3.2.0 2.mp3', ext: 'MP3', size: '3.9 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Maqueta y guía principal para The Samsara Experiment.' },

    // Song 3: Angel of Death (extracted from Angel of the death voz 4 Stems.zip)
    { id: 9, songId: 3, songTitle: 'Angel of Death', name: '0 Lead Vocals (Voz 4)', fileName: '0 Lead Vocals.mp3', relPath: '/uploads/pistas/3/0 Lead Vocals.mp3', ext: 'MP3', size: '3.5 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de Voz Lead para Angel of Death.' },
    { id: 10, songId: 3, songTitle: 'Angel of Death', name: '1 Backing Vocals (Armonías)', fileName: '1 Backing Vocals.mp3', relPath: '/uploads/pistas/3/1 Backing Vocals.mp3', ext: 'MP3', size: '2.0 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de voces secundarias y coros.' },
    { id: 11, songId: 3, songTitle: 'Angel of Death', name: '2 Drums (Batería Densa)', fileName: '2 Drums.mp3', relPath: '/uploads/pistas/3/2 Drums.mp3', ext: 'MP3', size: '5.2 MB', uploader: 'Maria Drums', date: '26/08/2026', desc: 'Stem de batería intensa y cortes de ritmo.' },
    { id: 12, songId: 3, songTitle: 'Angel of Death', name: '3 Bass (Bajo Distorsionado)', fileName: '3 Bass.mp3', relPath: '/uploads/pistas/3/3 Bass.mp3', ext: 'MP3', size: '3.6 MB', uploader: 'Carlos Bass', date: '26/08/2026', desc: 'Stem de bajo distorsionado.' },
    { id: 13, songId: 3, songTitle: 'Angel of Death', name: '4 Guitar (Guitarras Heavy)', fileName: '4 Guitar.mp3', relPath: '/uploads/pistas/3/4 Guitar.mp3', ext: 'MP3', size: '2.9 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de riffing de guitarras rítmicas.' },
    { id: 14, songId: 3, songTitle: 'Angel of Death', name: '5 Synth (Teclados Ambientales)', fileName: '5 Synth.mp3', relPath: '/uploads/pistas/3/5 Synth.mp3', ext: 'MP3', size: '4.3 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de sintetizadores oscuros.' },
    { id: 15, songId: 3, songTitle: 'Angel of Death', name: '6 Other (Ambientes & SFX)', fileName: '6 Other.mp3', relPath: '/uploads/pistas/3/6 Other.mp3', ext: 'MP3', size: '4.3 MB', uploader: 'Peter Pareja', date: '26/08/2026', desc: 'Stem de efectos y percusiones secundarias.' }
];

let studyMaterials = [
    { id: 1, songId: 1, songTitle: 'Hold Me Close in the Hurricane', title: 'Cifrado Armónico Completo (PDF)', type: 'DOCUMENTO', url: '#', desc: 'Estructura de verso, coro y puente en cifrado americano.', date: '22/08/2026' },
    { id: 2, songId: 1, songTitle: 'Hold Me Close in the Hurricane', title: 'Guía de Percusión y Fill Off-Beat', type: 'NOTA', url: '#', desc: 'Acentuación en tiempo 3 y corte antes del solo.', date: '23/08/2026' },
    { id: 3, songId: 2, songTitle: 'The Samsara Experiment', title: 'Estructura Rítmica & Arpegios', type: 'DOCUMENTO', url: '#', desc: 'Guía de arpegios para sintetizador y guitarra.', date: '25/08/2026' },
    { id: 4, songId: 3, songTitle: 'Angel of Death', title: 'Cifrado & Letra Oficial (PDF)', type: 'DOCUMENTO', url: '#', desc: 'Partitura y cifrado de guitarras.', date: '26/08/2026' }
];

let schedule = [
    { id: 1, type: 'Ensayo', title: 'Ensayo General - Repertorio Nuevo', date: '2026-08-28', time: '19:00 - 22:00', location: 'Estudio Studio Line', desc: 'Repasar Hold Me Close in the Hurricane, The Samsara Experiment y Angel of Death.', creator: 'Peter Pareja' },
    { id: 2, type: 'Show / Concierto', title: 'Concierto en Vivo - Club Rock', date: '2026-09-05', time: '21:30 hrs', location: 'Club Rock Santiago', desc: 'Presentación estelar de Suggestive Line en vivo.', creator: 'Peter Pareja' },
    { id: 3, type: 'Grabación', title: 'Sesión de Grabación de Guitarras', date: '2026-09-12', time: '15:00 hrs', location: 'Estudio Principal', desc: 'Grabación de tomas definitivas de guitarras rítmicas y solos.', creator: 'Peter Pareja' }
];

function calcAvg(songId) {
    const list = memberProgress[songId] || [];
    if (list.length === 0) return 0;
    const sum = list.reduce((acc, curr) => acc + curr.progress, 0);
    return (sum / list.length).toFixed(1);
}

function renderHeader(active) {
    const isAdmin = currentSession.user.role === 'ADMIN';
    return `
    <header class="sl-header">
      <div class="container-fluid d-flex align-items-center justify-content-between" style="height: 80px; padding: 0 28px; display:flex; justify-content:space-between; align-items:center;">
        <div style="display:flex; align-items:center; gap:28px;">
          <a class="sl-brand-logo" href="/Canciones/canciones.aspx" style="display:flex; align-items:center; gap:12px;">
            <img src="/assets/img/logo_transparent.png" alt="Suggestive Line" style="height: 42px; filter: drop-shadow(0 0 10px rgba(16, 185, 129, 0.4));" />
          </a>
          <nav style="display:flex; gap:10px;">
            <a class="sl-nav-link ${active==='canciones'?'active':''}" href="/Canciones/canciones.aspx">🎵 Canciones</a>
            <a class="sl-nav-link ${active==='pistas'?'active':''}" href="/Pistas/pistas.aspx">🎧 Drive Pistas</a>
            <a class="sl-nav-link ${active==='estudio'?'active':''}" href="/Contenido_estudio/estudio.aspx">📚 Estudiar</a>
            <a class="sl-nav-link ${active==='cronograma'?'active':''}" href="/Cronograma_banda/cronograma.aspx">📅 Cronograma</a>
          </nav>
        </div>
        <div style="display:flex; align-items:center; gap:16px;">
          <div style="text-align:right;">
            <strong style="color:#fff; font-size: 0.9rem; display:block;">${currentSession.user.name}</strong>
            <span class="sl-badge ${isAdmin?'sl-badge-grabacion':'sl-badge-lista'}" style="font-size: 0.65rem; padding: 2px 8px;">
              ${isAdmin ? 'ADMINISTRADOR BANDA' : 'INTEGRANTE BANDA'}
            </span>
          </div>
          <a href="/login?switch=1" class="sl-btn sl-btn-secondary" style="padding: 6px 12px; font-size: 0.8rem;">
            🔄 Cambiar Rol (${currentSession.user.role})
          </a>
        </div>
      </div>
    </header>`;
}

function getHTMLPage(title, activeNav, bodyContent) {
    return `<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${title} | Suggestive Line Intranet</title>
  <link rel="stylesheet" href="/assets/css/rjc-base.css" />
  <link rel="stylesheet" href="/assets/css/suggestive-line.css" />
</head>
<body class="sl-body">
  ${renderHeader(activeNav)}
  <main class="sl-container">
    ${bodyContent}
  </main>
  <script>
    function openModal(id) { document.getElementById(id).classList.add('active'); }
    function closeModal(id) { document.getElementById(id).classList.remove('active'); }
  </script>
</body>
</html>`;
}

const server = http.createServer((req, res) => {
    const parsedUrl = url.parse(req.url, true);
    const pathname = parsedUrl.pathname;

    // Static Assets & Audio Files serving
    if (pathname.startsWith('/assets/') || pathname.startsWith('/uploads/')) {
        const filePath = path.join(ROOT_DIR, pathname);
        if (fs.existsSync(filePath)) {
            let contentType = 'application/octet-stream';
            if (filePath.endsWith('.css')) contentType = 'text/css';
            if (filePath.endsWith('.js')) contentType = 'application/javascript';
            if (filePath.endsWith('.png')) contentType = 'image/png';
            if (filePath.endsWith('.jpg') || filePath.endsWith('.jpeg')) contentType = 'image/jpeg';
            if (filePath.endsWith('.mp3')) contentType = 'audio/mpeg';
            if (filePath.endsWith('.wav')) contentType = 'audio/wav';
            if (filePath.endsWith('.flac')) contentType = 'audio/flac';
            if (filePath.endsWith('.m4a')) contentType = 'audio/mp4';
            
            res.writeHead(200, { 
                'Content-Type': contentType,
                'Content-Length': fs.statSync(filePath).size
            });
            return fs.createReadStream(filePath).pipe(res);
        }
    }

    // Handle Login or Switch Role
    if (pathname === '/login' || pathname === '/' || pathname === '/Prueba_login.aspx') {
        if (parsedUrl.query.switch) {
            if (currentSession.user.role === 'ADMIN') {
                currentSession.user = { id: 2, name: 'Carlos Bass (Integrante 2)', role: 'INTEGRANTE', email: 'integrante2@suggestiveline.com' };
            } else {
                currentSession.user = { id: 1, name: 'Peter Pareja', role: 'ADMIN', email: 'peter@suggestiveline.com' };
            }
            res.writeHead(302, { 'Location': '/Canciones/canciones.aspx' });
            return res.end();
        }

        const loginHTML = `<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <title>Suggestive Line | Intranet Privada</title>
  <link rel="stylesheet" href="/assets/css/rjc-base.css" />
  <link rel="stylesheet" href="/assets/css/suggestive-line.css" />
</head>
<body class="sl-body" style="display:grid; place-items:center; min-height:100vh; padding:20px;">
  <div class="sl-modal" style="max-width:480px; width:100%; text-align:center;">
    <div style="margin-bottom:28px;">
      <img src="/assets/img/logo_transparent.png" alt="Suggestive Line" style="height:70px; margin-bottom:16px; filter: drop-shadow(0 0 15px rgba(16, 185, 129, 0.5));" />
      <h2 style="color:#fff; margin:0 0 6px 0;">Intranet Privada de la Banda</h2>
      <p style="color:var(--sl-text-muted); font-size:0.9rem;">Accede como Administrador o Integrante para revisar canciones, pistas y ensayos.</p>
    </div>

    <div style="display:flex; flex-direction:column; gap:16px;">
      <a href="/login?switch=admin" class="sl-btn sl-btn-primary" style="padding:14px; font-size:1rem;">
        👤 Ingresar como Administrador (Peter Pareja)
      </a>
      <a href="/login?switch=member" class="sl-btn sl-btn-secondary" style="padding:14px; font-size:1rem;">
        🎸 Ingresar como Integrante (Carlos Bass)
      </a>
    </div>

    <div style="margin-top:28px; padding-top:16px; border-top:1px solid var(--sl-border); text-align:center; color:var(--sl-text-dim); font-size:0.8rem;">
      Plataforma oficial de desarrollo e investigación para Suggestive Line • 2026
    </div>
  </div>
</body>
</html>`;
        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(loginHTML);
    }

    // POST Actions
    if (req.method === 'POST') {
        let body = '';
        req.on('data', chunk => body += chunk.toString());
        req.on('end', () => {
            const formData = querystring.parse(body);

            // POST: Update Progress
            if (formData.action === 'update_progress') {
                const songId = parseInt(formData.song_id);
                const userId = parseInt(formData.user_id);
                const newProg = parseInt(formData.progress_val);
                if (memberProgress[songId]) {
                    const item = memberProgress[songId].find(x => x.id === userId);
                    if (item) item.progress = newProg;
                }
                res.writeHead(302, { 'Location': `/Canciones/ver.aspx?id=${songId}` });
                return res.end();
            }

            // POST: Add Song
            if (formData.action === 'add_song' && currentSession.user.role === 'ADMIN') {
                const newId = songs.length + 1;
                songs.push({
                    id: newId,
                    title: formData.title || 'Nueva Canción',
                    state: formData.state || 'En Ensayo',
                    bpm: parseInt(formData.bpm) || 120,
                    key: formData.key || 'Am',
                    desc: formData.desc || ''
                });
                memberProgress[newId] = [
                    { id: 1, name: 'Peter Pareja (TÚ)', progress: 0, isMe: true },
                    { id: 2, name: 'Carlos Bass (Integrante 2)', progress: 0, isMe: false },
                    { id: 3, name: 'Maria Drums (Integrante 3)', progress: 0, isMe: false }
                ];
                res.writeHead(302, { 'Location': '/Canciones/canciones.aspx' });
                return res.end();
            }

            // POST: Add Track
            if (formData.action === 'add_track' && currentSession.user.role === 'ADMIN') {
                const songId = parseInt(formData.song_id);
                const song = songs.find(x => x.id === songId);
                tracks.unshift({
                    id: tracks.length + 1,
                    songId: songId,
                    songTitle: song ? song.title : 'General',
                    name: formData.name || 'Pista de Ensayo',
                    fileName: 'audio_track.mp3',
                    relPath: '/uploads/pistas/1/0 Lead Vocals.mp3',
                    ext: 'MP3',
                    size: '12.5 MB',
                    uploader: currentSession.user.name,
                    date: new Date().toLocaleDateString('es-CL'),
                    desc: formData.desc || ''
                });
                res.writeHead(302, { 'Location': `/Pistas/pistas.aspx` });
                return res.end();
            }

            // POST: Add Event
            if (formData.action === 'add_event' && currentSession.user.role === 'ADMIN') {
                schedule.push({
                    id: schedule.length + 1,
                    type: formData.type || 'Ensayo',
                    title: formData.title || 'Ensayo de Banda',
                    date: formData.date || '2026-09-01',
                    time: formData.time || '19:00',
                    location: formData.location || 'Sala de Ensayo',
                    desc: formData.desc || '',
                    creator: currentSession.user.name
                });
                res.writeHead(302, { 'Location': '/Cronograma_banda/cronograma.aspx' });
                return res.end();
            }
        });
        return;
    }

    // PAGE: Canciones
    if (pathname.includes('/Canciones/canciones.aspx') || pathname === '/canciones') {
        const isAdmin = currentSession.user.role === 'ADMIN';
        const cardsHTML = songs.map(s => {
            const avg = calcAvg(s.id);
            let badgeClass = 'sl-badge-ensayo';
            if (s.state.includes('Lista')) badgeClass = 'sl-badge-lista';
            if (s.state.includes('Grab')) badgeClass = 'sl-badge-grabacion';

            return `
            <div class="sl-card" style="display:flex; flex-direction:column; justify-content:space-between;">
              <div>
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                  <span class="sl-badge ${badgeClass}">${s.state}</span>
                  <span style="color:var(--sl-text-dim); font-size:0.8rem; font-weight:600;">${s.bpm} BPM • ${s.key}</span>
                </div>
                <h3 style="font-size:1.25rem; font-weight:700; color:#fff; margin:0 0 8px 0;">${s.title}</h3>
                <p style="color:var(--sl-text-muted); font-size:0.88rem; line-height:1.4; margin-bottom:16px;">${s.desc}</p>
              </div>
              <div>
                <div class="sl-progress-wrapper">
                  <div class="sl-progress-header">
                    <span>Progreso General Banda</span>
                    <span style="color:var(--sl-accent-emerald); font-weight:800;">${avg}%</span>
                  </div>
                  <div class="sl-progress-track">
                    <div class="sl-progress-bar" style="width:${avg}%;"></div>
                  </div>
                </div>
                <a href="/Canciones/ver.aspx?id=${s.id}" class="sl-btn sl-btn-secondary" style="width:100%; margin-top:12px;">
                  🔍 Ver Ficha & Stems Audio &rarr;
                </a>
              </div>
            </div>`;
        }).join('');

        const content = `
        <div class="sl-page-header">
          <div>
            <h1 class="sl-title">Repertorio de Canciones</h1>
            <p class="sl-subtitle">Progreso de ensayo, pistas de audio y material de estudio por tema.</p>
          </div>
          ${isAdmin ? `<button class="sl-btn sl-btn-primary" onclick="openModal('modalSong')">➕ Agregar Canción</button>` : ''}
        </div>
        <div class="sl-grid-3">${cardsHTML}</div>

        <!-- Modal Song -->
        <div id="modalSong" class="sl-modal-overlay">
          <div class="sl-modal">
            <h3 style="color:#fff; margin-top:0;">Agregar Nueva Canción</h3>
            <form method="post">
              <input type="hidden" name="action" value="add_song" />
              <div class="sl-form-group"><label>Título</label><input type="text" name="title" class="sl-input" required /></div>
              <div class="sl-form-group"><label>Estado</label><select name="state" class="sl-select"><option>En Ensayo</option><option>Lista</option><option>Grabación</option></select></div>
              <div class="sl-form-group"><label>BPM</label><input type="number" name="bpm" value="120" class="sl-input" /></div>
              <div class="sl-form-group"><label>Tonalidad</label><input type="text" name="key" value="Am" class="sl-input" /></div>
              <div class="sl-form-group"><label>Descripción</label><textarea name="desc" class="sl-textarea"></textarea></div>
              <div style="display:flex; justify-content:flex-end; gap:10px;"><button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalSong')">Cancelar</button><button type="submit" class="sl-btn sl-btn-primary">Guardar</button></div>
            </form>
          </div>
        </div>`;

        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(getHTMLPage('Canciones', 'canciones', content));
    }

    // PAGE: Ficha Canción
    if (pathname.includes('/Canciones/ver.aspx')) {
        const songId = parseInt(parsedUrl.query.id) || 1;
        const song = songs.find(x => x.id === songId) || songs[0];
        const avg = calcAvg(song.id);
        const members = memberProgress[song.id] || [];
        const songTracks = tracks.filter(t => t.songId === song.id);

        const memberRows = members.map(m => `
        <div style="margin-bottom:20px; padding-bottom:16px; border-bottom:1px solid rgba(255,255,255,0.05);">
          <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:6px;">
            <strong style="color:#fff;">${m.name}</strong>
            <span style="color:var(--sl-accent-cyan); font-weight:700; font-size:1.1rem;">${m.progress}%</span>
          </div>
          <div class="sl-progress-track">
            <div class="sl-progress-bar" style="width:${m.progress}%;"></div>
          </div>
          ${(m.isMe || currentSession.user.role === 'ADMIN') ? `
          <form method="post" style="margin-top:10px; display:flex; align-items:center; gap:12px;">
            <input type="hidden" name="action" value="update_progress" />
            <input type="hidden" name="song_id" value="${song.id}" />
            <input type="hidden" name="user_id" value="${m.id}" />
            <input type="range" name="progress_val" min="0" max="100" value="${m.progress}" class="sl-progress-slider" oninput="this.nextElementSibling.innerText = this.value + '%'" />
            <span style="color:var(--sl-accent-emerald); font-weight:700; width:45px;">${m.progress}%</span>
            <button type="submit" class="sl-btn sl-btn-secondary" style="padding:4px 12px; font-size:0.8rem;">Guardar</button>
          </form>` : ''}
        </div>`).join('');

        const tracksRows = songTracks.map(t => `
        <tr>
          <td><strong>${t.name}</strong><br/><small style="color:var(--sl-text-muted);">${t.desc}</small></td>
          <td><span class="sl-badge sl-badge-grabacion">${t.ext}</span></td>
          <td>${t.size}</td>
          <td>
            <audio controls style="height:36px; outline:none;" src="${t.relPath}"></audio>
          </td>
          <td>
            <a href="${t.relPath}" download class="sl-btn sl-btn-primary" style="padding:6px 12px; font-size:0.8rem;">⬇ Descargar</a>
          </td>
        </tr>`).join('');

        const content = `
        <div style="margin-bottom:16px;"><a href="/Canciones/canciones.aspx" style="color:var(--sl-text-muted);">&larr; Volver a canciones</a></div>
        <div class="sl-card" style="margin-bottom:28px;">
          <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:16px;">
            <div>
              <span class="sl-badge sl-badge-ensayo">${song.state}</span>
              <h1 class="sl-title" style="margin-top:4px;">${song.title}</h1>
              <p class="sl-subtitle">${song.desc}</p>
            </div>
            <div style="display:flex; gap:16px; background:rgba(0,0,0,0.3); padding:12px 20px; border-radius:12px; border:1px solid var(--sl-border);">
              <div><span style="font-size:0.75rem; color:var(--sl-text-muted); display:block;">BPM</span><strong style="font-size:1.2rem; color:#fff;">${song.bpm}</strong></div>
              <div style="width:1px; background:var(--sl-border);"></div>
              <div><span style="font-size:0.75rem; color:var(--sl-text-muted); display:block;">Tonalidad</span><strong style="font-size:1.2rem; color:var(--sl-accent-cyan);">${song.key}</strong></div>
            </div>
          </div>

          <div class="sl-progress-wrapper" style="margin-top:24px; background:rgba(255,255,255,0.02); padding:20px; border-radius:12px; border:1px solid var(--sl-border);">
            <div class="sl-progress-header" style="font-size:1.1rem;">
              <span>PROGRESO GENERAL BANDA</span>
              <span style="color:var(--sl-accent-emerald); font-size:1.4rem; font-weight:800;">${avg}%</span>
            </div>
            <div class="sl-progress-track" style="height:16px;">
              <div class="sl-progress-bar" style="width:${avg}%;"></div>
            </div>
            <small style="color:var(--sl-text-dim); display:block; margin-top:8px;">* Calculado automáticamente como el promedio de dominio de los 3 integrantes.</small>
          </div>
        </div>

        <div class="sl-grid-2">
          <div class="sl-card">
            <h3 style="color:#fff; margin-top:0;">Progreso por Integrante</h3>
            ${memberRows}
          </div>

          <div class="sl-card">
            <h3 style="color:#fff; margin-top:0;">Stems & Audio (${songTracks.length})</h3>
            ${songTracks.length === 0 ? '<p style="color:var(--sl-text-muted);">No hay pistas subidas para esta canción.</p>' : `
            <table class="sl-table">
              <thead><tr><th>Pista / Stem</th><th>Formato</th><th>Tamaño</th><th>Reproducir</th><th>Acción</th></tr></thead>
              <tbody>${tracksRows}</tbody>
            </table>`}
          </div>
        </div>`;

        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(getHTMLPage(song.title, 'canciones', content));
    }

    // PAGE: Pistas Drive
    if (pathname.includes('/Pistas/pistas.aspx') || pathname === '/pistas') {
        const isAdmin = currentSession.user.role === 'ADMIN';
        const trackRows = tracks.map(t => `
        <tr>
          <td><strong style="color:var(--sl-accent-cyan);">${t.songTitle}</strong></td>
          <td><strong style="color:#fff;">${t.name}</strong><br/><small style="color:var(--sl-text-muted);">${t.desc}</small></td>
          <td><span class="sl-badge sl-badge-grabacion">${t.ext}</span></td>
          <td>${t.size}</td>
          <td>${t.date}</td>
          <td>${t.uploader}</td>
          <td><audio controls style="height:36px; outline:none;" src="${t.relPath}"></audio></td>
          <td><a href="${t.relPath}" download class="sl-btn sl-btn-primary" style="padding:6px 12px; font-size:0.8rem;">⬇ Descargar</a></td>
        </tr>`).join('');

        const songOptions = songs.map(s => `<option value="${s.id}">${s.title}</option>`).join('');

        const content = `
        <div class="sl-page-header">
          <div>
            <h1 class="sl-title">🎧 Drive Interno de Pistas (${tracks.length} Stems)</h1>
            <p class="sl-subtitle">Almacenamiento privado de maquetas, stems y pistas de audio de la banda.</p>
          </div>
          ${isAdmin ? `<button class="sl-btn sl-btn-primary" onclick="openModal('modalTrack')">📤 Subir Pista</button>` : ''}
        </div>

        <div class="sl-table-wrap">
          <table class="sl-table">
            <thead>
              <tr><th>Canción</th><th>Nombre de Pista / Stem</th><th>Formato</th><th>Tamaño</th><th>Fecha</th><th>Subido por</th><th>Reproductor</th><th>Acción</th></tr>
            </thead>
            <tbody>${trackRows}</tbody>
          </table>
        </div>

        <!-- Modal Track -->
        <div id="modalTrack" class="sl-modal-overlay">
          <div class="sl-modal">
            <h3 style="color:#fff; margin-top:0;">Subir Pista al Drive</h3>
            <form method="post">
              <input type="hidden" name="action" value="add_track" />
              <div class="sl-form-group"><label>Canción</label><select name="song_id" class="sl-select">${songOptions}</select></div>
              <div class="sl-form-group"><label>Nombre Pista</label><input type="text" name="name" class="sl-input" required /></div>
              <div class="sl-form-group"><label>Descripción</label><textarea name="desc" class="sl-textarea"></textarea></div>
              <div style="display:flex; justify-content:flex-end; gap:10px;"><button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalTrack')">Cancelar</button><button type="submit" class="sl-btn sl-btn-primary">Subir</button></div>
            </form>
          </div>
        </div>`;

        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(getHTMLPage('Drive de Pistas', 'pistas', content));
    }

    // PAGE: Contenido de Estudio
    if (pathname.includes('/Contenido_estudio/estudio.aspx') || pathname === '/estudio') {
        const matCards = studyMaterials.map(m => `
        <div class="sl-card" style="display:flex; flex-direction:column; justify-content:space-between;">
          <div>
            <div style="display:flex; justify-content:space-between; margin-bottom:12px;">
              <span class="sl-badge sl-badge-lista">${m.type}</span>
              <small style="color:var(--sl-text-dim);">${m.date}</small>
            </div>
            <h3 style="font-size:1.15rem; font-weight:700; color:#fff; margin:0 0 4px 0;">${m.title}</h3>
            <span style="color:var(--sl-accent-cyan); font-size:0.82rem; font-weight:600; display:block; margin-bottom:10px;">📌 ${m.songTitle}</span>
            <p style="color:var(--sl-text-muted); font-size:0.88rem;">${m.desc}</p>
          </div>
          <button class="sl-btn sl-btn-secondary" style="width:100%; margin-top:16px;" onclick="alert('Abriendo material: ${m.title}')">📖 Abrir Material</button>
        </div>`).join('');

        const content = `
        <div class="sl-page-header">
          <div>
            <h1 class="sl-title">📚 Contenido de Estudio</h1>
            <p class="sl-subtitle">Partituras, cifrados, guías de percusión y notas por tema.</p>
          </div>
        </div>
        <div class="sl-grid-3">${matCards}</div>`;

        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(getHTMLPage('Contenido de Estudio', 'estudio', content));
    }

    // PAGE: Cronograma
    if (pathname.includes('/Cronograma_banda/cronograma.aspx') || pathname === '/cronograma') {
        const isAdmin = currentSession.user.role === 'ADMIN';
        const eventCards = schedule.map(ev => `
        <div class="sl-timeline-card">
          <div class="sl-card">
            <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:12px; margin-bottom:12px;">
              <div>
                <span class="sl-badge sl-badge-ensayo" style="margin-bottom:6px;">${ev.type}</span>
                <h3 style="color:#fff; font-size:1.3rem; font-weight:700; margin:4px 0 0 0;">${ev.title}</h3>
              </div>
              <div style="text-align:right; background:rgba(0,0,0,0.3); padding:8px 14px; border-radius:8px; border:1px solid var(--sl-border);">
                <strong style="color:var(--sl-accent-emerald); font-size:1rem; display:block;">📆 ${ev.date}</strong>
                <span style="color:var(--sl-text-muted); font-size:0.85rem;">⏰ ${ev.time}</span>
              </div>
            </div>
            <div style="margin-bottom:10px; color:var(--sl-accent-cyan); font-weight:600; font-size:0.9rem;">📍 ${ev.location}</div>
            <p style="color:var(--sl-text-muted); font-size:0.92rem; line-height:1.5;">${ev.desc}</p>
          </div>
        </div>`).join('');

        const content = `
        <div class="sl-page-header">
          <div>
            <h1 class="sl-title">📅 Cronograma de Banda</h1>
            <p class="sl-subtitle">Próximos ensayos, shows en vivo y fechas de grabación.</p>
          </div>
          ${isAdmin ? `<button class="sl-btn sl-btn-primary" onclick="openModal('modalEvent')">➕ Agendar Evento</button>` : ''}
        </div>
        <div style="max-width:900px; margin:0 auto;">${eventCards}</div>

        <!-- Modal Event -->
        <div id="modalEvent" class="sl-modal-overlay">
          <div class="sl-modal">
            <h3 style="color:#fff; margin-top:0;">Agendar Nuevo Evento</h3>
            <form method="post">
              <input type="hidden" name="action" value="add_event" />
              <div class="sl-form-group"><label>Tipo</label><select name="type" class="sl-select"><option>Ensayo</option><option>Show / Concierto</option><option>Grabación</option></select></div>
              <div class="sl-form-group"><label>Título</label><input type="text" name="title" class="sl-input" required /></div>
              <div class="sl-form-group"><label>Fecha</label><input type="date" name="date" class="sl-input" required /></div>
              <div class="sl-form-group"><label>Hora</label><input type="text" name="time" value="19:00 - 22:00" class="sl-input" /></div>
              <div class="sl-form-group"><label>Lugar</label><input type="text" name="location" class="sl-input" /></div>
              <div class="sl-form-group"><label>Descripción</label><textarea name="desc" class="sl-textarea"></textarea></div>
              <div style="display:flex; justify-content:flex-end; gap:10px;"><button type="button" class="sl-btn sl-btn-secondary" onclick="closeModal('modalEvent')">Cancelar</button><button type="submit" class="sl-btn sl-btn-primary">Guardar</button></div>
            </form>
          </div>
        </div>`;

        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return res.end(getHTMLPage('Cronograma de Banda', 'cronograma', content));
    }

    // Serve static HTML files (login.html, dashboard.html, index.html, etc.)
    const htmlFile = path.join(ROOT_DIR, pathname === '/' ? 'login.html' : pathname);
    if (fs.existsSync(htmlFile) && htmlFile.endsWith('.html')) {
        res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
        return fs.createReadStream(htmlFile).pipe(res);
    }

    // Redirect / to login
    if (pathname === '/') {
        res.writeHead(302, { 'Location': '/login.html' });
        return res.end();
    }

    res.writeHead(404, { 'Content-Type': 'text/html; charset=utf-8' });
    res.end('<h2>404 - No encontrado</h2><p><a href="/login.html">Ir al Login</a></p>');
});

server.listen(PORT, () => {
    console.log(`Suggestive Line server listening on http://localhost:${PORT}`);
});

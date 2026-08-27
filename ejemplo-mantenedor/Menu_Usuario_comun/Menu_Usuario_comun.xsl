<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" />
  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Intranet RJC Software | <xsl:value-of select="/home/area-inicial/@nombre" /></title>
        <link rel="stylesheet" href="../assets/css/rjc-base.css" />
        <link rel="stylesheet" href="../assets/css/rjc-header.css" />
        <link rel="stylesheet" href="../assets/css/rjc-home.css" />
        <style>
          .user-home-main .news-cards{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:24px}
          .user-home-main .news-card{display:flex;flex-direction:column;overflow:hidden;border:1px solid #e2e9e3;border-radius:16px;background:#fff;box-shadow:0 5px 18px rgba(16,45,22,.08)}
          .user-home-main .news-card:first-child{grid-column:1 / -1;display:grid;grid-template-columns:minmax(0,560px) minmax(0,1fr);column-gap:0}
          .user-home-main .news-card-media{display:block;height:230px !important;max-height:230px !important;overflow:hidden;background:#102216}
          .user-home-main .news-card:first-child .news-card-media{height:320px !important;max-height:320px !important;min-height:0;aspect-ratio:16/9}
          .user-home-main .news-card-media img{display:block;width:100%;height:100% !important;max-height:100% !important;object-fit:cover;transition:transform .2s ease}.user-home-main .news-card.unread .news-card-media{box-shadow:0 0 0 2px rgba(76,210,38,.55),0 0 18px rgba(76,210,38,.7);animation:rjcNewGlow 2.4s ease-in-out infinite}.user-home-main .news-card.unread .news-card-media:after{content:'NUEVO';position:absolute;top:12px;left:12px;padding:4px 8px;border-radius:5px;background:#55c832;color:#fff;font-size:10px;font-weight:800;letter-spacing:.08em}.user-home-main .news-card-media{position:relative}@keyframes rjcNewGlow{0%,100%{box-shadow:0 0 0 2px rgba(76,210,38,.35),0 0 10px rgba(76,210,38,.35)}50%{box-shadow:0 0 0 3px rgba(76,210,38,.8),0 0 24px rgba(76,210,38,.85)}}
          .user-home-main .news-card-media:hover img{transform:scale(1.03)}
          .user-home-main .news-card-body{display:flex;min-width:0;flex:1;flex-direction:column;padding:20px 22px}
          .user-home-main .news-kicker{color:#238b19;font-size:11px;font-weight:800;letter-spacing:.08em;text-transform:uppercase}
          .user-home-main .news-card h3{margin:7px 0 9px;font-size:21px;line-height:1.15}
          .user-home-main .news-card h3 a{color:#111;text-decoration:none}
          .user-home-main .news-card h3 a:hover{text-decoration:underline}
          .user-home-main .news-card p{margin:0;color:#58635b;font-size:14px;line-height:1.5}
          .user-home-main .news-card .meta{margin-top:14px;padding-top:0;color:#778079;font-size:11px}
          .user-home-main .news-read-more{display:inline-block;margin-top:12px;color:#168313;font-size:13px;font-weight:800;text-decoration:none}
          .user-home-main .news-read-more:hover{text-decoration:underline}
          .user-home-main .news-placeholder{display:grid;place-items:center;width:100%;height:100%;min-height:230px;color:#c6fb9a;font-size:54px;background:linear-gradient(145deg,#0c2e13,#74d82f 50%,#071008)}
          @media(max-width:800px){.user-home-main .news-cards{grid-template-columns:1fr}.user-home-main .news-card:first-child{grid-column:auto;display:flex}.user-home-main .news-card:first-child .news-card-media{height:230px;min-height:0}}
        </style>
      </head>
      <body data-reader="{/home/usuario/@nombre}">
        <header class="rjc-header">
          <a class="rjc-brand" href="Menu_Usuario_comun.aspx" aria-label="Inicio RJC Software"><img src="../imgs/LOGO%20RJC%20SOFTWARE.png" alt="RJC Software - Soluciones a su alcance" /><span class="rjc-brand-fallback">RJC SOFTWARE</span></a>
          <nav class="rjc-nav" aria-label="&#193;reas asignadas"><xsl:for-each select="/home/areas/area"><a class="rjc-nav-link" href="#area"><xsl:if test="@codigo=/home/area-inicial/@codigo"><xsl:attribute name="class">rjc-nav-link active</xsl:attribute></xsl:if><xsl:value-of select="@nombre" /></a></xsl:for-each></nav>
          <div class="header-actions"><div class="user-menu-wrap"><button class="user-menu-trigger" id="userMenuTrigger" type="button" aria-expanded="false" aria-controls="userMenu"><div class="user-chip"><div class="user-copy"><strong><xsl:value-of select="/home/usuario/@nombre" /></strong><small><xsl:value-of select="/home/area-inicial/@nombre" /></small></div><div class="user-avatar" aria-hidden="true">US</div></div><span class="user-chevron">&#8964;</span></button><div class="user-menu" id="userMenu"><a href="#" data-user-action="theme">Cambiar tema / apariencia</a><span class="user-menu-separator"></span><a href="../logout.aspx">Cerrar sesi&#243;n</a></div></div></div>
        </header>
        <section class="hero" id="inicio"><canvas id="rjc-particles" aria-hidden="true"></canvas><div class="hero-content"><form class="hero-search" id="homeSearch"><span class="search-symbol" aria-hidden="true">&#8981;</span><label class="sr-only" for="searchInput">Buscar en las noticias</label><input id="searchInput" type="search" placeholder="Buscar en las noticias de mi &#225;rea..." /><button type="submit">Buscar</button></form></div></section>
        <main class="home-main container-fluid user-home-main"><section class="panel section-panel news-panel" id="area"><div class="section-heading"><h2>&#9632; &#218;ltimas noticias de <xsl:value-of select="/home/area-inicial/@nombre" /></h2></div><xsl:choose><xsl:when test="count(/home/noticias/fila) &gt; 0"><div class="news-cards"><xsl:for-each select="/home/noticias/fila"><article class="news-card" data-publication-id="{IdPublicacion}"><a class="news-card-media" href="../Publicaciones/ver.aspx?id={IdPublicacion}" aria-label="Leer noticia"><xsl:choose><xsl:when test="PortadaRuta != ''"><img src="../Publicaciones/{PortadaRuta}" alt="" loading="lazy" /></xsl:when><xsl:otherwise><div class="news-placeholder">&#9670;</div></xsl:otherwise></xsl:choose></a><div class="news-card-body"><span class="news-kicker"><xsl:value-of select="TemaNombre" /></span><h3><a href="../Publicaciones/ver.aspx?id={IdPublicacion}"><xsl:value-of select="Titulo" /></a></h3><p><xsl:value-of select="Resumen" /></p><span class="meta"><xsl:value-of select="FechaCreacion" /><xsl:if test="TemaNombre != ''">&#160; &#183; &#160;<xsl:value-of select="TemaNombre" /></xsl:if></span><a class="news-read-more" href="../Publicaciones/ver.aspx?id={IdPublicacion}">Leer noticia &#8594;</a></div></article></xsl:for-each></div></xsl:when><xsl:otherwise><div class="empty-news"><strong>A&#250;n no hay noticias publicadas para tu &#225;rea.</strong><p>Cuando se publique nuevo contenido, aparecer&#225; aqu&#237;.</p></div></xsl:otherwise></xsl:choose></section></main>
        <footer class="footer"><span>&#169; 2026 RJC Software. Todos los derechos reservados.</span></footer>
        <script src="../assets/js/rjc-ui.js"></script><script src="../assets/js/rjc-particles.js"></script><script src="Menu_Usuario_comun.js"></script><script>(function(){var user=(document.body.getAttribute('data-reader')||'usuario').toLowerCase(),key='rjc_read_'+user;document.querySelectorAll('.news-card[data-publication-id]').forEach(function(card){var id=card.getAttribute('data-publication-id');var read=JSON.parse(localStorage.getItem(key)||'{}');if(!read[id])card.classList.add('unread');card.querySelectorAll('a[href*="Publicaciones/ver.aspx"]').forEach(function(link){link.addEventListener('click',function(){read[id]=true;localStorage.setItem(key,JSON.stringify(read));card.classList.remove('unread');});});});})();</script>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

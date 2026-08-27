(function(){"use strict";
// Buscador compartido
if(window.RJC&&RJC.initSearch)RJC.initSearch("homeSearch","searchInput","../Publicaciones/buscar.aspx?buscar=");
// Menú lateral administrativo
// Open Window
document.querySelectorAll("[data-admin-path]").forEach(function(link){link.addEventListener("click",function(e){e.preventDefault();if(window.RJC&&RJC.openWindow)RJC.openWindow(link.getAttribute("data-admin-path"),"RJC_Admin");closeMenu()})});
// Interacciones del Home
if(window.RJCParticles)window.RJCParticles.start(document.getElementById("rjc-particles"));
// Menú del usuario
var userTrigger=document.getElementById("userMenuTrigger"),userMenu=document.getElementById("userMenu");
if(userTrigger&&userMenu){userTrigger.addEventListener("click",function(e){e.stopPropagation();var open=userMenu.classList.toggle("open");userTrigger.setAttribute("aria-expanded",String(open))});document.addEventListener("click",function(e){if(!userMenu.contains(e.target)&&e.target!==userTrigger){userMenu.classList.remove("open");userTrigger.setAttribute("aria-expanded","false")}});userMenu.querySelectorAll("[data-user-action]").forEach(function(item){item.addEventListener("click",function(e){var action=item.getAttribute("data-user-action");if(action==="theme"){e.preventDefault();document.body.classList.toggle("rjc-alt-theme")}if(action==="settings"){e.preventDefault();alert("La configuración de usuario estará disponible próximamente.")}})})}
})();




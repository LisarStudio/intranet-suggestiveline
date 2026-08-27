(function(){"use strict";
var form=document.getElementById("loginForm"),user=document.getElementById("loginUser"),password=document.getElementById("loginPassword"),feedback=document.getElementById("loginFeedback");
if(window.RJCParticles)window.RJCParticles.start(document.getElementById("rjc-login-particles"));
var toggle=document.querySelector(".password-toggle");
if(toggle)toggle.addEventListener("click",function(){var visible=password.type==="text";password.type=visible?"password":"text";toggle.textContent=visible?"Mostrar":"Ocultar";toggle.setAttribute("aria-label",visible?"Mostrar contraseña":"Ocultar contraseña");toggle.setAttribute("aria-pressed",String(!visible));password.focus()});
if(form)form.addEventListener("submit",function(e){if(!user.value.trim()||!password.value){e.preventDefault();feedback.textContent="Completa tu usuario y contraseña para continuar.";(!user.value.trim()?user:password).focus()}});
var forgot=document.getElementById("forgotPassword");if(forgot)forgot.addEventListener("click",function(e){e.preventDefault();feedback.textContent="Solicita el restablecimiento de tu contraseña a soporte."});
})();

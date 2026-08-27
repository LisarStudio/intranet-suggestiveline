function get_cookie(nombre) {
    var cookies = document.cookie.split("; ");
    for (var i = 0; i < cookies.length; i++) {
        var cookie = cookies[i].split("=");
        if (cookie[0] === "remu"+nombre) {
            return decodeURIComponent(cookie[1]);
        }
    }
    return ""; // Devuelve null si la cookie no existe
}


function grabar_cookie(nombre, valor) {
    // Fecha de expiraci&oacute;n: 31 de diciembre de 2099
    var fechaExpiracion = new Date("2099-12-31T23:59:59Z").toUTCString();
    document.cookie = "remu"+nombre + "=" + encodeURIComponent(valor) + "; expires=" + fechaExpiracion + "; path=/";
}

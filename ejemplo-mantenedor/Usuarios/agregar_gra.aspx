<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="usuarios_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string usuario = Request.Form["txtusuario"];
        string nombre = Request.Form["txtnombre"];
        string passwordhash = Request.Form["txtpasswordhash"];
        string tipousuario = Request.Form["txttipousuario"];
        string activo = Request.Form["txtactivo"];
        string[] areas = Request.Form.GetValues("txtareas");
        validar(usuario, nombre, passwordhash, tipousuario, activo);
        XmlDocument xml = new XmlDocument();
        xml.LoadXml(search_usuarios(usuario, "", "", ""));
        if (xml.SelectNodes("tabla/fila").Count > 0) throw new Exception("Ya existe un usuario con ese nombre de usuario");
        insertar_usuario(usuario.Trim(), nombre.Trim(), passwordhash.Trim(), tipousuario, activo);
        XmlDocument usuarioNuevo = new XmlDocument();
        usuarioNuevo.LoadXml(search_usuario_exacto(usuario.Trim()));
        string idUsuario = usuarioNuevo.SelectSingleNode("tabla/fila/IdUsuario").InnerText;
        insertar_areas_usuario(idUsuario, areas);
        msg("Usuario grabado correctamente");
    }
    catch (Exception ex) { msg(ex.Message); }
}
public void validar(string usuario, string nombre, string passwordhash, string tipousuario, string activo)
{
    if (usuario == null || usuario.Trim() == "") throw new Exception("Ingrese el usuario");
    if (usuario.Trim().Length > 100) throw new Exception("El usuario no puede superar 100 caracteres");
    if (nombre == null || nombre.Trim() == "") throw new Exception("Ingrese el nombre");
    if (nombre.Trim().Length > 150) throw new Exception("El nombre no puede superar 150 caracteres");
    if (passwordhash == null || passwordhash.Trim() == "") throw new Exception("Ingrese el password");
    if (passwordhash.Trim().Length > 255) throw new Exception("El password no puede superar 255 caracteres");
    if (tipousuario != "L" && tipousuario != "P") throw new Exception("Seleccione Administrador o Usuario");
    if (activo != "0" && activo != "1") throw new Exception("Seleccione si el usuario está activo");
}
public void msg(string mensaje) { writexml("<documento><mensaje>" + mensaje + "</mensaje></documento>", "mensaje.xsl"); }
</script>

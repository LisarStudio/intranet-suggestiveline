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
        valcookie(); string id=Request.Form["txtid"], usuario=Request.Form["txtusuario"], nombre=Request.Form["txtnombre"], passwordhash=Request.Form["txtpasswordhash"], tipo=Request.Form["txttipousuario"], activo=Request.Form["txtactivo"]; string[] areas=Request.Form.GetValues("txtareas");
        if (id == null || id == "") throw new Exception("Falta el identificador del usuario");
        bool puedeModificarPassword = usuario_actual_es_administrador();
        if (!puedeModificarPassword || passwordhash == null || passwordhash.Trim() == "")
        {
            XmlDocument usuarioActual = new XmlDocument();
            usuarioActual.LoadXml(search_usuario_id(id));
            XmlNode nodoPassword = usuarioActual.SelectSingleNode("tabla/fila/PasswordHash");
            if (nodoPassword == null) throw new Exception("No se pudo recuperar el password del usuario");
            passwordhash = nodoPassword.InnerText;
        }
        validar(usuario,nombre,passwordhash,tipo,activo);
        XmlDocument xml=new XmlDocument(); xml.LoadXml(search_usuarios(usuario,"","",""));
        foreach (XmlNode nodo in xml.SelectNodes("tabla/fila/IdUsuario")) if (nodo.InnerText != id) throw new Exception("Ya existe otro usuario con ese nombre de usuario");
        modifica_usuario(id,usuario.Trim(),nombre.Trim(),passwordhash.Trim(),tipo,activo); modificar_areas_usuario(id,areas); msg("Usuario modificado correctamente");
    }
    catch (Exception ex) { msg(ex.Message); }
}
public void validar(string usuario,string nombre,string passwordhash,string tipo,string activo)
{
    if (usuario == null || usuario.Trim() == "") throw new Exception("Ingrese el usuario");
    if (usuario.Trim().Length > 100) throw new Exception("El usuario no puede superar 100 caracteres");
    if (nombre == null || nombre.Trim() == "") throw new Exception("Ingrese el nombre");
    if (nombre.Trim().Length > 150) throw new Exception("El nombre no puede superar 150 caracteres");
    if (passwordhash == null || passwordhash.Trim() == "") throw new Exception("Ingrese el password");
    if (passwordhash.Trim().Length > 255) throw new Exception("El password no puede superar 255 caracteres");
    if (tipo != "L" && tipo != "P") throw new Exception("Seleccione Administrador o Usuario");
    if (activo != "0" && activo != "1") throw new Exception("Seleccione si el usuario está activo");
}
public void msg(string mensaje) { writexml("<documento><mensaje>"+mensaje+"</mensaje></documento>","mensaje.xsl"); }
</script>

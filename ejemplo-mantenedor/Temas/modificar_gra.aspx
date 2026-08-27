<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="temas.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string id = Request.Form["txtid"];
        string idarea = Request.Form["txtidarea"];
        string nombre = Request.Form["txtnombre"];
        if (id == null || id == "") throw new Exception("Falta el identificador del tema");
        validar(idarea, nombre);
        XmlDocument xml = new XmlDocument();
        xml.LoadXml(search_tema_nombre(idarea, nombre));
        foreach (XmlNode nodo in xml.SelectNodes("tabla/fila/IdTema"))
            if (nodo.InnerText != id) throw new Exception("Ya existe otro tema con ese nombre en el área seleccionada");
        int filas = modifica_tema(id, idarea, nombre.Trim());
        if (filas == 0) throw new Exception("No se encontró el tema para modificar");
        Response.Redirect("buscar.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
    catch (Exception ex) { msg(ex.Message); }
}

public void validar(string idarea, string nombre)
{
    if (idarea == null || idarea.Trim() == "" || !System.Text.RegularExpressions.Regex.IsMatch(idarea, "^\\d+$")) throw new Exception("Seleccione un área");
    if (nombre == null || nombre.Trim() == "") throw new Exception("Ingrese el nombre del tema");
    if (nombre.Trim().Length > 150) throw new Exception("El nombre no puede superar 150 caracteres");
}

public void msg(string mensaje)
{
    writexml("<documento><mensaje>" + mensaje + "</mensaje></documento>", "mensaje.xsl");
}
</script>

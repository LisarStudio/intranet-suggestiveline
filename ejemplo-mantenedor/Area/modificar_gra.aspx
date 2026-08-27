<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<!-- #include file="area.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender, EventArgs E)
{
    Response.ContentEncoding = Encoding.UTF8;
    try
    {
        valcookie();
        string id = Request.Form["txtid"];
        string nombre = Request.Form["txtnombre"];
        string esgeneral = Request.Form["txtesgeneral"];
        if (id == null || id == "") throw new Exception("Falta el identificador del \u00E1rea");
        validar(nombre, esgeneral);

        XmlDocument xml = new XmlDocument();
        xml.LoadXml(search_areas(nombre, ""));
        foreach (XmlNode nodo in xml.SelectNodes("tabla/fila/IdArea"))
            if (nodo.InnerText != id) throw new Exception("Ya existe otra \u00E1rea con ese nombre");

        modifica_area(id, nombre.Trim(), esgeneral);
        msg("\u00C1rea modificada correctamente");
    }
    catch (Exception ex) { msg(ex.Message); }
}

public void validar(string nombre, string esgeneral)
{
    if (nombre == null || nombre.Trim() == "") throw new Exception("Ingrese el nombre del \u00E1rea");
    if (nombre.Trim().Length > 50) throw new Exception("El nombre no puede superar 50 caracteres");
    if (esgeneral != "0" && esgeneral != "1") throw new Exception("Seleccione si el \u00E1rea es general");
}

public void msg(string mensaje)
{
    writexml("<documento><mensaje>" + mensaje + "</mensaje></documento>", "mensaje.xsl");
}
</script>

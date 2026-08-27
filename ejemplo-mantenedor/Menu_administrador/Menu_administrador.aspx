<%@ Page Language="C#" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<script runat="server">
private bool accessGranted;
protected void Page_Load(object sender, EventArgs e)
{
    RjcAccess.DisablePrivateCache();
    try { valcookie(); } catch { accessGranted = false; return; }
    accessGranted = RjcAccess.RequireAdminPage();
}
protected override void Render(System.Web.UI.HtmlTextWriter writer){
 if (!accessGranted) return;
 string nombre = Convert.ToString(Session["Nombre"]);
 if (String.IsNullOrEmpty(nombre)) nombre = "Carlos";
 string tipo = Convert.ToString(Session["TipoUsuario"]);
 if (String.IsNullOrEmpty(tipo)) tipo = "ADMIN";
 string areaCodigo = Convert.ToString(Session["AreaCodigo"]);
 string areaNombre = Convert.ToString(Session["AreaNombre"]);
 string areas = "<area codigo='rjc' nombre='RJC'/>";
 if (RjcAccess.IsAdmin())
     areas += "<area codigo='ventas' nombre='Ventas'/><area codigo='soporte' nombre='Soporte'/><area codigo='desarrollo' nombre='Desarrollo'/>";
 else if (!String.IsNullOrEmpty(areaCodigo))
     areas += "<area codigo='" + System.Security.SecurityElement.Escape(areaCodigo) + "' nombre='" + System.Security.SecurityElement.Escape(areaNombre) + "'/>";
 string noticias = "<noticias></noticias>";
 try { string sql = "select top 100 p.IdPublicacion,p.Titulo,p.Resumen,convert(varchar(19),p.FechaCreacion,120) as FechaCreacion,a.Nombre as AreaNombre,lower(replace(a.Nombre,' ','-')) as AreaCodigo,portada.RutaArchivo as PortadaRuta from dbo.Publicaciones p inner join dbo.PublicacionesAreas pa on pa.IdPublicacion=p.IdPublicacion inner join dbo.Areas a on a.IdArea=pa.IdArea left join (select IdPublicacion,max(RutaArchivo) as RutaArchivo from dbo.PublicacionArchivos where EsPortada=1 and TipoArchivo='IMAGEN' group by IdPublicacion) portada on portada.IdPublicacion=p.IdPublicacion where p.Publicado=1 order by p.FechaCreacion desc,p.IdPublicacion desc"; noticias = query(sql,new OleDbConnection(gstrconexion),null).Replace("<tabla>","<noticias>").Replace("</tabla>","</noticias>"); } catch { }
 string xml = "<home><usuario nombre='" + System.Security.SecurityElement.Escape(nombre) + "' rol='" + System.Security.SecurityElement.Escape(tipo) + "'/><areas>" + areas + "</areas>" + noticias + "</home>";
 var transform=new XslCompiledTransform(); transform.Load(Server.MapPath("Menu_administrador.xsl"));
 using(var input=XmlReader.Create(new StringReader(xml))) using(var output=XmlWriter.Create(writer,transform.OutputSettings)){transform.Transform(input,output);}
}
</script>

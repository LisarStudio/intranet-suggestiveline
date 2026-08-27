<%@ Page Language="C#" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Security" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<script runat="server">
private bool accessGranted;
protected void Page_Load(object sender, EventArgs e){RjcAccess.DisablePrivateCache();try{valcookie();}catch{accessGranted=false;return;}accessGranted=RjcAccess.RequireAuthenticatedPage()&&!RjcAccess.IsAdmin();}
protected override void Render(System.Web.UI.HtmlTextWriter writer){
 if(!accessGranted)return;
 string nombre=Convert.ToString(Session[RjcAccess.SessionNombre]);if(String.IsNullOrEmpty(nombre))nombre=Convert.ToString(Session[RjcAccess.SessionUsuario]);if(String.IsNullOrEmpty(nombre))nombre="Usuario";
 string idUsuario=Convert.ToString(Session[RjcAccess.SessionIdUsuario]),areasXml="",defaultId="",defaultCode="",defaultName="";
 try{XmlDocument areasDoc=new XmlDocument();areasDoc.LoadXml(query("select a.IdArea,a.Nombre,a.EsGeneral from dbo.UsuariosAreas ua inner join dbo.Areas a on a.IdArea=ua.IdArea where ua.IdUsuario="+valida_datof(idUsuario)+" order by case when a.EsGeneral=1 then 0 else 1 end,a.Nombre,a.IdArea",new OleDbConnection(gstrconexion),null));bool defaultGeneral=true;foreach(XmlElement row in areasDoc.SelectNodes("tabla/fila")){string id=nodo(row,"IdArea"),name=nodo(row,"Nombre"),code=areaCode(name),general=nodo(row,"EsGeneral").Trim().ToLowerInvariant();bool isGeneral=general=="1"||general=="true"||general=="sí"||general=="si";if(defaultId==""||name.Trim().Equals("Ventas",StringComparison.OrdinalIgnoreCase)||(!isGeneral&&defaultGeneral)){defaultId=id;defaultCode=code;defaultName=name;defaultGeneral=isGeneral;}areasXml+="<area id='"+SecurityElement.Escape(id)+"' codigo='"+SecurityElement.Escape(code)+"' nombre='"+SecurityElement.Escape(name)+"'/>";}}catch{}
 if(defaultId==""){defaultId=Convert.ToString(Session[RjcAccess.SessionIdArea]);defaultCode=Convert.ToString(Session[RjcAccess.SessionAreaCodigo]);defaultName=Convert.ToString(Session[RjcAccess.SessionAreaNombre]);}if(defaultId=="")defaultName="Mi área";
 string noticias="<noticias></noticias>";if(System.Text.RegularExpressions.Regex.IsMatch(defaultId??"","^\\d+$")){string sql="select top 20 p.IdPublicacion,p.Titulo,p.Resumen,p.RutaJson,t.Nombre as TemaNombre,convert(varchar(19),p.FechaCreacion,120) as FechaCreacion,portada.RutaArchivo as PortadaRuta from dbo.Publicaciones p left join dbo.Temas t on t.IdTema=p.IdTema inner join dbo.PublicacionesAreas pa on pa.IdPublicacion=p.IdPublicacion left join (select IdPublicacion,max(RutaArchivo) as RutaArchivo from dbo.PublicacionArchivos where EsPortada=1 and TipoArchivo='IMAGEN' group by IdPublicacion) portada on portada.IdPublicacion=p.IdPublicacion where p.Publicado=1 and pa.IdArea="+defaultId+" order by p.FechaCreacion desc,p.IdPublicacion desc";try{noticias=query(sql,new OleDbConnection(gstrconexion),null).Replace("<tabla>","<noticias>").Replace("</tabla>","</noticias>");}catch{}}
 string xml="<home><usuario nombre='"+SecurityElement.Escape(nombre)+"' rol='"+SecurityElement.Escape(Convert.ToString(Session[RjcAccess.SessionTipoUsuario]))+"'/><areas>"+areasXml+"</areas><area-inicial codigo='"+SecurityElement.Escape(defaultCode)+"' nombre='"+SecurityElement.Escape(defaultName)+"'/>"+noticias+"</home>";var transform=new XslCompiledTransform();transform.Load(Server.MapPath("Menu_Usuario_comun.xsl"));using(var input=XmlReader.Create(new StringReader(xml)))using(var output=XmlWriter.Create(writer,transform.OutputSettings))transform.Transform(input,output);
}
private string areaCode(string name){string value=(name??"").Trim().ToLowerInvariant();if(value=="rjc")return "rjc";if(value=="ventas")return "ventas";return value.Replace(" ","-");}
</script>

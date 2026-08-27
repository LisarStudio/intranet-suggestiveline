<%@ Page Language="C#" Debug="true" CodePage="65001" ValidateRequest="false" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" --><!-- #include file="publicaciones_lib.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender,EventArgs E){Response.ContentEncoding=Encoding.UTF8;try{valcookie();string id=Request.Form["txtid"],idtema=Request.Form["txtidtema"],titulo=Request.Form["txttitulo"],resumen=Request.Form["txtresumen"],html=limpiar_contenido(Request.Form["txtcontenido"]),idusuario=Request.Form["txtidusuariocreador"],publicado=Request.Form["txtpublicado"];if(String.IsNullOrEmpty(id)||!System.Text.RegularExpressions.Regex.IsMatch(id,"^\\d+$"))throw new Exception("Falta el identificador de la publicaci\u00F3n");validar(idtema,titulo,resumen,html,idusuario,publicado);string ruta=guardar_json(id,titulo.Trim(),resumen.Trim(),html);modifica_publicacion(id,idtema,titulo.Trim(),resumen.Trim(),ruta,idusuario,publicado);msg("Publicaci\u00F3n modificada correctamente");}catch(Exception ex){msg(ex.Message);}}
public void validar(string idtema,string titulo,string resumen,string html,string idusuario,string publicado){if(!String.IsNullOrEmpty(idtema)&&!System.Text.RegularExpressions.Regex.IsMatch(idtema,"^\\d+$"))throw new Exception("Seleccione un tema válido");if(String.IsNullOrWhiteSpace(titulo))throw new Exception("Ingrese el título");if(titulo.Trim().Length>200)throw new Exception("El título no puede superar 200 caracteres");if(String.IsNullOrWhiteSpace(resumen))throw new Exception("Ingrese el resumen");if(resumen.Trim().Length>1000)throw new Exception("El resumen no puede superar 1000 caracteres");if(String.IsNullOrWhiteSpace(html))throw new Exception("Ingrese el contenido de la publicación");if(String.IsNullOrEmpty(idusuario)||!System.Text.RegularExpressions.Regex.IsMatch(idusuario,"^\\d+$"))throw new Exception("Seleccione el usuario creador");if(publicado!="0"&&publicado!="1")throw new Exception("Seleccione el estado");}
public string guardar_json(string id,string titulo,string resumen,string html){string dir=Server.MapPath("contenido");if(!Directory.Exists(dir))Directory.CreateDirectory(dir);string ruta="contenido/publicacion_"+id+".json";var data=new System.Collections.Generic.Dictionary<string,object>();data["titulo"]=titulo;data["resumen"]=resumen;data["html"]=html;data["actualizado"]=DateTime.Now.ToString("s");File.WriteAllText(Server.MapPath(ruta),new JavaScriptSerializer().Serialize(data),Encoding.UTF8);return ruta;}
public void msg(string m){Response.ContentType="text/html";Response.ContentEncoding=Encoding.UTF8;writexml("<documento><mensaje>"+System.Security.SecurityElement.Escape(m)+"</mensaje></documento>","mensaje.xsl");}
</script>

<%@ Page Language="C#" Debug="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Xml" %>
<%@ Import Namespace="System.Xml.Xsl" %>
<%@ Import Namespace="System.Xml.XPath" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.OleDb" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Text" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->
<script language="C#" runat="server">
public void Page_Load(Object sender,EventArgs E){Response.ContentEncoding=Encoding.UTF8;Response.ContentType="application/json";var json=new JavaScriptSerializer();try{if(Request.HttpMethod!="POST"){Response.Redirect("agregar.aspx");return;}valcookie();if(Request.Files.Count==0)throw new Exception("Seleccione una imagen");HttpPostedFile f=Request.Files[0];if(f.ContentLength<=0||f.ContentLength>5242880)throw new Exception("La imagen debe pesar entre 1 byte y 5 MB");string ext=Path.GetExtension(f.FileName).ToLowerInvariant();if(ext!=".jpg"&&ext!=".jpeg"&&ext!=".png"&&ext!=".gif"&&ext!=".webp")throw new Exception("Formato no permitido. Use JPG, PNG, GIF o WEBP");string dir=Server.MapPath("imagenes");if(!Directory.Exists(dir))Directory.CreateDirectory(dir);string nombre=Guid.NewGuid().ToString("N")+ext;f.SaveAs(Path.Combine(dir,nombre));Response.Write(json.Serialize(new {ok=true,url="imagenes/"+nombre}));}catch(Exception ex){Response.Write(json.Serialize(new {ok=false,mensaje=ex.Message}));}}
</script>

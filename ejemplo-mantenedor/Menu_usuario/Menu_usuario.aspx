<%@ Page Language="C#" %>
<script runat="server">
protected void Page_Load(object sender, System.EventArgs e)
{
    Response.Redirect(ResolveUrl("~/Menu_Usuario_comun/Menu_Usuario_comun.aspx"), false);
    Context.ApplicationInstance.CompleteRequest();
}
</script>

<%@ Page Language="C#" %>
<script runat="server">
protected void Page_Load(object sender, System.EventArgs e)
{
    Response.Redirect(ResolveUrl("~/prueba_login.aspx"), false);
    Context.ApplicationInstance.CompleteRequest();
}
</script>

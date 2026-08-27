<%@ Page Language="C#" %>
<script runat="server">
protected void Page_Load(object sender, System.EventArgs e)
{
    if (Session != null) { Session.Clear(); Session.Abandon(); }
    Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
    Response.Cache.SetNoStore();
    Response.Redirect(ResolveUrl("~/Prueba_login.aspx"), false);
    Context.ApplicationInstance.CompleteRequest();
}
</script>

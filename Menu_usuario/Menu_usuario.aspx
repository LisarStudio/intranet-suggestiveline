<%@ Page Language="C#" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="../lib/lib_xml.aspx" -->

<script runat="server">
protected void Page_Load(object sender, EventArgs e)
{
    RjcAccess.DisablePrivateCache();
    if (!RjcAccess.RequireAuthenticatedPage()) return;

    Response.Redirect(ResolveUrl("~/Canciones/canciones.aspx"), false);
    Context.ApplicationInstance.CompleteRequest();
}
</script>

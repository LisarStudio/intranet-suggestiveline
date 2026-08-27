<%@ Page Language="C#" AutoEventWireup="true" CodePage="65001" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="rjc" %>
<!-- #include file="lib/lib_xml.aspx" -->

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (RjcAccess.IsAuthenticated())
        {
            Response.Redirect(ResolveUrl("~/Canciones/canciones.aspx"), false);
        }
        else
        {
            Response.Redirect(ResolveUrl("~/Prueba_login.aspx"), false);
        }
        Context.ApplicationInstance.CompleteRequest();
    }
</script>

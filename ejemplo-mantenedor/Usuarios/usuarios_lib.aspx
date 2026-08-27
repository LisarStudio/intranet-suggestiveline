<script language="C#" runat="server">

public string search_usuarios(string usuario, string nombre, string tipousuario, string activo)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select IdUsuario, Usuario, Nombre, PasswordHash, TipoUsuario, Activo, FechaCreacion from dbo.Usuarios where 1=1 ");
    if (usuario.Length != 0) sql.Append(" and lower(Usuario) like lower(" + texto_sql("%" + usuario + "%") + ") ");
    if (nombre.Length != 0) sql.Append(" and lower(Nombre) like lower(" + texto_sql("%" + nombre + "%") + ") ");
    if (tipousuario.Length != 0) sql.Append(" and TipoUsuario = " + texto_sql(tipousuario) + " ");
    if (activo.Length != 0) sql.Append(" and Activo = " + bit_sql(activo) + " ");
    sql.Append(" order by Usuario, IdUsuario ");

    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public string search_usuario_id(string id)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select IdUsuario, Usuario, Nombre, PasswordHash, TipoUsuario, Activo, FechaCreacion from dbo.Usuarios where IdUsuario = ");
    sql.Append(valida_datof(id));
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public bool usuario_actual_es_administrador()
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select top 1 TipoUsuario from dbo.Usuarios where lower(ltrim(rtrim(Usuario))) = lower(ltrim(rtrim(" + texto_sql(gstrusuario) + "))) ");
    sql.Append(" or lower(ltrim(rtrim(Nombre))) = lower(ltrim(rtrim(" + texto_sql(gstrn_usuario) + "))) ");
    sql.Append(" or convert(varchar(100), IdUsuario) = " + texto_sql(gstrusuario));
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    XmlDocument xml = new XmlDocument();
    xml.LoadXml(query(sql.ToString(), conn, null));
    XmlNode tipo = xml.SelectSingleNode("tabla/fila/TipoUsuario");
    return tipo != null && tipo.InnerText == "P";
}

public string search_areas_usuario()
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    return query("select IdArea, Nombre from dbo.Areas order by Nombre, IdArea", conn, null);
}

public string search_areas_de_usuario(string id)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    return query("select IdArea from dbo.UsuariosAreas where IdUsuario=" + valida_datof(id) + " order by IdArea", conn, null);
}

public string search_usuario_exacto(string usuario)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    return query("select top 1 IdUsuario from dbo.Usuarios where lower(Usuario)=lower(" + texto_sql(usuario) + ") order by IdUsuario desc", conn, null);
}

public int insertar_usuario(string usuario, string nombre, string passwordhash, string tipousuario, string activo)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " insert into dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo) values (" +
        texto_sql(usuario) + "," + texto_sql(nombre) + "," + texto_sql(passwordhash) + "," + texto_sql(tipousuario) + "," + bit_sql(activo) + ")";
    update(sql, conn, null);
    conn.Close();
    return 1;
}

public int insertar_areas_usuario(string idusuario, string[] areas)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    conn.Open();
    if (areas != null) foreach (string idarea in areas)
        if (idarea != null && idarea != "") update("insert into dbo.UsuariosAreas (IdUsuario, IdArea) values (" + valida_datof(idusuario) + "," + valida_datof(idarea) + ")", conn, null);
    conn.Close();
    return 1;
}

public int modifica_usuario(string id, string usuario, string nombre, string passwordhash, string tipousuario, string activo)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " update dbo.Usuarios set Usuario=" + texto_sql(usuario) +
        ", Nombre=" + texto_sql(nombre) + ", PasswordHash=" + texto_sql(passwordhash) +
        ", TipoUsuario=" + texto_sql(tipousuario) + ", Activo=" + bit_sql(activo) +
        " where IdUsuario=" + valida_datof(id);
    update(sql, conn, null);
    conn.Close();
    return 1;
}

public int modificar_areas_usuario(string idusuario, string[] areas)
{
    System.Data.OleDb.OleDbConnection conn = new System.Data.OleDb.OleDbConnection(gstrconexion);
    conn.Open();
    update("delete from dbo.UsuariosAreas where IdUsuario=" + valida_datof(idusuario), conn, null);
    if (areas != null) foreach (string idarea in areas)
        if (idarea != null && idarea != "") update("insert into dbo.UsuariosAreas (IdUsuario, IdArea) values (" + valida_datof(idusuario) + "," + valida_datof(idarea) + ")", conn, null);
    conn.Close();
    return 1;
}

public string tablas_xml(string xml, string nombre)
{
    return xml.Replace("<tabla>", "<" + nombre + ">").Replace("</tabla>", "</" + nombre + ">");
}

// Escapa textos antes de incorporarlos al SQL siguiendo el patrón existente.
public string texto_sql(string valor)
{
    if (valor == null || valor == "") return "null";
    return "'" + valor.Replace("'", "''") + "'";
}

public string bit_sql(string valor)
{
    return (valor == "1") ? "1" : "0";
}

</script>

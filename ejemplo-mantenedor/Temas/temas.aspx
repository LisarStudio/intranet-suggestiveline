<script language="C#" runat="server">

public string search_temas(string idarea, string nombre)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select t.IdTema as IdTema, t.IdArea as IdArea, a.Nombre as AreaNombre, t.Nombre as Nombre from dbo.Temas t inner join dbo.Areas a on a.IdArea=t.IdArea where 1=1 ");
    if (idarea.Length != 0)
        sql.Append(" and t.IdArea = " + valida_datof(idarea) + " ");
    if (nombre.Length != 0)
        sql.Append(" and lower(t.Nombre) like lower(" + texto_sql("%" + nombre + "%") + ") ");
    sql.Append(" order by a.Nombre, t.Nombre, t.IdTema ");
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public string search_tema_id(string id)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select t.IdTema as IdTema, t.IdArea as IdArea, a.Nombre as AreaNombre, t.Nombre as Nombre from dbo.Temas t inner join dbo.Areas a on a.IdArea=t.IdArea where t.IdTema = ");
    sql.Append(valida_datof(id));
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public string search_tema_nombre(string idarea, string nombre)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select t.IdTema as IdTema from dbo.Temas t where t.IdArea = ");
    sql.Append(valida_datof(idarea));
    sql.Append(" and lower(t.Nombre) = lower(" + texto_sql(nombre.Trim()) + ") ");
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public string search_areas_tema()
{
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(" select IdArea as IdArea, Nombre as Nombre from dbo.Areas order by Nombre, IdArea ", conn, null)
        .Replace("<tabla>", "<areas>").Replace("</tabla>", "</areas>");
}

public int insertar_tema(string idarea, string nombre)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " insert into dbo.Temas (IdArea, Nombre) values (" + valida_datof(idarea) + "," + texto_sql(nombre) + ")";
    update(sql, conn, null);
    conn.Close();
    return 1;
}

public int modifica_tema(string id, string idarea, string nombre)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " update dbo.Temas set IdArea=" + valida_datof(idarea) + ", Nombre=" + texto_sql(nombre) + " where IdTema=" + valida_datof(id);
    int filas = update(sql, conn, null);
    conn.Close();
    return filas;
}

public string texto_sql(string valor)
{
    if (valor == null || valor == "") return "null";
    return "'" + valor.Replace("'", "''") + "'";
}
</script>

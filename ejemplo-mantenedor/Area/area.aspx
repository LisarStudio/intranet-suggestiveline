<script language="C#" runat="server">

public string search_areas(string nombre, string esgeneral)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select IdArea as IdArea, Nombre as Nombre, EsGeneral as EsGeneral from dbo.Areas where 1=1 ");
    if (nombre.Length != 0)
        sql.Append(" and lower(Nombre) like lower(" + texto_sql("%" + nombre + "%") + ") ");
    if (esgeneral.Length != 0)
        sql.Append(" and EsGeneral = " + area_valida_datof(esgeneral) + " ");
    sql.Append(" order by Nombre, IdArea ");

    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public string search_area_id(string id)
{
    StringBuilder sql = new StringBuilder();
    sql.Append(" select IdArea as IdArea, Nombre as Nombre, EsGeneral as EsGeneral from dbo.Areas where IdArea = ");
    sql.Append(area_valida_datof(id));
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    return query(sql.ToString(), conn, null);
}

public int insertar_area(string nombre, string esgeneral)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " insert into dbo.Areas (Nombre, EsGeneral) values (" +
        texto_sql(nombre) + "," + bit_sql(esgeneral) + ")";
    update(sql, conn, null);
    conn.Close();
    return 1;
}

public int modifica_area(string id, string nombre, string esgeneral)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion);
    conn.Open();
    string sql = " update dbo.Areas set Nombre=" + texto_sql(nombre) +
        ", EsGeneral=" + bit_sql(esgeneral) +
        " where IdArea=" + area_valida_datof(id);
    update(sql, conn, null);
    conn.Close();
    return 1;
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

// Conversión local para que este mantenedor no dependa de la versión desplegada de lib_xml.aspx.
public string area_valida_datof(string dato)
{
    if (dato == null) dato = "";
    string validado = dato.Replace(".", "").Replace(",", ".");
    float numero;
    if (float.TryParse(validado, out numero)) return validado;
    return dato == "" ? "null" : "'" + dato.Replace("'", "''") + "'";
}

</script>

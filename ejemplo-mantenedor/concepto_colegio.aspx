<script language="C#" runat="server">

// ============================================================
// BÚSQUEDAS
// ============================================================

// Busca conceptos por nombre, tipo de movimiento y estado activo.
public string search_concepto_colegio(string nombre, string tipo_movimiento, string activo)
{
    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" select * from concepto_colegio_general ");
    ostrsql.Append(" where 1=1 ");

    if (nombre.Length != 0)
        ostrsql.Append(" and nombre like '%" + nombre + "%' ");

    if (tipo_movimiento.Length != 0)
        ostrsql.Append(" and tipo_movimiento ='" + tipo_movimiento + "' ");

    if (activo.Length != 0)
        ostrsql.Append(" and activo ='" + activo + "' ");

    ostrsql.Append(" order by orden,id_concepto ");

    OleDbConnection oconnx = new OleDbConnection(gstrconexion);
    string strxml = query(ostrsql.ToString(), oconnx, null);

//Response.Write("-sql: " + ostrsql.ToString());
//Response.Write("- xml:" + strxml);

    return strxml;
}

// Obtiene un concepto específico para cargar la pantalla de modificación.
public string search_concepto_colegio_id(string id_concepto)
{
    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" select * from concepto_colegio_general ");
    ostrsql.Append(" where id_concepto = ");
    ostrsql.Append(valida_datof(id_concepto));

    OleDbConnection oconnx = new OleDbConnection(gstrconexion);
    string strxml = query(ostrsql.ToString(), oconnx, null);

    return strxml;
}

// Carga los libros disponibles para los combos de fondos.
public string search_combo_libro()
{
    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" select id_libro_colegio_config as id, fondo, descripcion ");
    ostrsql.Append(" from libro_colegio_config ");
    ostrsql.Append(" order by fondo,id_libro_colegio_config ");

    OleDbConnection oconnx = new OleDbConnection(gstrconexion);
    string strxml = query(ostrsql.ToString(), oconnx, null);

    return strxml;
}

// Carga los campos de liquidación asociados a cada tipo de movimiento.
public string search_combo_liquidacion()
{
    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" select campo, tipo_movimiento from col_liquidacion ");
    ostrsql.Append(" order by tipo_movimiento,campo ");

    OleDbConnection oconnx = new OleDbConnection(gstrconexion);
    string strxml = query(ostrsql.ToString(), oconnx, null);

    return strxml;
}

// ============================================================
// INSERTAR
// ============================================================

// Inserta el concepto utilizando el siguiente id disponible.
// Los campos vacíos son convertidos a NULL por valida_datof.
public int insertar_concepto_colegio(
    string strnombre,
    string strtipo_movimiento,
    string strusa_fondo,
    string strgeneral,
    string strsep,
    string strpie,
    string strproretencion,
    string strinternado,
    string strrefuerzo,
    string strsinfondo,
    string strperiodicidad,
    string strmes,
    string stranio,
    string strcampo,
    string strimponible,
    string strtributable,
    string strpersonal,
    string strsistema,
    string strorigen,
    string strrendible,
    string strorden,
    string stractivo,
    string strproporcional,
    string strcoltrabajador)
{
    OleDbConnection oconn = new OleDbConnection();
    oconn.ConnectionString = gstrconexion;
    oconn.Open();

    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" insert into concepto_colegio_general (");
    ostrsql.Append("id_concepto,nombre,tipo_movimiento,usa_fondo,");
    ostrsql.Append("id_libro_colegio_general,id_libro_colegio_sep,");
    ostrsql.Append("id_libro_colegio_pie,id_libro_colegio_proretencion,");
    ostrsql.Append("id_libro_colegio_internado,id_libro_colegio_refuerzo,");
    ostrsql.Append("id_libro_colegio_sin_fondo,tipo_periodicidad,mes,anio,");
    ostrsql.Append("campo_liquidacion,imponible,tributable,tipo_personal,");
    ostrsql.Append("sistema,origen,es_rendible,orden,activo,proporcional,col_trabajador) values (");

    // El identificador se obtiene según la convención solicitada.
    ostrsql.Append("(select isnull(max(id_concepto),0)+1 ");
    ostrsql.Append("from concepto_colegio_general),");

    ostrsql.Append(valida_datof(strnombre) + ",");
    ostrsql.Append(valida_datof(strtipo_movimiento) + ",");
    ostrsql.Append(valida_datof(strusa_fondo) + ",");
    ostrsql.Append(valida_datof(strgeneral) + ",");
    ostrsql.Append(valida_datof(strsep) + ",");
    ostrsql.Append(valida_datof(strpie) + ",");
    ostrsql.Append(valida_datof(strproretencion) + ",");
    ostrsql.Append(valida_datof(strinternado) + ",");
    ostrsql.Append(valida_datof(strrefuerzo) + ",");
    ostrsql.Append(valida_datof(strsinfondo) + ",");
    ostrsql.Append(valida_datof(strperiodicidad) + ",");
    ostrsql.Append(valida_datof(strmes) + ",");
    ostrsql.Append(valida_datof(stranio) + ",");
    ostrsql.Append(valida_datof(strcampo) + ",");
    ostrsql.Append(valida_datof(strimponible) + ",");
    ostrsql.Append(valida_datof(strtributable) + ",");
    ostrsql.Append(valida_datof(strpersonal) + ",");
    ostrsql.Append(valida_datof(strsistema) + ",");
    ostrsql.Append(valida_datof(strorigen) + ",");
    ostrsql.Append(valida_datof(strrendible) + ",");
    ostrsql.Append(valida_datof(strorden) + ",");
    ostrsql.Append(valida_datof(stractivo) + ",");
    ostrsql.Append(valida_datof(strproporcional) + ",");
    ostrsql.Append(valida_datof(strcoltrabajador) + ")");

    update(ostrsql.ToString(), oconn, null);
    oconn.Close();

    return 1;
}

// ============================================================
// MODIFICAR
// ============================================================

// Actualiza todos los datos del concepto seleccionado.
public int modifica_concepto_colegio(
    string strid,
    string strnombre,
    string strtipo_movimiento,
    string strusa_fondo,
    string strgeneral,
    string strsep,
    string strpie,
    string strproretencion,
    string strinternado,
    string strrefuerzo,
    string strsinfondo,
    string strperiodicidad,
    string strmes,
    string stranio,
    string strcampo,
    string strimponible,
    string strtributable,
    string strpersonal,
    string strsistema,
    string strorigen,
    string strrendible,
    string strorden,
    string stractivo,
    string strproporcional,
    string strcoltrabajador)
{
    OleDbConnection oconn = new OleDbConnection();
    oconn.ConnectionString = gstrconexion;
    oconn.Open();

    StringBuilder ostrsql = new StringBuilder();

    ostrsql.Append(" update concepto_colegio_general set ");
    ostrsql.Append("nombre=" + valida_datof(strnombre) + ",");
    ostrsql.Append("tipo_movimiento=" + valida_datof(strtipo_movimiento) + ",");
    ostrsql.Append("usa_fondo=" + valida_datof(strusa_fondo) + ",");
    ostrsql.Append("id_libro_colegio_general=" + valida_datof(strgeneral) + ",");
    ostrsql.Append("id_libro_colegio_sep=" + valida_datof(strsep) + ",");
    ostrsql.Append("id_libro_colegio_pie=" + valida_datof(strpie) + ",");
    ostrsql.Append("id_libro_colegio_proretencion=" + valida_datof(strproretencion) + ",");
    ostrsql.Append("id_libro_colegio_internado=" + valida_datof(strinternado) + ",");
    ostrsql.Append("id_libro_colegio_refuerzo=" + valida_datof(strrefuerzo) + ",");
    ostrsql.Append("id_libro_colegio_sin_fondo=" + valida_datof(strsinfondo) + ",");
    ostrsql.Append("tipo_periodicidad=" + valida_datof(strperiodicidad) + ",");
    ostrsql.Append("mes=" + valida_datof(strmes) + ",");
    ostrsql.Append("anio=" + valida_datof(stranio) + ",");
    ostrsql.Append("campo_liquidacion=" + valida_datof(strcampo) + ",");
    ostrsql.Append("imponible=" + valida_datof(strimponible) + ",");
    ostrsql.Append("tributable=" + valida_datof(strtributable) + ",");
    ostrsql.Append("tipo_personal=" + valida_datof(strpersonal) + ",");
    ostrsql.Append("sistema=" + valida_datof(strsistema) + ",");
    ostrsql.Append("origen=" + valida_datof(strorigen) + ",");
    ostrsql.Append("es_rendible=" + valida_datof(strrendible) + ",");
    ostrsql.Append("orden=" + valida_datof(strorden) + ",");
    ostrsql.Append("activo=" + valida_datof(stractivo) + ",");
    ostrsql.Append("proporcional=" + valida_datof(strproporcional) + ",");
    ostrsql.Append("col_trabajador=" + valida_datof(strcoltrabajador));
    ostrsql.Append(" where id_concepto = " + valida_datof(strid));

    update(ostrsql.ToString(), oconn, null);
    oconn.Close();

    return 1;
}

</script>

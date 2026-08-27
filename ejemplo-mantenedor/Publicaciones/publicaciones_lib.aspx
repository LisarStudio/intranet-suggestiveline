<script language="C#" runat="server">
public string texto_sql(string valor) { if (valor == null || valor == "") return "null"; return "'" + valor.Replace("'", "''") + "'"; }
public string limpiar_contenido(string html)
{
    if (html == null) return "";
    html = System.Text.RegularExpressions.Regex.Replace(html, @"<script[^>]*>.*?</script\s*>", "", System.Text.RegularExpressions.RegexOptions.IgnoreCase | System.Text.RegularExpressions.RegexOptions.Singleline);
    html = System.Text.RegularExpressions.Regex.Replace(html, @"<style[^>]*>.*?</style\s*>", "", System.Text.RegularExpressions.RegexOptions.IgnoreCase | System.Text.RegularExpressions.RegexOptions.Singleline);
    html = System.Text.RegularExpressions.Regex.Replace(html, @"\s+on[a-z]+\s*=\s*(['""][^'""]*['""]|[^\s>]+)", "", System.Text.RegularExpressions.RegexOptions.IgnoreCase);
    html = System.Text.RegularExpressions.Regex.Replace(html, @"javascript\s*:", "", System.Text.RegularExpressions.RegexOptions.IgnoreCase);
    return html;
}

public string search_publicaciones(string titulo, string idtema, string publicado)
{
    StringBuilder sql = new StringBuilder("select p.IdPublicacion, p.IdTema, t.Nombre as TemaNombre, p.Titulo, p.Resumen, p.RutaJson, p.IdUsuarioCreador, u.Nombre as UsuarioNombre, p.Publicado, convert(varchar(19), p.FechaCreacion, 120) as FechaCreacion, convert(varchar(19), p.FechaModificacion, 120) as FechaModificacion from dbo.Publicaciones p left join dbo.Temas t on t.IdTema=p.IdTema inner join dbo.Usuarios u on u.IdUsuario=p.IdUsuarioCreador where 1=1 ");
    if (!String.IsNullOrEmpty(titulo))
    {
        string[] palabras = System.Text.RegularExpressions.Regex.Split(titulo.Trim(), @"\s+");
        sql.Append("and (1=0 ");
        foreach (string palabra in palabras) if (!String.IsNullOrEmpty(palabra)) sql.Append("or lower(p.Titulo) like lower(" + texto_sql("%" + palabra + "%") + ") or lower(p.Resumen) like lower(" + texto_sql("%" + palabra + "%") + ") ");
        sql.Append(") ");
    }
    if (!String.IsNullOrEmpty(idtema)) sql.Append("and p.IdTema=" + valida_datof(idtema) + " ");
    if (publicado == "0" || publicado == "1") sql.Append("and p.Publicado=" + publicado + " ");
    sql.Append("order by p.FechaCreacion desc, p.IdPublicacion desc");
    return query(sql.ToString(), new OleDbConnection(gstrconexion), null);
}

public string search_publicacion_id(string id)
{
    string sql = "select p.IdPublicacion, p.IdTema, p.Titulo, p.Resumen, p.RutaJson, p.IdUsuarioCreador, p.Publicado, convert(varchar(19), p.FechaCreacion, 120) as FechaCreacion, convert(varchar(19), p.FechaModificacion, 120) as FechaModificacion from dbo.Publicaciones p where p.IdPublicacion=" + valida_datof(id);
    return query(sql, new OleDbConnection(gstrconexion), null);
}

public string search_temas_publicacion() { return query("select IdTema, Nombre from dbo.Temas order by Nombre, IdTema", new OleDbConnection(gstrconexion), null).Replace("<tabla>", "<temas>").Replace("</tabla>", "</temas>"); }
public string search_usuarios_publicacion() { return query("select IdUsuario, Nombre from dbo.Usuarios where Activo=1 order by Nombre, IdUsuario", new OleDbConnection(gstrconexion), null).Replace("<tabla>", "<usuarios>").Replace("</tabla>", "</usuarios>"); }
public string search_areas_publicacion() { return query("select IdArea, Nombre from dbo.Areas order by Nombre, IdArea", new OleDbConnection(gstrconexion), null).Replace("<tabla>", "<areas>").Replace("</tabla>", "</areas>"); }
public string search_areas_de_publicacion(string id) { return query("select IdArea from dbo.PublicacionesAreas where IdPublicacion=" + valida_datof(id), new OleDbConnection(gstrconexion), null).Replace("<tabla>", "<areaspublicacion>").Replace("</tabla>", "</areaspublicacion>"); }
public string search_archivos_publicacion(string id) { return query("select IdArchivo, IdPublicacion, NombreArchivo, RutaArchivo, TipoArchivo, EsPortada from dbo.PublicacionArchivos where IdPublicacion=" + valida_datof(id) + " order by EsPortada desc, IdArchivo desc", new OleDbConnection(gstrconexion), null).Replace("<tabla>", "<archivos>").Replace("</tabla>", "</archivos>"); }
public string search_archivo_id(string id) { return query("select IdArchivo, IdPublicacion, NombreArchivo, RutaArchivo, TipoArchivo, EsPortada from dbo.PublicacionArchivos where IdArchivo=" + valida_datof(id), new OleDbConnection(gstrconexion), null); }

public void insertar_archivo(string idpublicacion, string nombre, string ruta, string tipo, string portada)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion); conn.Open(); OleDbTransaction tran = conn.BeginTransaction();
    try { if (portada == "1") update("update dbo.PublicacionArchivos set EsPortada=0 where IdPublicacion=" + valida_datof(idpublicacion), conn, tran); update("insert into dbo.PublicacionArchivos (IdPublicacion,NombreArchivo,RutaArchivo,TipoArchivo,EsPortada) values (" + valida_datof(idpublicacion) + "," + texto_sql(nombre) + "," + texto_sql(ruta) + "," + texto_sql(tipo) + "," + (portada == "1" ? "1" : "0") + ")", conn, tran); tran.Commit(); }
    catch { try { tran.Rollback(); } catch {} throw; } finally { conn.Close(); }
}

public void marcar_portada(string idarchivo, string idpublicacion)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion); conn.Open(); OleDbTransaction tran = conn.BeginTransaction();
    try { update("update dbo.PublicacionArchivos set EsPortada=0 where IdPublicacion=" + valida_datof(idpublicacion), conn, tran); update("update dbo.PublicacionArchivos set EsPortada=1 where IdArchivo=" + valida_datof(idarchivo) + " and IdPublicacion=" + valida_datof(idpublicacion) + " and TipoArchivo='IMAGEN'", conn, tran); tran.Commit(); }
    catch { try { tran.Rollback(); } catch {} throw; } finally { conn.Close(); }
}

public void eliminar_archivo(string idarchivo, string idpublicacion)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion); conn.Open(); OleDbTransaction tran = conn.BeginTransaction();
    try { update("delete from dbo.PublicacionArchivos where IdArchivo=" + valida_datof(idarchivo) + " and IdPublicacion=" + valida_datof(idpublicacion), conn, tran); tran.Commit(); }
    catch { try { tran.Rollback(); } catch {} throw; } finally { conn.Close(); }
}

public int insertar_publicacion(string idtema, string titulo, string resumen, string ruta, string idusuario, string publicado)
{
    string sql = "insert into dbo.Publicaciones (IdTema,Titulo,Resumen,RutaJson,IdUsuarioCreador,Publicado) values (" + (String.IsNullOrEmpty(idtema) ? "null" : valida_datof(idtema)) + "," + texto_sql(titulo) + "," + texto_sql(resumen) + "," + texto_sql(ruta) + "," + valida_datof(idusuario) + "," + (publicado == "1" ? "1" : "0") + "); select cast(scope_identity() as int) as IdPublicacion";
    XmlDocument xml = new XmlDocument(); xml.LoadXml(query(sql, new OleDbConnection(gstrconexion), null));
    return Int32.Parse(xml.SelectSingleNode("tabla/fila/IdPublicacion").InnerText);
}

public void modifica_publicacion(string id, string idtema, string titulo, string resumen, string ruta, string idusuario, string publicado)
{
    string sql = "update dbo.Publicaciones set IdTema=" + (String.IsNullOrEmpty(idtema) ? "null" : valida_datof(idtema)) + ", Titulo=" + texto_sql(titulo) + ", Resumen=" + texto_sql(resumen) + ", RutaJson=" + texto_sql(ruta) + ", IdUsuarioCreador=" + valida_datof(idusuario) + ", Publicado=" + (publicado == "1" ? "1" : "0") + ", FechaModificacion=SYSDATETIME() where IdPublicacion=" + valida_datof(id);
    OleDbConnection conn = new OleDbConnection(gstrconexion); conn.Open();
    try { update(sql, conn, null); } finally { conn.Close(); }
}

public void guardar_areas_publicacion(string idpublicacion, string[] areas)
{
    OleDbConnection conn = new OleDbConnection(gstrconexion); conn.Open(); OleDbTransaction tran = conn.BeginTransaction();
    try
    {
        update("delete from dbo.PublicacionesAreas where IdPublicacion=" + valida_datof(idpublicacion), conn, tran);
        if (areas != null)
        {
            foreach (string area in areas)
            {
                if (!String.IsNullOrEmpty(area) && System.Text.RegularExpressions.Regex.IsMatch(area, "^\\d+$"))
                    update("insert into dbo.PublicacionesAreas (IdPublicacion,IdArea) values (" + valida_datof(idpublicacion) + "," + valida_datof(area) + ")", conn, tran);
            }
        }
        tran.Commit();
    }
    catch { try { tran.Rollback(); } catch {} throw; }
    finally { conn.Close(); }
}
</script>

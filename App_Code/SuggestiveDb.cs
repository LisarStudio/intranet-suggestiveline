using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.IO;
using System.Text;
using System.Web;

namespace SuggestiveLine
{
    public class CancionModel
    {
        public int Id { get; set; }
        public string Titulo { get; set; }
        public string Estado { get; set; }
        public int Bpm { get; set; }
        public string Tonalidad { get; set; }
        public string Descripcion { get; set; }
        public DateTime FechaCreacion { get; set; }
        public double ProgresoGeneral { get; set; }
    }

    public class ProgresoUsuarioModel
    {
        public int Id { get; set; }
        public int CancionId { get; set; }
        public int UsuarioId { get; set; }
        public string UsuarioNombre { get; set; }
        public int Progreso { get; set; }
        public DateTime FechaActualizacion { get; set; }
    }

    public class PistaModel
    {
        public int Id { get; set; }
        public int CancionId { get; set; }
        public string CancionTitulo { get; set; }
        public string Nombre { get; set; }
        public string NombreArchivo { get; set; }
        public string RutaArchivo { get; set; }
        public string Extension { get; set; }
        public long Tamano { get; set; }
        public string Descripcion { get; set; }
        public int UsuarioId { get; set; }
        public string UsuarioNombre { get; set; }
        public DateTime FechaCreacion { get; set; }

        public string TamanoFormateado
        {
            get
            {
                if (Tamano < 1024) return Tamano + " B";
                if (Tamano < 1024 * 1024) return (Tamano / 1024.0).ToString("0.0") + " KB";
                return (Tamano / (1024.0 * 1024.0)).ToString("0.0") + " MB";
            }
        }
    }

    public class ContenidoEstudioModel
    {
        public int Id { get; set; }
        public int? CancionId { get; set; }
        public string CancionTitulo { get; set; }
        public string Titulo { get; set; }
        public string Tipo { get; set; } // DOCUMENTO, IMAGEN, AUDIO, ARCHIVO, ENLACE, NOTA
        public string RutaOUrl { get; set; }
        public string Descripcion { get; set; }
        public int UsuarioId { get; set; }
        public string UsuarioNombre { get; set; }
        public DateTime FechaCreacion { get; set; }
    }

    public class CronogramaModel
    {
        public int Id { get; set; }
        public string TipoEvento { get; set; } // Ensayo, Show / Concierto, Grabación, Reunión, Otro
        public string Titulo { get; set; }
        public string Fecha { get; set; } // YYYY-MM-DD
        public string Hora { get; set; }
        public string Lugar { get; set; }
        public string Descripcion { get; set; }
        public int UsuarioCreadorId { get; set; }
        public string UsuarioCreadorNombre { get; set; }
        public DateTime FechaCreacion { get; set; }
    }

    public static class SuggestiveDb
    {
        private static string ConnectionString
        {
            get
            {
                return @"provider=sqloledb.1; user id=desarrollo; initial catalog=rjc_intranet; pwd=Sh29t*d7; data source=localhost\SQLEXPRESS";
            }
        }

        private static string DataFolder
        {
            get
            {
                string path = HttpContext.Current.Server.MapPath("~/App_Data/suggestive_store");
                if (!Directory.Exists(path)) Directory.CreateDirectory(path);
                return path;
            }
        }

        public static bool IsDbAvailable()
        {
            try
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    return true;
                }
            }
            catch
            {
                return false;
            }
        }

        // --- CANCIONES ---
        public static List<CancionModel> GetCanciones()
        {
            List<CancionModel> list = new List<CancionModel>();
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "SELECT Id, Titulo, Estado, ISNULL(Bpm,0) as Bpm, ISNULL(Tonalidad,'') as Tonalidad, ISNULL(Descripcion,'') as Descripcion, FechaCreacion FROM dbo.Canciones ORDER BY Id ASC";
                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    using (OleDbDataReader r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            CancionModel c = new CancionModel
                            {
                                Id = Convert.ToInt32(r["Id"]),
                                Titulo = Convert.ToString(r["Titulo"]),
                                Estado = Convert.ToString(r["Estado"]),
                                Bpm = Convert.ToInt32(r["Bpm"]),
                                Tonalidad = Convert.ToString(r["Tonalidad"]),
                                Descripcion = Convert.ToString(r["Descripcion"]),
                                FechaCreacion = Convert.ToDateTime(r["FechaCreacion"])
                            };
                            c.ProgresoGeneral = CalculateProgresoGeneral(c.Id);
                            list.Add(c);
                        }
                    }
                }
            }
            else
            {
                list = ReadJsonStore<CancionModel>("canciones.json");
                if (list.Count == 0)
                {
                    list.Add(new CancionModel { Id = 1, Titulo = "Hold Me Close in the Hurricane", Estado = "En Ensayo", Bpm = 124, Tonalidad = "Am", Descripcion = "Tema principal del nuevo álbum de Suggestive Line.", FechaCreacion = DateTime.Now });
                    list.Add(new CancionModel { Id = 2, Titulo = "The Samsara Experiment", Estado = "Lista", Bpm = 118, Tonalidad = "Em", Descripcion = "Sencillo promocional con sintetizadores y guitarras rítmicas.", FechaCreacion = DateTime.Now });
                    list.Add(new CancionModel { Id = 3, Titulo = "Angel of Death", Estado = "Grabación", Bpm = 130, Tonalidad = "C#m", Descripcion = "Pista intensa con percusión y armonías de voz.", FechaCreacion = DateTime.Now });
                    SaveJsonStore("canciones.json", list);
                }
                foreach (var c in list)
                {
                    c.ProgresoGeneral = CalculateProgresoGeneral(c.Id);
                }
            }
            return list;
        }

        public static CancionModel GetCancionById(int id)
        {
            var canciones = GetCanciones();
            foreach (var c in canciones)
            {
                if (c.Id == id) return c;
            }
            return null;
        }

        public static int SaveCancion(int id, string titulo, string estado, int bpm, string tonalidad, string descripcion)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    if (id == 0)
                    {
                        string sql = "INSERT INTO dbo.Canciones (Titulo, Estado, Bpm, Tonalidad, Descripcion, FechaCreacion) VALUES (?, ?, ?, ?, ?, GETDATE())";
                        using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                        {
                            cmd.Parameters.AddWithValue("@Titulo", titulo);
                            cmd.Parameters.AddWithValue("@Estado", estado);
                            cmd.Parameters.AddWithValue("@Bpm", bpm);
                            cmd.Parameters.AddWithValue("@Tonalidad", tonalidad);
                            cmd.Parameters.AddWithValue("@Descripcion", descripcion);
                            cmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string sql = "UPDATE dbo.Canciones SET Titulo=?, Estado=?, Bpm=?, Tonalidad=?, Descripcion=? WHERE Id=?";
                        using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                        {
                            cmd.Parameters.AddWithValue("@Titulo", titulo);
                            cmd.Parameters.AddWithValue("@Estado", estado);
                            cmd.Parameters.AddWithValue("@Bpm", bpm);
                            cmd.Parameters.AddWithValue("@Tonalidad", tonalidad);
                            cmd.Parameters.AddWithValue("@Descripcion", descripcion);
                            cmd.Parameters.AddWithValue("@Id", id);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }
            }
            else
            {
                var list = GetCanciones();
                if (id == 0)
                {
                    int nextId = 1;
                    foreach (var c in list) if (c.Id >= nextId) nextId = c.Id + 1;
                    list.Add(new CancionModel { Id = nextId, Titulo = titulo, Estado = estado, Bpm = bpm, Tonalidad = tonalidad, Descripcion = descripcion, FechaCreacion = DateTime.Now });
                }
                else
                {
                    foreach (var c in list)
                    {
                        if (c.Id == id)
                        {
                            c.Titulo = titulo; c.Estado = estado; c.Bpm = bpm; c.Tonalidad = tonalidad; c.Descripcion = descripcion;
                        }
                    }
                }
                SaveJsonStore("canciones.json", list);
            }
            return id;
        }

        public static void DeleteCancion(int id)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    using (OleDbCommand cmd = new OleDbCommand("DELETE FROM dbo.Canciones WHERE Id=?", conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var list = GetCanciones();
                list.RemoveAll(x => x.Id == id);
                SaveJsonStore("canciones.json", list);
            }
        }

        // --- PROGRESO INDIVIDUAL Y GENERAL ---
        public static List<ProgresoUsuarioModel> GetProgresosByCancion(int cancionId)
        {
            List<ProgresoUsuarioModel> list = new List<ProgresoUsuarioModel>();
            List<Tuple<int, string>> integrantes = GetIntegrantes();

            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    foreach (var member in integrantes)
                    {
                        int usuarioId = member.Item1;
                        string usuarioNombre = member.Item2;
                        int progVal = 0;
                        DateTime fAct = DateTime.Now;
                        int progId = 0;

                        string sql = "SELECT Id, Progreso, FechaActualizacion FROM dbo.ProgresoCancionUsuario WHERE CancionId=? AND UsuarioId=?";
                        using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                        {
                            cmd.Parameters.AddWithValue("@CancionId", cancionId);
                            cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);
                            using (OleDbDataReader r = cmd.ExecuteReader())
                            {
                                if (r.Read())
                                {
                                    progId = Convert.ToInt32(r["Id"]);
                                    progVal = Convert.ToInt32(r["Progreso"]);
                                    fAct = Convert.ToDateTime(r["FechaActualizacion"]);
                                }
                            }
                        }
                        list.Add(new ProgresoUsuarioModel
                        {
                            Id = progId,
                            CancionId = cancionId,
                            UsuarioId = usuarioId,
                            UsuarioNombre = usuarioNombre,
                            Progreso = progVal,
                            FechaActualizacion = fAct
                        });
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<ProgresoUsuarioModel>("progresos.json");
                if (store.Count == 0)
                {
                    // Sembrar progresos iniciales
                    store.Add(new ProgresoUsuarioModel { Id = 1, CancionId = 1, UsuarioId = 1, UsuarioNombre = "Peter Pareja", Progreso = 80, FechaActualizacion = DateTime.Now });
                    store.Add(new ProgresoUsuarioModel { Id = 2, CancionId = 1, UsuarioId = 2, UsuarioNombre = "Carlos Bass (Integrante 2)", Progreso = 60, FechaActualizacion = DateTime.Now });
                    store.Add(new ProgresoUsuarioModel { Id = 3, CancionId = 1, UsuarioId = 3, UsuarioNombre = "Maria Drums (Integrante 3)", Progreso = 100, FechaActualizacion = DateTime.Now });
                    SaveJsonStore("progresos.json", store);
                }

                foreach (var member in integrantes)
                {
                    var found = store.Find(x => x.CancionId == cancionId && x.UsuarioId == member.Item1);
                    if (found != null)
                    {
                        found.UsuarioNombre = member.Item2;
                        list.Add(found);
                    }
                    else
                    {
                        list.Add(new ProgresoUsuarioModel
                        {
                            Id = 0,
                            CancionId = cancionId,
                            UsuarioId = member.Item1,
                            UsuarioNombre = member.Item2,
                            Progreso = 0,
                            FechaActualizacion = DateTime.Now
                        });
                    }
                }
            }
            return list;
        }

        public static double CalculateProgresoGeneral(int cancionId)
        {
            var list = GetProgresosByCancion(cancionId);
            if (list.Count == 0) return 0;
            double sum = 0;
            foreach (var item in list) sum += item.Progreso;
            return Math.Round(sum / list.Count, 1);
        }

        public static void UpdateProgresoUsuario(int cancionId, int usuarioId, int progreso)
        {
            if (progreso < 0) progreso = 0;
            if (progreso > 100) progreso = 100;

            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string checkSql = "SELECT COUNT(*) FROM dbo.ProgresoCancionUsuario WHERE CancionId=? AND UsuarioId=?";
                    bool exists = false;
                    using (OleDbCommand cmd = new OleDbCommand(checkSql, conn))
                    {
                        cmd.Parameters.AddWithValue("@CancionId", cancionId);
                        cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);
                        exists = Convert.ToInt32(cmd.ExecuteScalar()) > 0;
                    }

                    if (exists)
                    {
                        string updateSql = "UPDATE dbo.ProgresoCancionUsuario SET Progreso=?, FechaActualizacion=GETDATE() WHERE CancionId=? AND UsuarioId=?";
                        using (OleDbCommand cmd = new OleDbCommand(updateSql, conn))
                        {
                            cmd.Parameters.AddWithValue("@Progreso", progreso);
                            cmd.Parameters.AddWithValue("@CancionId", cancionId);
                            cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);
                            cmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        string insertSql = "INSERT INTO dbo.ProgresoCancionUsuario (CancionId, UsuarioId, Progreso, FechaActualizacion) VALUES (?, ?, ?, GETDATE())";
                        using (OleDbCommand cmd = new OleDbCommand(insertSql, conn))
                        {
                            cmd.Parameters.AddWithValue("@CancionId", cancionId);
                            cmd.Parameters.AddWithValue("@UsuarioId", usuarioId);
                            cmd.Parameters.AddWithValue("@Progreso", progreso);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<ProgresoUsuarioModel>("progresos.json");
                var item = store.Find(x => x.CancionId == cancionId && x.UsuarioId == usuarioId);
                if (item != null)
                {
                    item.Progreso = progreso;
                    item.FechaActualizacion = DateTime.Now;
                }
                else
                {
                    int nextId = store.Count + 1;
                    store.Add(new ProgresoUsuarioModel
                    {
                        Id = nextId,
                        CancionId = cancionId,
                        UsuarioId = usuarioId,
                        UsuarioNombre = GetNombreUsuario(usuarioId),
                        Progreso = progreso,
                        FechaActualizacion = DateTime.Now
                    });
                }
                SaveJsonStore("progresos.json", store);
            }
        }

        // --- PISTAS ---
        public static List<PistaModel> GetPistas(int? cancionId = null)
        {
            List<PistaModel> list = new List<PistaModel>();
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "SELECT p.Id, p.CancionId, c.Titulo as CancionTitulo, p.Nombre, p.NombreArchivo, p.RutaArchivo, p.Extension, p.Tamano, ISNULL(p.Descripcion,'') as Descripcion, p.UsuarioId, ISNULL(u.Nombre,'Usuario') as UsuarioNombre, p.FechaCreacion FROM dbo.Pistas p INNER JOIN dbo.Canciones c ON c.Id = p.CancionId LEFT JOIN dbo.Usuarios u ON u.IdUsuario = p.UsuarioId";
                    if (cancionId.HasValue && cancionId.Value > 0)
                        sql += " WHERE p.CancionId = " + cancionId.Value;
                    sql += " ORDER BY p.Id DESC";

                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    using (OleDbDataReader r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            list.Add(new PistaModel
                            {
                                Id = Convert.ToInt32(r["Id"]),
                                CancionId = Convert.ToInt32(r["CancionId"]),
                                CancionTitulo = Convert.ToString(r["CancionTitulo"]),
                                Nombre = Convert.ToString(r["Nombre"]),
                                NombreArchivo = Convert.ToString(r["NombreArchivo"]),
                                RutaArchivo = Convert.ToString(r["RutaArchivo"]),
                                Extension = Convert.ToString(r["Extension"]),
                                Tamano = Convert.ToInt64(r["Tamano"]),
                                Descripcion = Convert.ToString(r["Descripcion"]),
                                UsuarioId = Convert.ToInt32(r["UsuarioId"]),
                                UsuarioNombre = Convert.ToString(r["UsuarioNombre"]),
                                FechaCreacion = Convert.ToDateTime(r["FechaCreacion"])
                            });
                        }
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<PistaModel>("pistas.json");
                if (store.Count == 0)
                {
                    // Sembrar los stems extraídos de los zips por canción
                    // Song 1: Hold Me Close in the Hurricane
                    store.Add(new PistaModel { Id = 1, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "0 Lead Vocals (Voz Principal)", NombreArchivo = "0 Lead Vocals.mp3", RutaArchivo = "~/uploads/pistas/1/0 Lead Vocals.mp3", Extension = ".mp3", Tamano = 2369396, Descripcion = "Stem de Voz Principal en alta resolución.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 2, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "1 Backing Vocals (Coros)", NombreArchivo = "1 Backing Vocals.mp3", RutaArchivo = "~/uploads/pistas/1/1 Backing Vocals.mp3", Extension = ".mp3", Tamano = 1838636, Descripcion = "Stem de Armonías de voces secundarias.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 3, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "2 Drums (Batería Completa)", NombreArchivo = "2 Drums.mp3", RutaArchivo = "~/uploads/pistas/1/2 Drums.mp3", Extension = ".mp3", Tamano = 4289756, Descripcion = "Stem de Batería y percusión rítmica.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 4, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "3 Bass (Bajo Rítmico)", NombreArchivo = "3 Bass.mp3", RutaArchivo = "~/uploads/pistas/1/3 Bass.mp3", Extension = ".mp3", Tamano = 2802116, Descripcion = "Stem de Bajo eléctrico grabado directo.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 5, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "4 Guitar (Guitarras Lead & Solos)", NombreArchivo = "4 Guitar.mp3", RutaArchivo = "~/uploads/pistas/1/4 Guitar.mp3", Extension = ".mp3", Tamano = 4175444, Descripcion = "Stem de Guitarras rítmicas y arreglos de solos.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 6, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "5 Synth (Sintetizadores)", NombreArchivo = "5 Synth.mp3", RutaArchivo = "~/uploads/pistas/1/5 Synth.mp3", Extension = ".mp3", Tamano = 3355052, Descripcion = "Stem de Arpegiadores y sintetizadores de fondo.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 7, CancionId = 1, CancionTitulo = "Hold Me Close in the Hurricane", Nombre = "6 Other (Efectos & Secuencias)", NombreArchivo = "6 Other.mp3", RutaArchivo = "~/uploads/pistas/1/6 Other.mp3", Extension = ".mp3", Tamano = 1396436, Descripcion = "Pistas de soporte y efectos adicionales.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });

                    // Song 2: The Samsara Experiment
                    store.Add(new PistaModel { Id = 8, CancionId = 2, CancionTitulo = "The Samsara Experiment", Nombre = "Pista Demo Principal (Idea 3.2.0)", NombreArchivo = "idea 3.2.0 2.mp3", RutaArchivo = "~/uploads/pistas/2/idea 3.2.0 2.mp3", Extension = ".mp3", Tamano = 3915150, Descripcion = "Maqueta de referencia para The Samsara Experiment.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });

                    // Song 3: Angel of Death
                    store.Add(new PistaModel { Id = 9, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "0 Lead Vocals (Voz 4)", NombreArchivo = "0 Lead Vocals.mp3", RutaArchivo = "~/uploads/pistas/3/0 Lead Vocals.mp3", Extension = ".mp3", Tamano = 3496220, Descripcion = "Stem de Voz Lead para Angel of Death.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 10, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "1 Backing Vocals (Coros & Voces)", NombreArchivo = "1 Backing Vocals.mp3", RutaArchivo = "~/uploads/pistas/3/1 Backing Vocals.mp3", Extension = ".mp3", Tamano = 2043884, Descripcion = "Stem de voces secundarias y coros armónicos.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 11, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "2 Drums (Batería Densa)", NombreArchivo = "2 Drums.mp3", RutaArchivo = "~/uploads/pistas/3/2 Drums.mp3", Extension = ".mp3", Tamano = 5228468, Descripcion = "Stem de batería intensa y cortes de ritmo.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 12, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "3 Bass (Línea de Bajo)", NombreArchivo = "3 Bass.mp3", RutaArchivo = "~/uploads/pistas/3/3 Bass.mp3", Extension = ".mp3", Tamano = 3612572, Descripcion = "Stem de bajo distorsionado.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 13, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "4 Guitar (Guitarras Pesadas)", NombreArchivo = "4 Guitar.mp3", RutaArchivo = "~/uploads/pistas/3/4 Guitar.mp3", Extension = ".mp3", Tamano = 2866340, Descripcion = "Stem de riffing de guitarras rítmicas.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 14, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "5 Synth (Teclados Ambientales)", NombreArchivo = "5 Synth.mp3", RutaArchivo = "~/uploads/pistas/3/5 Synth.mp3", Extension = ".mp3", Tamano = 4319636, Descripcion = "Stem de sintetizadores oscuros.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    store.Add(new PistaModel { Id = 15, CancionId = 3, CancionTitulo = "Angel of Death", Nombre = "6 Other (Ambientes & SFX)", NombreArchivo = "6 Other.mp3", RutaArchivo = "~/uploads/pistas/3/6 Other.mp3", Extension = ".mp3", Tamano = 4317308, Descripcion = "Stem de efectos y percusiones secundarias.", UsuarioId = 1, UsuarioNombre = "Peter Pareja", FechaCreacion = DateTime.Now });

                    SaveJsonStore("pistas.json", store);
                }

                if (cancionId.HasValue && cancionId.Value > 0)
                {
                    list = store.FindAll(x => x.CancionId == cancionId.Value);
                }
                else
                {
                    list = store;
                }
            }
            return list;
        }

        public static PistaModel GetPistaById(int id)
        {
            var list = GetPistas(null);
            foreach (var p in list) if (p.Id == id) return p;
            return null;
        }

        public static void AddPista(PistaModel p)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "INSERT INTO dbo.Pistas (CancionId, Nombre, NombreArchivo, RutaArchivo, Extension, Tamano, Descripcion, UsuarioId, FechaCreacion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";
                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@CancionId", p.CancionId);
                        cmd.Parameters.AddWithValue("@Nombre", p.Nombre);
                        cmd.Parameters.AddWithValue("@NombreArchivo", p.NombreArchivo);
                        cmd.Parameters.AddWithValue("@RutaArchivo", p.RutaArchivo);
                        cmd.Parameters.AddWithValue("@Extension", p.Extension);
                        cmd.Parameters.AddWithValue("@Tamano", p.Tamano);
                        cmd.Parameters.AddWithValue("@Descripcion", p.Descripcion ?? "");
                        cmd.Parameters.AddWithValue("@UsuarioId", p.UsuarioId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<PistaModel>("pistas.json");
                int nextId = 1;
                foreach (var item in store) if (item.Id >= nextId) nextId = item.Id + 1;
                p.Id = nextId;
                p.FechaCreacion = DateTime.Now;
                var cancion = GetCancionById(p.CancionId);
                if (cancion != null) p.CancionTitulo = cancion.Titulo;
                store.Add(p);
                SaveJsonStore("pistas.json", store);
            }
        }

        public static void DeletePista(int id)
        {
            PistaModel p = GetPistaById(id);
            if (p != null)
            {
                try
                {
                    string fullPath = HttpContext.Current.Server.MapPath(p.RutaArchivo);
                    if (File.Exists(fullPath)) File.Delete(fullPath);
                }
                catch { }
            }

            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    using (OleDbCommand cmd = new OleDbCommand("DELETE FROM dbo.Pistas WHERE Id=?", conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<PistaModel>("pistas.json");
                store.RemoveAll(x => x.Id == id);
                SaveJsonStore("pistas.json", store);
            }
        }

        // --- CONTENIDO DE ESTUDIO ---
        public static List<ContenidoEstudioModel> GetContenidoEstudio(int? cancionId = null)
        {
            List<ContenidoEstudioModel> list = new List<ContenidoEstudioModel>();
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "SELECT e.Id, e.CancionId, ISNULL(c.Titulo, 'General') as CancionTitulo, e.Titulo, e.Tipo, e.RutaOUrl, ISNULL(e.Descripcion,'') as Descripcion, e.UsuarioId, ISNULL(u.Nombre,'Usuario') as UsuarioNombre, e.FechaCreacion FROM dbo.ContenidoEstudio e LEFT JOIN dbo.Canciones c ON c.Id = e.CancionId LEFT JOIN dbo.Usuarios u ON u.IdUsuario = e.UsuarioId";
                    if (cancionId.HasValue && cancionId.Value > 0)
                        sql += " WHERE e.CancionId = " + cancionId.Value + " OR e.CancionId IS NULL";
                    sql += " ORDER BY e.Id DESC";

                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    using (OleDbDataReader r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            list.Add(new ContenidoEstudioModel
                            {
                                Id = Convert.ToInt32(r["Id"]),
                                CancionId = r["CancionId"] == DBNull.Value ? (int?)null : Convert.ToInt32(r["CancionId"]),
                                CancionTitulo = Convert.ToString(r["CancionTitulo"]),
                                Titulo = Convert.ToString(r["Titulo"]),
                                Tipo = Convert.ToString(r["Tipo"]),
                                RutaOUrl = Convert.ToString(r["RutaOUrl"]),
                                Descripcion = Convert.ToString(r["Descripcion"]),
                                UsuarioId = Convert.ToInt32(r["UsuarioId"]),
                                UsuarioNombre = Convert.ToString(r["UsuarioNombre"]),
                                FechaCreacion = Convert.ToDateTime(r["FechaCreacion"])
                            });
                        }
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<ContenidoEstudioModel>("estudio.json");
                if (cancionId.HasValue && cancionId.Value > 0)
                {
                    list = store.FindAll(x => !x.CancionId.HasValue || x.CancionId.Value == cancionId.Value);
                }
                else
                {
                    list = store;
                }
            }
            return list;
        }

        public static void AddContenidoEstudio(ContenidoEstudioModel item)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "INSERT INTO dbo.ContenidoEstudio (CancionId, Titulo, Tipo, RutaOUrl, Descripcion, UsuarioId, FechaCreacion) VALUES (?, ?, ?, ?, ?, ?, GETDATE())";
                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@CancionId", (object)item.CancionId ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Titulo", item.Titulo);
                        cmd.Parameters.AddWithValue("@Tipo", item.Tipo);
                        cmd.Parameters.AddWithValue("@RutaOUrl", item.RutaOUrl);
                        cmd.Parameters.AddWithValue("@Descripcion", item.Descripcion ?? "");
                        cmd.Parameters.AddWithValue("@UsuarioId", item.UsuarioId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<ContenidoEstudioModel>("estudio.json");
                int nextId = 1;
                foreach (var e in store) if (e.Id >= nextId) nextId = e.Id + 1;
                item.Id = nextId;
                item.FechaCreacion = DateTime.Now;
                if (item.CancionId.HasValue)
                {
                    var c = GetCancionById(item.CancionId.Value);
                    if (c != null) item.CancionTitulo = c.Titulo;
                }
                else
                {
                    item.CancionTitulo = "General";
                }
                store.Add(item);
                SaveJsonStore("estudio.json", store);
            }
        }

        public static void DeleteContenidoEstudio(int id)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    using (OleDbCommand cmd = new OleDbCommand("DELETE FROM dbo.ContenidoEstudio WHERE Id=?", conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<ContenidoEstudioModel>("estudio.json");
                store.RemoveAll(x => x.Id == id);
                SaveJsonStore("estudio.json", store);
            }
        }

        // --- CRONOGRAMA DE BANDA ---
        public static List<CronogramaModel> GetCronograma()
        {
            List<CronogramaModel> list = new List<CronogramaModel>();
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "SELECT c.Id, c.TipoEvento, c.Titulo, CONVERT(VARCHAR(10), c.Fecha, 120) as Fecha, ISNULL(c.Hora,'') as Hora, ISNULL(c.Lugar,'') as Lugar, ISNULL(c.Descripcion,'') as Descripcion, c.UsuarioCreadorId, ISNULL(u.Nombre,'Admin') as UsuarioCreadorNombre, c.FechaCreacion FROM dbo.CronogramaBanda c LEFT JOIN dbo.Usuarios u ON u.IdUsuario = c.UsuarioCreadorId ORDER BY c.Fecha ASC, c.Hora ASC";
                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    using (OleDbDataReader r = cmd.ExecuteReader())
                    {
                        while (r.Read())
                        {
                            list.Add(new CronogramaModel
                            {
                                Id = Convert.ToInt32(r["Id"]),
                                TipoEvento = Convert.ToString(r["TipoEvento"]),
                                Titulo = Convert.ToString(r["Titulo"]),
                                Fecha = Convert.ToString(r["Fecha"]),
                                Hora = Convert.ToString(r["Hora"]),
                                Lugar = Convert.ToString(r["Lugar"]),
                                Descripcion = Convert.ToString(r["Descripcion"]),
                                UsuarioCreadorId = Convert.ToInt32(r["UsuarioCreadorId"]),
                                UsuarioCreadorNombre = Convert.ToString(r["UsuarioCreadorNombre"]),
                                FechaCreacion = Convert.ToDateTime(r["FechaCreacion"])
                            });
                        }
                    }
                }
            }
            else
            {
                list = ReadJsonStore<CronogramaModel>("cronograma.json");
                if (list.Count == 0)
                {
                    list.Add(new CronogramaModel { Id = 1, TipoEvento = "Ensayo", Titulo = "Ensayo General - Nuevo Álbum", Fecha = DateTime.Now.AddDays(2).ToString("yyyy-MM-dd"), Hora = "19:00 - 22:00", Lugar = "Estudio Studio Line", Descripcion = "Repasar repertorio completo y ajustar arreglos de Hold Me Close in the Hurricane.", UsuarioCreadorId = 1, UsuarioCreadorNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    list.Add(new CronogramaModel { Id = 2, TipoEvento = "Show / Concierto", Titulo = "Concierto en Vivo - Club Rock", Fecha = DateTime.Now.AddDays(10).ToString("yyyy-MM-dd"), Hora = "21:30", Lugar = "Club Rock Santiago", Descripcion = "Presentación estelar de Suggestive Line en vivo.", UsuarioCreadorId = 1, UsuarioCreadorNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    list.Add(new CronogramaModel { Id = 3, TipoEvento = "Grabación", Titulo = "Sesión de Grabación de Guitarras", Fecha = DateTime.Now.AddDays(15).ToString("yyyy-MM-dd"), Hora = "15:00", Lugar = "Estudio Principal", Descripcion = "Grabación de tomas definitivas de guitarra rítmica y solos.", UsuarioCreadorId = 1, UsuarioCreadorNombre = "Peter Pareja", FechaCreacion = DateTime.Now });
                    SaveJsonStore("cronograma.json", list);
                }
            }
            return list;
        }

        public static void AddCronograma(CronogramaModel item)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    string sql = "INSERT INTO dbo.CronogramaBanda (TipoEvento, Titulo, Fecha, Hora, Lugar, Descripcion, UsuarioCreadorId, FechaCreacion) VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE())";
                    using (OleDbCommand cmd = new OleDbCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@TipoEvento", item.TipoEvento);
                        cmd.Parameters.AddWithValue("@Titulo", item.Titulo);
                        cmd.Parameters.AddWithValue("@Fecha", item.Fecha);
                        cmd.Parameters.AddWithValue("@Hora", item.Hora ?? "");
                        cmd.Parameters.AddWithValue("@Lugar", item.Lugar ?? "");
                        cmd.Parameters.AddWithValue("@Descripcion", item.Descripcion ?? "");
                        cmd.Parameters.AddWithValue("@UsuarioCreadorId", item.UsuarioCreadorId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<CronogramaModel>("cronograma.json");
                int nextId = 1;
                foreach (var c in store) if (c.Id >= nextId) nextId = c.Id + 1;
                item.Id = nextId;
                item.FechaCreacion = DateTime.Now;
                store.Add(item);
                SaveJsonStore("cronograma.json", store);
            }
        }

        public static void DeleteCronograma(int id)
        {
            if (IsDbAvailable())
            {
                using (OleDbConnection conn = new OleDbConnection(ConnectionString))
                {
                    conn.Open();
                    using (OleDbCommand cmd = new OleDbCommand("DELETE FROM dbo.CronogramaBanda WHERE Id=?", conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            else
            {
                var store = ReadJsonStore<CronogramaModel>("cronograma.json");
                store.RemoveAll(x => x.Id == id);
                SaveJsonStore("cronograma.json", store);
            }
        }

        // --- AUXILIARES ---
        private static List<Tuple<int, string>> GetIntegrantes()
        {
            List<Tuple<int, string>> list = new List<Tuple<int, string>>();
            list.Add(new Tuple<int, string>(1, "Peter Pareja"));
            list.Add(new Tuple<int, string>(2, "Carlos Bass (Integrante 2)"));
            list.Add(new Tuple<int, string>(3, "Maria Drums (Integrante 3)"));
            return list;
        }

        private static string GetNombreUsuario(int id)
        {
            foreach (var t in GetIntegrantes()) if (t.Item1 == id) return t.Item2;
            return "Integrante " + id;
        }

        private static List<T> ReadJsonStore<T>(string filename)
        {
            try
            {
                string path = Path.Combine(DataFolder, filename);
                if (!File.Exists(path)) return new List<T>();
                string json = File.ReadAllText(path, Encoding.UTF8);
                System.Web.Script.Serialization.JavaScriptSerializer ser = new System.Web.Script.Serialization.JavaScriptSerializer();
                return ser.Deserialize<List<T>>(json) ?? new List<T>();
            }
            catch
            {
                return new List<T>();
            }
        }

        private static void SaveJsonStore<T>(string filename, List<T> list)
        {
            try
            {
                string path = Path.Combine(DataFolder, filename);
                System.Web.Script.Serialization.JavaScriptSerializer ser = new System.Web.Script.Serialization.JavaScriptSerializer();
                string json = ser.Serialize(list);
                File.WriteAllText(path, json, Encoding.UTF8);
            }
            catch { }
        }
    }
}

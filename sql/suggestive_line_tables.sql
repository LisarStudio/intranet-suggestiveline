-- Script de creación de tablas y datos iniciales para Intranet Suggestive Line
-- No realiza cambios destructivos sobre la BD existente.

SET NOCOUNT ON;

-- 1. Tabla Canciones
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Canciones]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.Canciones (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Titulo NVARCHAR(255) NOT NULL,
        Estado NVARCHAR(50) NOT NULL DEFAULT 'En Ensayo',
        Bpm INT NULL,
        Tonalidad NVARCHAR(50) NULL,
        Descripcion NVARCHAR(MAX) NULL,
        FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
    );
END;

-- 2. Tabla ProgresoCancionUsuario
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProgresoCancionUsuario]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.ProgresoCancionUsuario (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        CancionId INT NOT NULL,
        UsuarioId INT NOT NULL,
        Progreso INT NOT NULL DEFAULT 0,
        FechaActualizacion DATETIME NOT NULL DEFAULT GETDATE(),
        CONSTRAINT UQ_Progreso_Cancion_Usuario UNIQUE (CancionId, UsuarioId)
    );
END;

-- 3. Tabla Pistas
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Pistas]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.Pistas (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        CancionId INT NOT NULL,
        Nombre NVARCHAR(255) NOT NULL,
        NombreArchivo NVARCHAR(255) NOT NULL,
        RutaArchivo NVARCHAR(500) NOT NULL,
        Extension NVARCHAR(50) NOT NULL,
        Tamano BIGINT NOT NULL DEFAULT 0,
        Descripcion NVARCHAR(MAX) NULL,
        UsuarioId INT NOT NULL,
        FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
    );
END;

-- 4. Tabla ContenidoEstudio
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ContenidoEstudio]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.ContenidoEstudio (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        CancionId INT NULL,
        Titulo NVARCHAR(255) NOT NULL,
        Tipo NVARCHAR(50) NOT NULL, -- 'DOCUMENTO', 'IMAGEN', 'AUDIO', 'ARCHIVO', 'ENLACE', 'NOTA'
        RutaOUrl NVARCHAR(500) NOT NULL,
        Descripcion NVARCHAR(MAX) NULL,
        UsuarioId INT NOT NULL,
        FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
    );
END;

-- 5. Tabla CronogramaBanda
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CronogramaBanda]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.CronogramaBanda (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        TipoEvento NVARCHAR(50) NOT NULL DEFAULT 'Ensayo',
        Titulo NVARCHAR(255) NOT NULL,
        Fecha DATE NOT NULL,
        Hora NVARCHAR(50) NULL,
        Lugar NVARCHAR(255) NULL,
        Descripcion NVARCHAR(MAX) NULL,
        UsuarioCreadorId INT NOT NULL,
        FechaCreacion DATETIME NOT NULL DEFAULT GETDATE()
    );
END;

-- 6. Insertar usuarios demo para Suggestive Line si no existen en dbo.Usuarios
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Usuarios]') AND type in (N'U'))
BEGIN
    IF NOT EXISTS (SELECT 1 FROM dbo.Usuarios WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'peter@suggestiveline.com')
        INSERT INTO dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo)
        VALUES ('peter@suggestiveline.com', 'Peter Pareja', '1234', 'P', 1);

    IF NOT EXISTS (SELECT 1 FROM dbo.Usuarios WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'integrante2@suggestiveline.com')
        INSERT INTO dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo)
        VALUES ('integrante2@suggestiveline.com', 'Carlos Bass', '1234', 'LECTOR', 1);

    IF NOT EXISTS (SELECT 1 FROM dbo.Usuarios WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'integrante3@suggestiveline.com')
        INSERT INTO dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo)
        VALUES ('integrante3@suggestiveline.com', 'Maria Drums', '1234', 'LECTOR', 1);
END;

-- 7. Datos de prueba para canciones
IF NOT EXISTS (SELECT 1 FROM dbo.Canciones WHERE Titulo = 'Hold Me Close in the Hurricane')
BEGIN
    INSERT INTO dbo.Canciones (Titulo, Estado, Bpm, Tonalidad, Descripcion)
    VALUES ('Hold Me Close in the Hurricane', 'En Ensayo', 124, 'Am', 'Tema principal del nuevo álbum de Suggestive Line.');

    INSERT INTO dbo.Canciones (Titulo, Estado, Bpm, Tonalidad, Descripcion)
    VALUES ('Neon Nights', 'Lista', 118, 'Em', 'Sencillo promocional con sintetizadores y guitarras rítmicas.');

    INSERT INTO dbo.Canciones (Titulo, Estado, Bpm, Tonalidad, Descripcion)
    VALUES ('Midnight Echoes', 'Grabación', 130, 'C#m', 'Pista acústica con percusión intensa.');
END;

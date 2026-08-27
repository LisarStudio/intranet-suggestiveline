-- Usuarios administradores RJC.
-- Ejecutar en la base rjc_intranet, instancia localhost\SQLEXPRESS.
-- Es idempotente: actualiza los usuarios si ya existen y no los duplica.
SET NOCOUNT ON;
BEGIN TRANSACTION;
BEGIN TRY
    IF EXISTS (SELECT 1 FROM dbo.Usuarios WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'raul@programadecontabilidad.cl')
        UPDATE dbo.Usuarios SET Nombre = 'Raul Cordero', PasswordHash = '1234', TipoUsuario = 'P', Activo = 1
        WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'raul@programadecontabilidad.cl';
    ELSE
        INSERT INTO dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo)
        VALUES ('raul@programadecontabilidad.cl', 'Raul Cordero', '1234', 'P', 1);

    IF EXISTS (SELECT 1 FROM dbo.Usuarios WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'peter@programadecontabilidad.cl')
        UPDATE dbo.Usuarios SET Nombre = 'Peter Pareja', PasswordHash = '1234', TipoUsuario = 'P', Activo = 1
        WHERE LOWER(LTRIM(RTRIM(Usuario))) = 'peter@programadecontabilidad.cl';
    ELSE
        INSERT INTO dbo.Usuarios (Usuario, Nombre, PasswordHash, TipoUsuario, Activo)
        VALUES ('peter@programadecontabilidad.cl', 'Peter Pareja', '1234', 'P', 1);

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT IdUsuario, Usuario, Nombre, TipoUsuario, Activo
FROM dbo.Usuarios
WHERE LOWER(LTRIM(RTRIM(Usuario))) IN ('raul@programadecontabilidad.cl', 'peter@programadecontabilidad.cl');

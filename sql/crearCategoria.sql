USE [SmartSalesDB]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_crearCategoria]
    @nombre VARCHAR(50),
    @IDUnidadMedida INT,
    @MsjError VARCHAR(100) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        INSERT INTO Categoria(nombreCategoria, IDUnidadMedida)
        VALUES (@nombre, @IDUnidadMedida);

        SET @MsjError = 'Registro insertado correctamente';
    END TRY
    BEGIN CATCH
        SET @MsjError = ERROR_MESSAGE();
    END CATCH
END
GO

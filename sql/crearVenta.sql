USE [SmartSalesDB]
GO
/** Object:  StoredProcedure [dbo].[sp_crearVenta]    Script Date: 12/08/2025 10:04:10 p. m. **/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_crearVenta]
    @NumeroVenta VARCHAR(10),
    @IdUsuarioRegistro INT,
    @NombreCliente VARCHAR(60),
    @PrecioTotal DECIMAL(10,2),
    @PagoCon DECIMAL(10,2),
    @Cambio DECIMAL(10,2),
    @Mensaje VARCHAR(100) OUTPUT
AS
BEGIN
    SET @Mensaje = ''
    BEGIN TRY
        INSERT INTO venta (NumeroVenta, IdUsuarioRegistro, NombreCliente, PrecioTotal, 
                           PagoCon, Cambio, FechaRegistro, Activo)
        VALUES (@NumeroVenta, @IdUsuarioRegistro, @NombreCliente, @PrecioTotal, 
                @PagoCon, @Cambio, GETDATE(), 1);

        SET @Mensaje = 'Venta registrada correctamente.'
    END TRY
    BEGIN CATCH
        SET @Mensaje = ERROR_MESSAGE()
    END CATCH
END;

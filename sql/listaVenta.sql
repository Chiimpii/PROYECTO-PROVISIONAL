USE [SmartSalesDB]
GO
/** Object:  StoredProcedure [dbo].[sp_listaVenta]    Script Date: 12/08/2025 10:08:19 p. m. **/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_listaVenta]
    @Buscar VARCHAR(60) = ''
AS
BEGIN
    SELECT v.IdVenta, v.NumeroVenta, v.IdUsuarioRegistro, u.NombreCompleto AS UsuarioRegistro, 
           v.NombreCliente, v.PrecioTotal, v.PagoCon, v.Cambio, v.FechaRegistro, v.Activo
    FROM Venta v
    INNER JOIN Usuario u ON v.IdUsuarioRegistro = u.IdUsuario
    WHERE v.NombreCliente LIKE '%' + @Buscar + '%';
END;

EXEC sp_listaVenta
USE [SmartSalesDB]
GO
/** Object:  StoredProcedure [dbo].[sp_listaProducto]    Script Date: 12/08/2025 9:40:13 p. m. **/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_listaProducto]
    @Buscar VARCHAR(50) = ''
AS
BEGIN
    SELECT p.IdProducto, p.Codigo, p.Descripcion, p.PrecioCompra, p.PrecioVenta, 
           p.Cantidad, p.IdCategoria, p.Activo, c.NombreCategoria
    FROM Producto p
    INNER JOIN Categoria c ON p.IdCategoria = c.IdCategoria
    WHERE p.Descripcion LIKE '%' + @Buscar + '%';
END;
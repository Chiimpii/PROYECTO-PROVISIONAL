USE SmartSalesDB;
GO

CREATE PROCEDURE dbo.sp_listarCategoria
(
    @Buscar VARCHAR(50) = ''
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        c.IdCategoria,
        c.NombreCategoria,
        c.Activo,
        m.IdMedida,
        m.NomMedida
    FROM Categoria c
    INNER JOIN Medida m ON m.IdMedida = c.IdMedida
    WHERE CONCAT(
        c.NombreCategoria,
        m.NomMedida,
        IIF(c.Activo = 1, 'SI', 'NO')
    ) LIKE '%' + @Buscar + '%';
END;
GO

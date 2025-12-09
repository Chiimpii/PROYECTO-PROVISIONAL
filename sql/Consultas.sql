USE SmartSalesDB
GO

DECLARE @Buscar VARCHAR(50)= 'inactivos';

SELECT  
c.IDCategoria,
c.nombreCategoria,
c.Activo,
m.IDUnidadMedida,
m.nombreUnidad,
m.simbolo,
m.valorEquivalente
FROM Categoria c
INNER JOIN UnidadMedida m ON m.IDUnidadMedida = c.IDUnidadMedida
WHERE
(
--Caso 1: sin filtro, devuelve todo
  @Buscar = ''
)
OR
(
--Caso 2: Búsqueda textual
LOWER(@Buscar) NOT IN ('si', 'no', 'activo', 'inactivo', 'activos', 'inactivos')
AND
  (
  LOWER(c.nombreCategoria) LIKE '%' + LOWER(@Buscar) + '%'
  OR LOWER(m.nombreUnidad) LIKE '%' + LOWER(@Buscar) + '%'
  )
)
OR
(
	LOWER(@Buscar) IN ('si', 'activo', 'activos')
	AND c.Activo = 1
)
OR
(
	LOWER(@Buscar) IN ('no', 'inactivo', 'inactivos')
	AND c.Activo = 0
)




ORDER BY c.IDCategoria;



INSERT INTO Categoria(nombreCategoria, IDUnidadMedida, Activo)
VALUES('Pequeños articulos', 3,1)

SELECT * FROM UnidadMedida
SELECT * FROM Categoria


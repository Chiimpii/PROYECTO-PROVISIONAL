USE [SmartSalesDB]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER procedure [dbo]. [sp_listaUMedida]
as
begin
select IDUnidadMedida, nombreUnidad, simbolo, unidadBase, valorEquivalente from UnidadMedida

end

SET QUOTED_IDENTIFIER ON
GO
SET ANSI_NULLS ON
GO

CREATE PROCEDURE [dbo].[sp_listaUMedida]
AS
BEGIN
    SELECT 
        IDUnidadMedida, 
        nombreUnidad, 
        simbolo, 
        unidadBase, 
        valorEquivalente 
    FROM UnidadMedida
END
GO


EXEC sp_helptext 'dbo.sp_listaUMedida'

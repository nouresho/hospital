SELECT 
    COUNT(*) AS NombreLignes_ChargeSuperieure100
FROM FactTable
WHERE GrossCharge < -100;
SELECT 
    SUM(f.Adjustment)                AS TotalAnnule,
    COUNT(*)                         AS NombreAjustements,
    COUNT(DISTINCT f.dimPhysicianPK) AS NombreMedecins,
    MAX(l.LocationName)              AS CliniquePlusAffectee
FROM FactTable f
JOIN dimTransaction tr ON f.dimTransactionPK = tr.dimTransactionPK
JOIN dimLocation    l  ON f.dimLocationPK    = l.dimLocationPK
WHERE tr.AdjustmentReason = 'Credentialing';
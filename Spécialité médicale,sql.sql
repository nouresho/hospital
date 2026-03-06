SELECT
    d.MonthYear          AS Mois,
    ph.ProviderSpecialty AS Specialite,
    SUM(ABS(f.Payment))  AS TotalPaiements
FROM FactTable f
JOIN dimPhysician ph ON f.dimPhysicianPK = ph.dimPhysicianPK
JOIN dimDate      d  ON f.dimDatePostPK  = d.dimDatePostPK
WHERE f.Payment < 0
GROUP BY d.MonthYear, d.MonthPeriod, ph.ProviderSpecialty
HAVING ph.ProviderSpecialty = (
    SELECT   TOP 1 ph2.ProviderSpecialty
    FROM     FactTable f2
    JOIN     dimPhysician ph2 ON f2.dimPhysicianPK = ph2.dimPhysicianPK
    WHERE    f2.Payment < 0
    GROUP BY ph2.ProviderSpecialty
    ORDER BY SUM(ABS(f2.Payment)) DESC
)
ORDER BY d.MonthPeriod;
SELECT COUNT(*) AS CPTCodeCount
FROM (
    SELECT 
        cpt.cptCode,
        SUM(f.CPTUnits) AS TotalUnits
    FROM FactTable f
    JOIN dimCptCode cpt ON f.dimCPTCodePK = cpt.dimCPTCodePK
    GROUP BY cpt.cptCode
    HAVING SUM(f.CPTUnits) > 100
) AS subquery;
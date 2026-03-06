SELECT 
    count( distinct f.dimPhysicianPK) as nombreMED
   
FROM FactTable f
JOIN dimPayer     p  ON f.dimPayerPK     = p.dimPayerPK
WHERE p.PayerName = 'Medicare'



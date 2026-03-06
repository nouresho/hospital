select concat(FirstName ,' ',LastName) as NomComplet,
email  as Email,
PatientAge AS Age,
City as Ville,
[State] as Etat,
CASE
     WHEN PatientAge < 18              THEN 'Moins de 18 ans'
     WHEN PatientAge BETWEEN 18 AND 65 THEN '18 - 65 ans'
     WHEN PatientAge > 65              THEN 'Plus de 65 ans'
    END  AS TrancheAge
FROM dimPatient
ORDER BY TrancheAge ,PatientAge

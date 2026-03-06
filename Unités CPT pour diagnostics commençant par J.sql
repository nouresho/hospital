select sum(f.CPTUnits) as TotalUnites
from FactTable f
join dimDiagnosisCode diag on f.dimDiagnosisCodePK = diag.dimDiagnosisCodePK
where diag.DiagnosisCode like 'J%'


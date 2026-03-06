
select CptGrouping as Groupe , 
count(distinct CptCode) as NombreCode
from dimCptCode
group by CptGrouping
ORDER BY NombreCode DESC;
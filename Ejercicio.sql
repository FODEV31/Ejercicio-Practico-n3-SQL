-- Pregunta 1
SELECT nombre, le_debo 
FROM finanzas_personales 
ORDER BY le_debo DESC 
LIMIT 1;

-- Pregunta 2
SELECT nombre, me_debe
from finanzas_personales
order by me_debe desc
limit 1;

-- Pregunta 3
select sum(le_debo) as "Deuda total"
from finanzas_personales;
-- Pregunta 4

select avg(le_debo) as "Deuda promedio"
from finanzas_personales where le_debo > 0;

--Pregunta 5

select 
		sum(cuotas_pagar) % 12 as meses,
 		sum(cuotas_pagar) / 12 as "años"
from finanzas_personales where le_debo> 0;

--Pregunta 6
select 
		sum(le_debo) - sum(me_debe) as "Nueva deuda",
		(sum(le_debo) - sum(me_debe)) / sum(cuotas_pagar) as "Valor nueva cuota"
from finanzas_personales;

-- pregunta 7
--insert into finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
values ('pareja', 0, 0, 50000, 1);

-- pregunta 8
select sum(le_debo / cuotas_pagar) as "Cuota al mes"
from finanzas_personales
where cuotas_pagar>0;

--pregunta 9
update finanzas_personales
set cuotas_pagar = 13
where nombre = 'almac�n esquina';

--pregunta 10
select sum(le_debo / cuotas_pagar) as "Cuota al mes"
from finanzas_personales
where cuotas_pagar>0;
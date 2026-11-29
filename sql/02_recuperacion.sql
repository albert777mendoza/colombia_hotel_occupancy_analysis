-- 2A. ¿Cuándo recuperó cada región su nivel de ingresos reales de 2019?
-- (primer mes, desde 2021, en que el promedio móvil de 12 meses llega a 100)
WITH base AS (
  SELECT region, fecha,
    AVG(valor)   OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS mm12,
    COUNT(valor) OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS n
  FROM indices
  WHERE indicador = 'ingresos_totales_reales'
),
mm AS (SELECT region, fecha, mm12 FROM base WHERE n = 12)
SELECT r.region,
       MIN(m.fecha) AS primer_mes_recuperado
FROM (SELECT DISTINCT region FROM indices) r
LEFT JOIN mm m
  ON m.region = r.region AND m.fecha >= '2021-01-01' AND m.mm12 >= 100
GROUP BY r.region
ORDER BY primer_mes_recuperado IS NULL, primer_mes_recuperado;

-- 2B. Situación actual (último mes disponible): nivel, crecimiento y ranking
WITH base AS (
  SELECT region, fecha,
    AVG(valor)   OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS mm12,
    COUNT(valor) OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS n
  FROM indices
  WHERE indicador = 'ingresos_totales_reales'
),
mm AS (
  SELECT region, fecha, mm12,
         LAG(mm12, 12) OVER (PARTITION BY region ORDER BY fecha) AS mm12_hace_12
  FROM base WHERE n = 12
)
SELECT region,
       ROUND(mm12, 1) AS nivel_mm12,
       CASE WHEN mm12 >= 100 THEN 'Sobre 2019' ELSE 'Bajo 2019' END AS vs_2019,
       ROUND(100.0 * (mm12 / mm12_hace_12 - 1), 1) AS crecimiento_12m_pct,
       RANK() OVER (ORDER BY mm12 / mm12_hace_12 DESC) AS ranking_crecimiento
FROM mm
WHERE fecha = (SELECT MAX(fecha) FROM indices)
ORDER BY ranking_crecimiento;

-- 2C. Mismo mes comparado: agosto 2026 vs agosto 2019 (sin efecto de temporada)
SELECT a.region,
       ROUND(b.valor, 1) AS ago_2019,
       ROUND(a.valor, 1) AS ago_2026,
       ROUND(100.0 * (a.valor / b.valor - 1), 1) AS var_vs_2019_pct
FROM indices a
JOIN indices b
  ON b.region = a.region AND b.indicador = a.indicador AND b.fecha = '2019-08-01'
WHERE a.indicador = 'ingresos_totales_reales' AND a.fecha = '2026-08-01'
ORDER BY var_vs_2019_pct DESC;
;
-- 2D. Verificacion: ultimos meses de ingresos reales en regiones con diferencias
SELECT region, fecha, ROUND(valor, 1) AS ingresos_reales
FROM indices
WHERE indicador = 'ingresos_totales_reales'
  AND region IN ('Eje Cafetero', 'Pacífico', 'Total nacional')
  AND fecha >= '2025-06-01'
ORDER BY region, fecha;

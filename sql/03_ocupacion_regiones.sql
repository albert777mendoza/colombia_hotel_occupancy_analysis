-- 3A. Ocupacion por region: promedio 12 meses, promedio 36 meses y variabilidad (CV)
WITH u AS (
  SELECT region, fecha, ocupacion_pct
  FROM ocupacion
  WHERE region <> 'Total nacional' AND ocupacion_pct IS NOT NULL AND fecha >= '2023-09-01'
),
s AS (
  SELECT region,
         AVG(CASE WHEN fecha >= '2025-09-01' THEN ocupacion_pct END) AS prom_12m,
         AVG(ocupacion_pct) AS prom_36m,
         SQRT(AVG(ocupacion_pct * ocupacion_pct) - AVG(ocupacion_pct) * AVG(ocupacion_pct)) AS desv_36m
  FROM u
  GROUP BY region
)
SELECT region,
       ROUND(prom_12m, 1) AS prom_12m,
       ROUND(prom_36m, 1) AS prom_36m,
       ROUND(100.0 * desv_36m / prom_36m, 1) AS cv_pct,
       RANK() OVER (ORDER BY prom_12m DESC) AS ranking_ocupacion,
       RANK() OVER (ORDER BY desv_36m / prom_36m) AS ranking_estabilidad
FROM s
ORDER BY ranking_ocupacion;

-- 3B. Cruce con la pregunta 2: ocupacion vs ingresos reales (promedio 12 meses)
WITH base AS (
  SELECT region, fecha,
    AVG(valor)   OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS mm12,
    COUNT(valor) OVER (PARTITION BY region ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS n
  FROM indices
  WHERE indicador = 'ingresos_totales_reales'
),
ing AS (
  SELECT region, mm12 AS ingresos_mm12
  FROM base
  WHERE n = 12 AND fecha = (SELECT MAX(fecha) FROM indices)
),
ocu AS (
  SELECT region, AVG(ocupacion_pct) AS prom_12m
  FROM ocupacion
  WHERE region <> 'Total nacional' AND ocupacion_pct IS NOT NULL AND fecha >= '2025-09-01'
  GROUP BY region
)
SELECT o.region,
       ROUND(o.prom_12m, 1) AS ocupacion_12m,
       ROUND(i.ingresos_mm12, 1) AS ingresos_vs_2019,
       CASE
         WHEN o.prom_12m >= (SELECT AVG(prom_12m) FROM ocu) AND i.ingresos_mm12 >= 100 THEN 'Solida'
         WHEN o.prom_12m >= (SELECT AVG(prom_12m) FROM ocu) AND i.ingresos_mm12 <  100 THEN 'Ocupacion alta, ingresos bajo 2019'
         WHEN o.prom_12m <  (SELECT AVG(prom_12m) FROM ocu) AND i.ingresos_mm12 >= 100 THEN 'Ocupacion baja, ingresos sobre 2019'
         ELSE 'Bajo presion'
       END AS diagnostico
FROM ocu o
JOIN ing i ON i.region = o.region
ORDER BY o.prom_12m DESC;
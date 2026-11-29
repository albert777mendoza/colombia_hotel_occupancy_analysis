-- 1A. Promedio por mes del total nacional: sin pandemia (principal) vs. todos los datos
WITH prom AS (
  SELECT
    mes_num,
    ROUND(AVG(CASE WHEN pandemia = 0 THEN ocupacion_pct END), 1) AS prom_sin_pandemia,
    ROUND(AVG(ocupacion_pct), 1)                                  AS prom_todos,
    COUNT(CASE WHEN pandemia = 0 THEN 1 END)                      AS n_obs
  FROM ocupacion
  WHERE region = 'Total nacional' AND ocupacion_pct IS NOT NULL
  GROUP BY mes_num
)
SELECT
  mes_num,
  CASE mes_num WHEN 1 THEN 'Ene' WHEN 2 THEN 'Feb' WHEN 3 THEN 'Mar' WHEN 4 THEN 'Abr'
    WHEN 5 THEN 'May' WHEN 6 THEN 'Jun' WHEN 7 THEN 'Jul' WHEN 8 THEN 'Ago'
    WHEN 9 THEN 'Sep' WHEN 10 THEN 'Oct' WHEN 11 THEN 'Nov' ELSE 'Dic' END AS mes,
  prom_sin_pandemia,
  prom_todos,
  n_obs,
  RANK() OVER (ORDER BY prom_sin_pandemia DESC) AS ranking,
  ROUND(100.0 * prom_sin_pandemia / (SELECT AVG(prom_sin_pandemia) FROM prom), 1) AS indice_estacional
FROM prom
ORDER BY mes_num;

-- 1B. Amplitud de la estacionalidad por año (solo años completos y sin pandemia)
SELECT
  anio,
  ROUND(MAX(ocupacion_pct), 1) AS mes_mas_alto,
  ROUND(MIN(ocupacion_pct), 1) AS mes_mas_bajo,
  ROUND(MAX(ocupacion_pct) - MIN(ocupacion_pct), 1) AS amplitud_pp
FROM ocupacion
WHERE region = 'Total nacional' AND pandemia = 0 AND ocupacion_pct IS NOT NULL
GROUP BY anio
HAVING COUNT(*) = 12
ORDER BY anio;

-- 1C. ¿Qué tan consistente es? Veces que cada mes queda entre los 3 más bajos / más altos del año
WITH anios_completos AS (
  SELECT anio FROM ocupacion
  WHERE region = 'Total nacional' AND pandemia = 0 AND ocupacion_pct IS NOT NULL
  GROUP BY anio HAVING COUNT(*) = 12
),
r AS (
  SELECT anio, mes_num,
         RANK() OVER (PARTITION BY anio ORDER BY ocupacion_pct) AS rk
  FROM ocupacion
  WHERE region = 'Total nacional' AND pandemia = 0
    AND anio IN (SELECT anio FROM anios_completos)
)
SELECT
  mes_num,
  SUM(rk <= 3)  AS veces_entre_3_mas_bajos,
  SUM(rk >= 10) AS veces_entre_3_mas_altos,
  COUNT(*)      AS anios
FROM r
GROUP BY mes_num
ORDER BY veces_entre_3_mas_bajos DESC, veces_entre_3_mas_altos ASC;

-- 1D. Variación entre años de cada mes (desviación estándar, calculada a mano en SQLite)
SELECT
  mes_num,
  ROUND(AVG(ocupacion_pct), 1) AS promedio,
  ROUND(SQRT(AVG(ocupacion_pct * ocupacion_pct) - AVG(ocupacion_pct) * AVG(ocupacion_pct)), 2) AS desv_est,
  ROUND(MIN(ocupacion_pct), 1) AS minimo,
  ROUND(MAX(ocupacion_pct), 1) AS maximo
FROM ocupacion
WHERE region = 'Total nacional' AND pandemia = 0 AND ocupacion_pct IS NOT NULL
GROUP BY mes_num
ORDER BY mes_num;
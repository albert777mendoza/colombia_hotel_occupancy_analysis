
# Ocupación y rendimiento del sector hotelero en Colombia (2019 – ago 2026)

Análisis de la Encuesta Mensual de Alojamiento (EMA) del DANE con SQL, Python y Power BI para responder tres preguntas de negocio del sector hotelero colombiano.

## Resumen ejecutivo

El sector hotelero colombiano recuperó en 2022 su nivel de ingresos reales de 2019 (ingresos de los establecimientos, descontada la inflación), pero esa recuperación se está perdiendo: en el último año (sep 2025 – ago 2026) los ingresos cayeron 6,3 % frente al año anterior y solo 1 de 12 regiones crece. La estacionalidad es estable (abril y mayo bajos, noviembre alto) y la pérdida no es pareja: Cartagena y Caribe resisten, mientras Bogotá, Antioquia y San Andrés tienen alta ocupación pero ingresos por debajo de 2019.

Recomendación: concentrar la promoción en los meses bajos y revisar tarifas y mezcla de ingresos en las regiones con demanda pero sin ingresos.

## Dashboard de Power BI

### Página 1 – Estacionalidad

![Dashboard página 1](docs/dashboard_p1.png)

Abril y mayo son la temporada baja consistente y noviembre la más alta. Matriz sin marzo 2020 – diciembre 2021.

### Página 2 – Recuperación y ocupación regional

![Dashboard página 2](docs/dashboard_p2.png)

Seis regiones superan su nivel de 2019, pero el total nacional está en 92,7. San Andrés, Bogotá y Antioquia tienen ocupación alta con ingresos por debajo de 2019.

[Descargar dashboard Power BI (.pbix)](data/dashboard/hoteles_colombia.pbix)

## Problema

Los hoteles y operadores necesitan saber cuándo cae la demanda, qué regiones se recuperaron de la pandemia y dónde la ocupación se traduce (o no) en ingresos, para planear tarifas, promoción y personal.

La ficha completa del caso (preguntas, método, hallazgos, conclusiones y recomendaciones) está en [docs/ficha_del_proyecto.md](docs/ficha_del_proyecto.md).

## Preguntas y hallazgos

**1. Estacionalidad.** Excluyendo marzo 2020 – diciembre 2021 (pandemia), mayo (47,1 %) y abril (48,2 %) son la temporada baja y noviembre (56,3 %) la más alta. Mayo quedó entre los 3 meses más bajos en los 5 años completos analizados (2019 y 2022–2025) y noviembre entre los 3 más altos en los 5. La amplitud entre el mes más alto y el más bajo de cada año va de 7,7 a 10,4 puntos porcentuales.

**2. Recuperación por región.** El total nacional recuperó su nivel de ingresos reales de 2019 en julio de 2022. En el último año (sep 2025 – ago 2026) está en 92,7 (2019 = 100), un 6,3 % menos que el año anterior (sep 2024 – ago 2025). Solo Golfo Morrosquillo y Sabana crecen en ese período. Bogotá, Amazonía y San Andrés nunca recuperaron el nivel de 2019. Antioquia, Santanderes y Pacífico lo recuperaron y lo volvieron a perder.

**3. Ocupación por región.** Cartagena (64,3 %) y Caribe (50,5 %) combinan ocupación alta, estabilidad e ingresos sobre 2019 (ocupación alta = por encima del promedio de las 12 regiones, 47,1 %). San Andrés, Bogotá y Antioquia tienen ocupación alta pero ingresos reales por debajo de 2019. En Bogotá (56,9 % en 2019 y 57,3 % en el último año) y Antioquia (47,8 % y 49,0 %) la ocupación es similar o mayor que la de 2019, lo que sugiere que la diferencia no viene de la demanda sino de la tarifa real o de la mezcla de ingresos (hipótesis: la fuente no trae tarifas). San Andrés, en cambio, cayó en ambas variables (de 73,2 % a 67,4 % de ocupación).

## Recomendaciones

- Concentrar promociones y paquetes en abril y mayo; aprovechar el pico de noviembre.
- En Bogotá y Antioquia, revisar tarifas y mezcla de ingresos antes de buscar más ocupación.
- En San Andrés, donde caen la ocupación y los ingresos, conviene investigar los factores de demanda (conectividad, oferta, promoción) antes de ajustar tarifas.
- Vigilar Pacífico y Eje Cafetero, donde los ingresos de 2026 muestran debilidad.

## Herramientas

SQL (SQLite: ventanas, LAG, promedios móviles), Python (pandas), Power BI, Git/GitHub.

## Archivos principales del análisis

- **Consultas SQL:** [01_estacionalidad.sql](sql/01_estacionalidad.sql), [02_recuperacion.sql](sql/02_recuperacion.sql) y [03_ocupacion_regiones.sql](sql/03_ocupacion_regiones.sql) (en [carpeta sql/](sql/)).
- **Notebooks:** [01_limpieza_y_carga.ipynb](notebook/01_limpieza_y_carga.ipynb), [02_correr_sql.ipynb](notebook/02_correr_sql.ipynb) y [03_exportar_powerbi.ipynb](notebook/03_exportar_powerbi.ipynb).
- **Dashboard Power BI:** [hoteles_colombia.pbix](data/dashboard/hoteles_colombia.pbix) y capturas en `docs/`.

## Estructura del repositorio

```text
colombia_hotel_occupancy_analysis/
│
├── README.md
│
├── data/
│   ├── raw/          Archivos originales del DANE
│   ├── processed/    CSV limpios en formato largo
│   ├── power_bi/    CSV para el dashboard
│   └── dashboard/   Archivo Power BI (.pbix)
│
├── sql/              Base SQLite y consultas por pregunta
├── notebook/         Limpieza, ejecución de consultas y exportación
└── docs/             Capturas del dashboard y ficha del proyecto
```

## Cómo reproducirlo

1. [notebook/01_limpieza_y_carga.ipynb](notebook/01_limpieza_y_carga.ipynb): lee el Excel del DANE, lo limpia y crea la base `sql/hotel.db`.
2. [notebook/02_correr_sql.ipynb](notebook/02_correr_sql.ipynb): ejecuta las consultas de `sql/` (una por pregunta).
3. [notebook/03_exportar_powerbi.ipynb](notebook/03_exportar_powerbi.ipynb): genera los CSV de `data/power_bi/`.
4. Abrir [data/dashboard/hoteles_colombia.pbix](data/dashboard/hoteles_colombia.pbix) (si se mueve el proyecto, actualizar las rutas de origen de los CSV ubicados en `data/power_bi/`).

## Limitaciones

- Las cifras más recientes del DANE son provisionales; el dato de agosto 2026 de Eje Cafetero es atípico (usando el año agosto 2025 – julio 2026, su promedio pasa de 104,2 a 108,7).
- Cubre solo el sector formal de alojamiento de la EMA.
- Los valores faltantes ("-") se tratan como nulos (San Andrés, abril–agosto de 2020).
- Cada región tiene su propia base 2019, por lo que se compara ritmo de recuperación, no tamaño.
- Septiembre–diciembre se apoyan en menos años porque 2026 llega solo hasta agosto.
- "Ingresos reales" son los ingresos totales de los establecimientos de alojamiento de la EMA, ajustados por inflación y expresados como índice (promedio de 2019 = 100). Un valor de 92,7 significa 7,3 % menos que el promedio de 2019. Las cifras del "último año" son el promedio de los 12 meses hasta agosto de 2026; se usa un año completo para eliminar el efecto de la temporada. El índice real depende del deflactor del DANE.

## Fuente

DANE, Encuesta Mensual de Alojamiento (EMA), anexo de agosto de 2026.

## Por qué este proyecto

Mi objetivo es trabajar como analista de datos en el sector hotelero. Este proyecto complementa mi análisis [Hotel Booking Analysis](https://albert777mendoza.github.io/) (119.390 reservas): aquel mira el negocio a nivel de reserva, y este lo mira a nivel de mercado, con datos oficiales del DANE sobre estacionalidad, recuperación y rendimiento por región.

Muestra cómo uso SQL, Python y Power BI para responder preguntas que un hotel o una cadena se hace al planear tarifas, promoción y personal.
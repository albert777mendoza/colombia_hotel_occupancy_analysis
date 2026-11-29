# Ficha del proyecto: ocupación y rendimiento del sector hotelero en Colombia

**Fuente:** DANE, Encuesta Mensual de Alojamiento (EMA), anexo de agosto de 2026
**Cobertura:** enero 2019 – agosto 2026 (últimos meses provisionales), total nacional y 12 regiones
**Herramientas:** Python (pandas), SQL (SQLite), Power BI, GitHub

## 1. Contexto y problema
Los hoteles y operadores necesitan saber cuándo cae la demanda, qué regiones se recuperaron de la pandemia y dónde la ocupación se traduce (o no) en ingresos, para planear tarifas, promoción y personal.

## Por qué este proyecto
Mi objetivo es trabajar como analista de datos en el sector hotelero. Este proyecto complementa mi análisis [Hotel Booking Analysis](https://albert777mendoza.github.io) (119.390 reservas): aquel mira el negocio a nivel de reserva, y este lo mira a nivel de mercado, con datos oficiales del DANE sobre estacionalidad, recuperación y rendimiento por región. Muestra cómo uso SQL, Python y Power BI para responder preguntas que un hotel o una cadena se hace al planear tarifas, promoción y personal.

## 2. La historia en cinco pasos
1. **Hay un patrón anual estable:** abril y mayo son la temporada baja, noviembre la alta.
2. **El sector se recuperó:** en 2022 los ingresos reales volvieron al nivel promedio de 2019.
3. **Pero esa recuperación se está perdiendo:** en el último año (sep 2025 – ago 2026) los ingresos cayeron 6,3 % frente al año anterior.
4. **No es parejo:** solo 1 de 12 regiones crece y tres nunca recuperaron el nivel de 2019.
5. **Demanda no es igual a ingresos:** en Bogotá y Antioquia la ocupación es similar o mayor que en 2019, pero los ingresos reales son menores.

## 3. Preguntas, método y hallazgos

### Pregunta 1: Estacionalidad
**¿En qué meses cae la ocupación hotelera en Colombia y qué tan marcada es la estacionalidad?**
- **Decisión que apoya:** cuándo promocionar, ajustar tarifas, programar mantenimiento y planear personal.
- **Datos y método:** hoja 4.2 (ocupación mensual, total nacional). SQL: promedio por mes, ranking e índice estacional. Se excluye marzo 2020 – diciembre 2021 por la pandemia; la versión con todos los datos se usa solo como comparación.
- **Hallazgo:** mayo (47,1 %) y abril (48,2 %) son la temporada baja y noviembre (56,3 %) la más alta. Mayo quedó entre los 3 meses más bajos en los 5 años completos analizados (2019 y 2022–2025) y noviembre entre los 3 más altos en los 5. La diferencia entre el mes más alto y el más bajo de cada año va de 7,7 a 10,4 puntos porcentuales. Con la pandemia incluida, mayo caería a 39,9 %, un efecto del confinamiento y no de la temporada.

### Pregunta 2: Recuperación por región
**¿Qué regiones recuperaron y superaron su nivel de ingresos reales de 2019, y cuáles crecen hoy?**
- **Decisión que apoya:** dónde se concentra el crecimiento del sector y dónde hay presión.
- **Datos y método:** hoja 8.1 (ingresos totales reales, índice con promedio de 2019 = 100, por región). SQL: promedio móvil de 12 meses, variación frente a 12 meses atrás con LAG y ranking. Los meses de 2019 oscilan alrededor de 100 por la estacionalidad, por eso la recuperación se mide con el promedio de 12 meses.
- **Hallazgo:** el total nacional recuperó su nivel en julio de 2022 (Llanos Orinoquía fue la primera, en noviembre de 2021). En el último año está en 92,7, un 6,3 % menos que el año anterior. La caída se acelera en 2026: en junio, julio y agosto los ingresos nacionales quedaron 13 %, 7 % y 12 % por debajo del mismo mes de 2025.

| Grupo | Regiones (índice del último año, 2019 = 100) |
|---|---|
| Recuperaron y siguen sobre 2019 | Golfo Morrosquillo y Sabana (114,0), Cartagena (107,6), Caribe (107,0), Eje Cafetero (104,2), Central (101,0), Llanos Orinoquía (101,0) |
| Recuperaron y lo volvieron a perder | Antioquia (96,4), Santanderes (92,4), Pacífico (81,8) |
| Nunca recuperaron | Bogotá (80,4), Amazonía (72,9), San Andrés (67,5) |

Solo Golfo Morrosquillo y Sabana crece frente al año anterior (+1,8 %). Las mayores caídas son Pacífico (−11,4 %), Antioquia (−9,0 %) y San Andrés (−7,1 %).

### Pregunta 3: Ocupación por región
**¿Qué regiones tienen la mayor ocupación y la mantienen en el tiempo?**
- **Decisión que apoya:** identificar mercados con demanda sólida frente a los que dependen de temporadas.
- **Datos y método:** hoja 4.2 (ocupación por región). SQL: promedio del último año, promedio de 36 meses y coeficiente de variación (desviación estándar ÷ promedio) de los últimos 36 meses como medida de estabilidad. Ocupación alta = por encima del promedio de las 12 regiones (47,1 %). Power BI: dispersión que cruza ocupación con los ingresos de la pregunta 2.
- **Hallazgo:** las regiones con mayor ocupación son San Andrés (67,4 %), Cartagena (64,3 %) y Bogotá (57,3 %). Las más estables son Caribe, Llanos Orinoquía, Golfo Morrosquillo y Sabana, Antioquia y Cartagena; la menos estable es Amazonía.

| Diagnóstico | Regiones |
|---|---|
| Ocupación alta e ingresos sobre 2019 | Cartagena, Caribe |
| Ocupación alta, ingresos bajo 2019 | San Andrés, Bogotá, Antioquia |
| Ocupación baja, ingresos sobre 2019 | Eje Cafetero, Golfo Morrosquillo y Sabana, Llanos Orinoquía, Central |
| Ocupación baja, ingresos bajo 2019 | Amazonía, Pacífico, Santanderes |

En Bogotá (56,9 % en 2019 y 57,3 % en el último año) y Antioquia (47,8 % y 49,0 %) la ocupación es similar o mayor que la de 2019, lo que sugiere que la diferencia no viene de la demanda sino de la tarifa real o de la mezcla de ingresos (hipótesis: la fuente no trae tarifas). San Andrés, en cambio, cayó en ambas variables (de 73,2 % a 67,4 % de ocupación).

## 4. Conclusiones
- El sector hotelero colombiano recuperó en 2022 su nivel de ingresos reales de 2019, pero esa recuperación se está perdiendo, y la caída se acelera en 2026.
- La estacionalidad es estable y predecible, por lo que es una palanca de planeación confiable.
- La pérdida no es pareja: Cartagena y Caribe combinan ocupación alta, estabilidad e ingresos sobre 2019, mientras que Bogotá, Antioquia y San Andrés tienen alta ocupación pero ingresos por debajo de 2019.
- Los datos muestran qué pasó y dónde, pero no por qué. Las explicaciones (tarifas, mezcla de ingresos, deflactor) son hipótesis que requieren datos adicionales.

## 5. Recomendaciones
- Concentrar promociones y paquetes en abril y mayo, y aprovechar el pico de noviembre.
- En Bogotá y Antioquia, revisar tarifas y mezcla de ingresos antes de buscar más ocupación.
- En San Andrés, donde caen la ocupación y los ingresos, investigar los factores de demanda (conectividad, oferta, promoción) antes de ajustar tarifas.
- Vigilar Pacífico y Eje Cafetero, donde los ingresos de 2026 muestran debilidad.

## 6. Limitaciones
- Las cifras más recientes son provisionales. El dato de agosto de 2026 de Eje Cafetero es atípico: usando el año agosto 2025 – julio 2026, su promedio pasa de 104,2 a 108,7.
- La ocupación y los ingresos son del sector formal de alojamiento que cubre la EMA.
- Los valores faltantes ("-") se tratan como nulos. En San Andrés y Providencia corresponden a abril–agosto de 2020 (cierre de la actividad) y no entran en los promedios.
- Cada región tiene su propia base 2019, por lo que se compara ritmo de recuperación, no tamaño.
- Septiembre–diciembre se apoyan en menos años, porque 2026 llega solo hasta agosto.
- "Ingresos reales" son los ingresos totales de los establecimientos de alojamiento de la EMA, ajustados por inflación y expresados como índice (promedio de 2019 = 100); depende del deflactor del DANE.

## 7. Próximos pasos
- Incorporar tarifas y oferta de habitaciones para comprobar la hipótesis de tarifa real en Bogotá y Antioquia.
- Revisar los datos de 2026 cuando el DANE publique las cifras definitivas.
- Actualizar el análisis mensualmente con cada nuevo anexo de la EMA.
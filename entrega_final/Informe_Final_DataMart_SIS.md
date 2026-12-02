# Data Mart de atenciones SIS

Integración trazable, análisis territorial y decisiones con alcance explícito

Informe final de Inteligencia de Negocios
Diagnóstico estratégico, diseño técnico, validación y presentación

Equipo del proyecto SIS
1 de diciembre de 2026

Versión académica. Los resultados describen los extractos publicados en la instalación de demostración. No constituyen cifras nacionales completas ni una evaluación institucional oficial.

## Resumen ejecutivo

La solución integra archivos de atenciones y movimientos SQL en tres bases separadas, conserva la entrada original, aplica validaciones y publica un modelo dimensional que consulta Power BI. La finalidad es apoyar el análisis territorial y de servicios mediante cifras conciliadas y definiciones claras.

La consulta directa del 1 de diciembre confirmó 1.040.000 filas y 10.348.151 atenciones procedentes de extractos reales de 2018, 2019 y 2025. Se mantienen aparte nueve filas y 113 atenciones sintéticas de 2026 para demostrar el funcionamiento. Una fila puede representar varias atenciones y no identifica una persona única.

| Año | Meses observados | Filas | Atenciones | Condición |
|---|---|---|---|---|
| 2018 | Enero–abril | 1.000.000 | 9.956.107 | Real parcial |
| 2019 | Enero–febrero | 20.000 | 199.223 | Real parcial |
| 2025 | Julio–diciembre | 20.000 | 192.821 | Real parcial |
| 2026 | 1, 2, 6, 8, 9, 10, 11 | 9 | 113 | Prueba sintética |

### Hallazgos y decisión recomendada

Los 19 periodos concilian entre la base normalizada y el Data Mart. Las 25 claves foráneas están habilitadas y son confiables. No se detectaron hechos huérfanos, cantidades negativas ni meses inválidos en el hecho. Son controles de consistencia, no prueba de exactitud clínica o de completitud nacional.

Las 30 aserciones del ensayo SSIS aislado pasaron después de corregir el lanzador incremental y la recepción de bajas con JSON vacío. La recomendación es aceptar el piloto académico y condicionar su uso institucional a completar la carga histórica, dimensionar capacidad y aprobar responsables y definiciones.

No se calcula crecimiento anual entre extractos de distinto tamaño y periodo. Tampoco se afirma rentabilidad financiera: faltan costos atribuibles, presupuesto del proyecto y beneficios monetarios medidos.

## 1. Contexto institucional y problema

El SIS pertenece al aseguramiento público de salud del Perú. Es un organismo público ejecutor adscrito al Ministerio de Salud. Se analiza su servicio de información de atenciones, no una empresa de venta de productos ni un proyecto comercial de Olist.

Su misión se sintetiza en proteger financieramente la salud de residentes que carecen de otro seguro con cobertura mínima PEAS, bajo criterios de equidad y eficiencia. El PEI 2025–2030 es el marco institucional de referencia. Esta síntesis no reemplaza su texto oficial.

La escala es nacional. El MINSA informó 26.324.936 afiliados al cierre de 2024. Se utiliza ese dato fechado para describir tamaño operativo, no como el número de afiliados actual ni como denominador del extracto de atenciones. Las categorías de micro, pequeña o mediana empresa no se trasladan a un organismo público.

### Visión del servicio analítico propuesto

Disponer de información de atenciones trazable, consistente y comprensible para orientar decisiones territoriales y de servicios. Es una visión académica del producto de información, diferenciada de cualquier visión institucional aprobada del SIS.

### Problema central

Los archivos y cambios de origen pueden llegar con formatos heterogéneos, errores o distinto alcance temporal. Si se publican sin conciliación o se interpretan sin declarar ese alcance, el analista puede confundir una muestra con una cifra completa, una composición con cobertura o una ausencia de información con cero actividad.

### Pregunta de trabajo y objetivos

¿Cómo integrar y publicar atenciones agregadas de forma reproducible, preservando su origen y evitando comparaciones sin base equivalente? El objetivo general es implementar una cadena de integración con validación, trazabilidad, modelo dimensional e indicadores interpretables. Los objetivos específicos son conservar entradas, controlar errores, conciliar capas, segmentar atenciones y documentar decisiones y límites.

No se plantea demostrar una mejora clínica causal con esta base. El diseño es aplicado y descriptivo: observa datos agregados y verifica controles técnicos mediante pruebas controladas.

## 2. Diagnóstico estratégico integrado

El PESTEL delimita condiciones externas. El FODA conecta esas condiciones con capacidades y limitaciones observadas. Las valoraciones EFE y EFI son juicios técnicos propuestos y fechados, separados de los conteos extraídos de SQL.

| PESTEL | Factor y alcance | Respuesta del proyecto |
|---|---|---|
| Político | Datos públicos y agenda de información sectorial. | Atribuir fuente y declarar el ámbito de uso. |
| Económico | Recursos y soporte requieren asignación. No consta presupuesto del proyecto. | Plan de capacidad y costos a validar. |
| Social | Necesidad de comprender distribución territorial de atenciones. | Reportes legibles y capacitación propuesta. |
| Tecnológico | Formatos y conectores pueden cambiar. | Contrato de 17 campos, codificación y control de versiones. |
| Ambiental | Eventos territoriales pueden afectar continuidad. Es riesgo potencial. | Conservar recepciones y planear recuperación. |
| Legal | Reutilización de datos y ampliación del modelo exigen revisar finalidad y acceso. | Agregación, atribución y control de acceso. |

### FODA y decisiones derivadas

| Diagnóstico | Estrategia que responde |
|---|---|
| F: tres capas, grano definido, integridad y validaciones. | FO: explotar la fuente pública con análisis reproducible. |
| O: datos abiertos y documentación de integración. | DO: completar periodos y formalizar fichas antes de ampliar indicadores. |
| D: extractos parciales, incidentes históricos y dependencia local. | DA: recuperar cargas con evidencia y ensayar capacidad. |
| A: cambios externos, interrupciones y uso indebido al ampliar. | FA: conservar origen, contratos, auditoría y permisos. |

En la valoración propuesta, EFE = 73/37 = 1,97297 y EFI = 101/44 = 2,29545. No son porcentajes de cumplimiento ni resultados sanitarios. Un resultado distinto al editar importancias o calificaciones es una consecuencia del modelo de valoración, no una nueva observación de la base.

## 3. Canvas del servicio de información

Se adapta el Canvas al servicio público: la propuesta de valor consiste en información confiable y oportuna. Los segmentos son usuarios de información. La estructura de costos identifica componentes, mientras que el bloque de resultados expresa valor público y capacidad analítica.

| Bloque | Aplicación al servicio SIS |
|---|---|
| Socios clave | Publicador SIS; responsables funcionales y TI propuestos. |
| Actividades clave | Recibir, validar, normalizar, conciliar, publicar y documentar. |
| Recursos clave | Fuentes, diccionario, infraestructura y herramientas de integración y BI. |
| Propuesta de valor | Información trazable, cifras conciliadas y alcance explícito. |
| Relación con usuarios | Definiciones visibles, formación y revisión de incidencias. |
| Canales | Power BI Desktop, repositorio y manual. |
| Segmentos de usuarios | Analistas, gestores y evaluadores del proyecto. |
| Estructura de costos | Equipos, licencias, soporte, almacenamiento y capacitación; sin montos inventados. |
| Resultados de valor | Capacidad de análisis y control de publicación; utilidad pendiente de medir con usuarios. |

El diseño visual de nueve bloques se conserva en el informe Word y la presentación. El libro 01 mantiene su detalle editable.

### Conexión con el problema

Las actividades de validación y conciliación reducen el riesgo de inconsistencias entre capas. El diccionario, el manual y las reglas de comparación ayudan a interpretar el resultado. La relación con usuarios plantea revisión de incidencias y formación, cuya efectividad aún debe medirse.

Los socios y responsables indicados para una futura operación institucional son roles propuestos. No se afirma que exista un convenio, presupuesto o adopción formal de esta demostración. El financiamiento de prestaciones de salud por el SIS no prueba que este Data Mart académico tenga financiamiento propio.

### Criterios para evaluar su utilidad

Se propone observar tiempo para preparar un reporte, porcentaje de ejecuciones conciliadas, número de incidencias repetidas y capacidad del usuario para interpretar un filtro. Estas mediciones deben compararse con una línea base tomada antes de la adopción. Sin línea base no se declara ahorro logrado.

## 4. Ishikawa y evidencia causal

El diagrama de espina de pescado se conserva dentro del informe Word y de la presentación. Sus ramas se describen y vinculan con la evidencia en esta sección y en el libro 01.

El efecto se formula como un riesgo de interpretación y consistencia de información. Las ramas de datos y método se sustentan en meses y tamaños de extracto distintos. La rama de medición se relaciona con metas heredadas sin fuente de aprobación. La rama tecnológica recoge el incidente histórico de capacidad del log.

La operación aportó dos causas verificadas durante los ensayos: el lanzador leía LASTEXITCODE aunque el script ejecutado no establecía ese valor, y la recepción directa de una baja con {} podía crear un lote sin fila RAW. Se corrigieron ambos comportamientos y se repitieron las pruebas de extremo a extremo.

La ausencia de un acta funcional o de una evaluación de usuarios se informa como condición no acreditada. No prueba desinterés, mala gestión ni una falla institucional. Este Ishikawa organiza explicaciones contrastables, pero no sustituye un estudio causal ni una encuesta de procesos.

| Rama | Evidencia local | Acción |
|---|---|---|
| Datos y método | Meses y tamaños distintos. | Mostrar cobertura y evitar crecimiento no comparable. |
| Medición | Referencias 80/70/85% no aprobadas. | Retirar brechas y aprobar fichas. |
| Tecnología | Incidente de carga completa 2019. | Dimensionar log y verificar carga de volumen. |
| Operación | Defectos reproducidos en pruebas aisladas. | Corrección y regresión automatizada. |

## 5. Objetivos, estrategias y Balanced Scorecard

Los tres Excel mantienen una secuencia: diagnóstico, formulación y seguimiento. El diagnóstico identifica el problema; el FODA propone acciones; los OLP y OCP fijan entregables; el BSC vincula indicadores, responsables propuestos y metas de calidad. Los plazos futuros se cuentan desde T0, la aprobación del plan, todavía no acreditada.

| Objetivo | Entregable y comprobación | Plazo propuesto |
|---|---|---|
| Trazabilidad | Cada recepción conserva lote, archivo, huella y estado. Verificar etl.Lotes y etl.Archivos. | T0 + 30 días |
| Consistencia | Cada ejecución aceptada concilia atenciones y filas entre normalizada y dimensional. | En cada carga |
| Interpretación | Fichas de numerador, denominador, filtros, unidad y límite por indicador. | T0 + 30 días |
| Historia comparable | Periodos definidos y muestras equivalentes antes de presentar crecimiento. | T0 + 60 días |
| Uso del producto | Prueba de tareas con usuarios y registro de dificultades. | T0 + 60 días |

### Cómo se obtiene un peso y una calificación

La importancia de cada factor se valora de 1 a 5 con una razón explícita. El peso se calcula dividiendo esa importancia entre la suma de importancias de su propia matriz. La calificación EFE, de 1 a 4, valora la respuesta al entorno; en EFI, 1 y 2 describen debilidades y 3 y 4 fortalezas. No se extraen de una columna SQL.

Ejemplo reproducible: si un factor recibe importancia 5 y su matriz suma 37, su peso es 5/37 = 0,135135. Si la calificación propuesta es 2, su ponderado es 0,270270. Al sumar los diez pesos se obtiene 1. La evidencia justifica la razón del juicio, pero no convierte 5 o 2 en mediciones oficiales.

Los mapas comerciales se adaptan con límites explícitos. No se inventan cuota de mercado, crecimiento de ventas ni retorno financiero para completar una BCG, una GE o una PEYEA. La ruta de prioridad se apoya en continuidad, calidad, historia y uso de la información.

## 6. Arquitectura BI y elección de herramientas

El proceso combina extracción, carga y transformación. El CSV entra mediante un origen de archivo plano y Fast Load de SSIS; la mayor transformación ocurre dentro de SQL Server después de conservar RAW. Por ello la arquitectura se describe con más precisión como ELT, dentro del proceso general de integración ETL.

| Herramienta | Justificación y límite |
|---|---|
| SQL Server | Reglas, integridad y transacción entre las tres bases en una misma instancia. No hay FK entre bases. |
| SSIS 170 | Flujo de control, lectura CSV y ejecución coordinada de SQL. Requiere runtime compatible. |
| Python y PowerShell | Recepción local, conversión secuencial de Excel y ejecución con evidencia. No sustituyen la lógica SQL. |
| Power BI DirectQuery | Consulta del estado publicado y filtros de análisis. Requiere SQL disponible y permisos. |

## 7. Modelo de datos y grano del hecho

SIS_RAW conserva registros de entrada y auditoría. SIS_NORMALIZADA organiza región, provincia, distrito, IPRESS, unidad, servicio, plan, sexo y grupo de edad. SIS_DIMENSIONAL publica Fact_Atenciones con cinco dimensiones conformadas.

| Dimensión | Clave y atributos relevantes | Relación |
|---|---|---|
| Tiempo | id_tiempo_sk; año, mes y periodo. | 1 a muchos con el hecho. |
| IPRESS | id_ipress_sk; código, establecimiento, nivel y territorio. | 1 a muchos con el hecho. |
| Servicio | id_servicio_sk; código y descripción. | 1 a muchos con el hecho. |
| Seguro | id_seguro_sk; plan de seguro. | 1 a muchos con el hecho. |
| Demografía | id_demografia_sk; sexo y grupo de edad. | 1 a muchos con el hecho. |

### Unidad de una fila dimensional

El grano es una combinación única de periodo mensual, versión de IPRESS, versión de servicio, plan y combinación de sexo/grupo de edad. cantidad_atenciones es una medida aditiva. filas_origen permite conciliar cuántos aportes normalizados originaron el agregado. id_lote identifica la publicación que materializó esa fila.

Los cambios de atributos de establecimiento o servicio generan claves de versión basadas en sus atributos. No se presenta como una implementación completa de SCD tipo 2 con vigencias desde/hasta, porque esas fechas no existen en el esquema. Para contar IPRESS se usa su código de negocio, evitando contar versiones como establecimientos distintos.

### Integridad y linaje entre bases

Cada base valida sus relaciones internas mediante claves foráneas. El linaje entre bases se verifica con id_raw, clave_origen, versión, lote y conciliación por periodo. Una relación dibujada entre capas no equivale a una FK física entre bases.

### Protección y alcance

Los datos incluidos son agregados y no permiten contar pacientes únicos. El repositorio conserva código, modelos, casos sintéticos y agregados de evidencia. No contiene MDF/LDF, respaldos BAK, credenciales ni los archivos masivos originales.

## 8. Extracción, transformación y publicación

| Paso | Qué hace | Evidencia |
|---|---|---|
| 1. Extracción | Obtener CSV/ZIP del portal oficial, identificar recurso, periodo y diccionario. | URL y nombre original del recurso. |
| 2. Recepción | Revisar 17 cabeceras y codificación; conservar archivo y SHA-256. | etl.Archivos y recepción local. |
| 3. Carga RAW | SSIS lee CSV y archiva valores originales. Excel se convierte de forma secuencial. | raw.Registros por id_lote. |
| 4. Validación | Convertir año, mes y cantidad; controlar códigos, longitudes y texto dañado. | etl.Rechazos y etl.Validaciones. |
| 5. Detección | Comparar huellas del snapshot por periodo o versiones de clave SQL. | etl.PlanParticion y etl.Afectados. |
| 6. Transformación | Normalizar catálogos y aportes. Reconstruir hechos de meses afectados. | SIS_NORMALIZADA y SIS_DIMENSIONAL. |
| 7. Conciliación | Comparar suma de atenciones y linaje de filas; confirmar transacción. | Validaciones y estado EXITOSO. |

Fuente pública: el portal publica estadísticas de atenciones bajo cobertura financiera de regímenes SIS. El proyecto usa su contrato de 17 campos. Conservar un nombre de archivo o un dato del portal no acredita haber cargado todos sus registros; el alcance publicado se demuestra consultando las bases.

El snapshot reemplaza las filas SNAPSHOT de los meses recibidos dentro del ámbito de demostración. No borra meses ausentes ni equivale a un movimiento individual. La disminución superior al 20% de filas activa revisión, pero ese umbral es una salvaguarda técnica y no demuestra por sí solo completitud.

La carga SQL usa clave y versión. La ruta directa exige una versión estrictamente mayor. La cola raw.RecibirCambio permite repetir exactamente la misma clave/versión/contenido sin generar otro evento; rechaza reutilizar esa pareja con otro contenido. No se escribe directamente en la base normalizada ni dimensional.

## 9. Validación técnica y correcciones realizadas

Se crearon tres bases de ensayo con un prefijo exclusivo y datos sintéticos. El mismo runtime DTExec y los scripts del repositorio ejecutaron snapshots, controles negativos y cambios SQL. Las bases originales se consultaron para evidencia; las pruebas no cambiaron sus atenciones históricas.

| Caso | Resultado observado |
|---|---|
| Snapshot inicial y corrección | 5 atenciones; el mismo mes pasa a 9, sin sumar 5+9. |
| Repetición y aportes iguales | Repetir conserva 9. Dos aportes legítimos de 5 en otro mes suman 10; total 19. |
| Nulo, año, longitud y texto dañado | Se rechazan cuatro casos y el total publicado permanece en 19. |
| Fallo simulado | La corrección se revierte; se conserva el total 19. |
| Alta y actualización SQL | Se agrega 13: total 32. Una nueva versión con 17: total 36. |
| Versión repetida y baja | Se rechaza la versión repetida. La baja retira 17: total 19. |
| Cola SQL y segunda publicación | Se agrega 7 por la cola: total 26. Sin pendientes conserva 26. |
| Conciliación final | Normalizada y dimensional: 26 atenciones. Las 30 aserciones cumplen. |

### Dos defectos corregidos

El lanzador incremental consultaba LASTEXITCODE después de ejecutar otro script PowerShell. Esa variable puede ser nula o pertenecer a una ejecución anterior. Ahora el lanzador propaga la excepción del ejecutor, que comprueba DTExec y EXITOSO, y restaura la variable de lote mediante finally.

La ruta directa de baja usaba OPENJSON({}) como origen del INSERT. Al no devolver filas, podía producir un lote sin registro para procesar. Una fila semilla con OUTER APPLY conserva el registro de control incluso con JSON vacío. La prueba verifica que la baja retire efectivamente el aporte dimensional.

El piloto pequeño no resuelve por demostración el incidente histórico de log de la carga completa 2019. Ese ensayo de volumen debe repetirse con capacidad dimensionada. El historial de errores se conserva como evidencia; no se borra para aparentar éxito.

## 10. Fichas de indicadores y cálculo

Todas las proporciones usan atenciones del contexto filtrado, no número de pacientes. Si el denominador no contiene datos, se devuelve vacío. Una categoría sin aportes dentro de un total positivo puede devolver 0. La fecha de consulta indica cuándo se evaluó el informe, no la última publicación exitosa.

| Indicador | Cálculo | Interpretación y límite |
|---|---|---|
| Atenciones | SUM(cantidad_atenciones). | Volumen agregado registrado. No pacientes únicos. |
| Primer nivel | Atenciones de I, 1 e I-1 a I-4 / total. | Composición por nivel. No resolutividad clínica. |
| SIS Gratuito | Atenciones cuyo plan contiene GRATUITO / total. | Composición de atenciones por plan. No afiliación ni cobertura poblacional. |
| Fuera de Lima | Atenciones con región conocida distinta de Lima/Lima Metropolitana / total. | Distribución según etiqueta original. No brecha poblacional de acceso. |
| IPRESS activas | Códigos de IPRESS distintos con atenciones positivas. | Evita contar versiones de atributos como establecimientos diferentes. |
| Meses con datos | Periodos mensuales distintos con hechos. | Presencia de datos, no certificación de mes completo. |
| Nivel no informado | Atenciones con nivel 0/vacío/no informado / total. | Calidad del atributo, ponderada por atenciones. |
| Ubigeo no válido | Longitud distinta de 6, caracteres no numéricos o prefijo fuera de 01–25 / total. | Validez sintáctica. No verifica existencia en padrón distrital. |

El MINSA incluye I-1, I-2, I-3 e I-4 en el primer nivel. Se mantienen I y 1 como equivalencias presentes en la fuente del proyecto. La fórmula anterior solo aceptaba I y 1 y omitía I-1.

### Ejemplo paso a paso

En el extracto 2025 hay 140.095 atenciones de primer nivel y 192.821 atenciones totales. 140.095 ÷ 192.821 = 0,72655468; multiplicado por 100 y redondeado a una decimal da 72,7%. En las pruebas 2026 hay 41 en I y 72 en I-1: (41 + 72) ÷ 113 = 100%. El antiguo 36,3% era 41 ÷ 113 y evidenciaba la omisión de I-1.

Las referencias 80%, 70% y 85% se retiraron como metas activas. Sin aprobación y población objetivo no se interpretan sus diferencias como desempeño institucional.

## 11. Resultados del extracto 2025

El extracto julio–diciembre 2025 contiene 20.000 filas, 192.821 atenciones y 6.733 códigos de IPRESS con actividad. El primer nivel representa 72,7%, SIS Gratuito 76,0% y las regiones fuera de Lima 75,0%. Los porcentajes se calculan dentro del mismo extracto.

| Servicio | Atenciones | Participación |
|---|---|---|
| 056 CONSULTA EXTERNA | 64.996 | 33,7% |
| 001 CONTROL DE CRECIMIENTO Y DESARROLLO EN MENORES DE 0 - 4 AÑOS | 12.281 | 6,4% |
| 071 APOYO AL DIAGNÓSTICO | 12.249 | 6,4% |
| 062 ATENCIÓN POR EMERGENCIA O URGENCIA | 9.522 | 4,9% |

### Hallazgo, interpretación y decisión

Consulta externa acumula 64.996 atenciones, equivalentes al 33,7% del extracto. Es una línea pertinente para explorar por mes y territorio. La recomendación es revisar su distribución y la completitud de reporte antes de proponer cambios de capacidad. El volumen por sí solo no demuestra demanda insatisfecha.

Hay 106 atenciones con nivel no informado: 106 ÷ 192.821 = 0,05497%. Su baja participación no elimina la necesidad de corregir el atributo. La acción propuesta es consultar el catálogo del establecimiento sin imputar un nivel de atención no acreditado.

### Historia y límites estadísticos

No se estima tendencia nacional ni crecimiento anual con 1.000.000 de filas en 2018 frente a extractos de 20.000 en 2019 y 2025. No se trata de una muestra probabilística documentada, por lo que no se publican intervalos de confianza o pruebas de significación como si hubiera un diseño muestral conocido.

La comparación H2 2018–2025 queda sin variación porque faltan julio–diciembre de 2018 en la instalación. El valor vacío es una respuesta correcta al dato ausente, no un fallo visual ni crecimiento cero. Las diferencias de porcentajes entre extractos solo describen composiciones observadas.

## 12. Dashboard y uso analítico

El proyecto Power BI incluye ocho páginas visibles y una página de detalle territorial. Las páginas de gestión excluyen por defecto 2026; la página técnica conserva la vista de todas las publicaciones y los ensayos. Las selecciones de año, territorio y perfil deben declararse al presentar un resultado. El formato PBIP permite conservar la definición del modelo y los visuales como archivos versionables.

| Página | Pregunta y acción de usuario |
|---|---|
| 00 Cargas automáticas | ¿Qué se publicó? Revisar filas, atenciones, periodos y conciliación. La hora de consulta no certifica éxito de carga. |
| 01 Resumen | ¿Cuál es el volumen y composición del extracto? Seleccionar año y comprobar calidad de atributos. |
| 02 Territorio | ¿Dónde se concentran los registros? Usar mapa y ranking; revisar región original y agrupación cartográfica. |
| 03 Perfil y servicios | ¿Qué servicios y perfiles acumulan atenciones? Filtrar sin interpretar personas únicas. |
| 04 Comparación | ¿Hay base equivalente? Verificar disponibilidad antes de interpretar una variación. |
| 05 Establecimientos | ¿Qué IPRESS registran actividad? Revisar códigos, nivel y servicios. |
| 06 Alcance y criterios | ¿Cómo se calculó cada indicador? Consultar definiciones y periodos disponibles. |
| 07 Calor mensual | ¿Qué región aporta más por mes? Leer cantidades y colores con el año seleccionado. |
| Detalle territorial | Exploración del territorio seleccionado. Página de apoyo, oculta en la navegación de lectura. |

### Cómo leer el calor mensual

Las columnas son meses y las filas regiones originales. El valor es el número de atenciones. El color se define por participación del territorio en el total del mes: menos de 3%, de 3 a menos de 10%, de 10 a menos de 20% y desde 20%. Los cortes son intervalos de visualización, no metas, alertas clínicas ni calificaciones.

Una celda vacía significa que no hay registros para ese cruce. No se rellena con cero. El cuadro ayuda a localizar concentraciones y cambios de composición del extracto; requiere validar la recepción antes de atribuirlos a variaciones reales en la atención.

## 13. Viabilidad, valor y sostenibilidad

| Dimensión | Conclusión sustentada | Condición siguiente |
|---|---|---|
| Técnica | El piloto ejecuta la cadena y supera 30 aserciones aisladas. | Ensayar volumen completo y capacidad de recuperación. |
| Operativa | Hay aplicación, estados, pruebas y manual. | Medir tareas con usuarios y definir soporte. |
| Analítica | Existen métricas descriptivas, filtros y control de comparabilidad. | Completar historia y aprobar fichas funcionales. |
| Institucional | Existe alineación conceptual con información y transparencia. | Designar responsables y aprobar alcance. |
| Financiera | No hay evaluación monetaria atribuible al proyecto. | Registrar inversión, operación y beneficios observados. |

Que el SIS financie prestaciones de salud no acredita que este desarrollo académico ya tenga un presupuesto asignado. Tampoco la ausencia de costos en el Data Mart de atenciones significa que las prestaciones carezcan de financiamiento. Son objetos y fuentes diferentes.

### Cómo evaluar ahorro sin datos ficticios

Primero se registra el tiempo observado de un reporte con el proceso anterior y con el nuevo, manteniendo el mismo alcance. Luego se valida una tarifa de trabajo y el número de reportes comparables. Ahorro estimado por periodo = (horas anteriores − horas nuevas) × tarifa validada × reportes. Deben restarse soporte, licencias, almacenamiento y mantenimiento atribuibles. Hasta contar con esas entradas, el ahorro permanece no medido.

Una evaluación financiera completa requerirá flujos de caja y criterios aprobados para calcular VAN, TIR o relación beneficio/costo. No se reemplazan costos del sistema por transferencias nacionales del SIS ni se deduce rentabilidad a partir del número de atenciones.

### Riesgos y controles

Los riesgos principales son crecimiento del log, dependencia de un equipo, cambio del contrato de origen, interpretación indebida y falta de aprobación funcional. Se responde con pruebas de capacidad, copias de seguridad ensayadas, gestión de versiones, metadatos visibles y responsables. Gateway, roles y Power BI Service son una fase de despliegue, no funciones institucionales ya certificadas.

## 14. Conclusiones y recomendaciones

1. El piloto conserva una cadena verificable desde la recepción hasta las vistas de consumo. El conteo de filas y la suma de atenciones concilian por periodo entre normalizada y dimensional. El linaje permite distinguir los datos publicados de los intentos fallidos.

2. Las mejoras de semántica evitan confundir subcategorías del primer nivel, códigos de establecimientos con versiones, porcentajes de atenciones con cobertura poblacional y meses ausentes con actividad cero. Esas decisiones son parte de la calidad analítica, además del funcionamiento del ETL.

3. El extracto 2025 permite describir composición de servicios, planes y territorio. No permite por sí solo medir población atendida, acceso, calidad clínica, rentabilidad ni crecimiento nacional. Las pruebas sintéticas permanecen identificadas y separadas de la lectura de gestión.

4. El diagnóstico, Canvas, Ishikawa, FODA y BSC forman una propuesta coherente de servicio de información. La ponderación estratégica se sustenta como juicio documentado y revisable, no como resultado automático de SQL ni validación oficial del SIS.

| Prioridad | Acción verificable | Responsable propuesto |
|---|---|---|
| Inmediata | Aprobar catálogo y reglas de comparación; revisar las fichas con usuario funcional. | Responsable funcional y analista BI. |
| Antes de ampliar datos | Repetir la carga completa con log y almacenamiento dimensionados; registrar duración y recuperación. | DBA y responsable ETL. |
| Primer piloto de usuarios | Medir tiempo de tareas, errores de interpretación e incidencias. Comparar misma tarea y alcance. | Responsable de calidad y usuarios. |
| Escalamiento | Integrar afiliados/población y costos solo con claves, periodicidad, permisos y validaciones compatibles. | Gobierno de datos y responsables de fuente. |
| Operación compartida | Definir gateway, cuentas de servicio, roles, respaldo y calendario de actualización. | TI y seguridad de información. |

Se recomienda defender el proyecto como un piloto BI funcional y documentado. La adopción institucional y los beneficios financieros son decisiones posteriores sustentadas por evidencia adicional.

## Anexo A. Sustentación de 20 minutos

| Rol | Tiempo | Relato y demostración |
|---|---|---|
| Integrante 1 | 0:00–6:00 | Contexto, problema, PESTEL/FODA, Canvas, Ishikawa y objetivos. Distinguir institución y proyecto. |
| Integrante 2 | 6:00–13:00 | Arquitectura, grano, extracción desde la fuente, validaciones y ensayo incremental. Explicar los dos defectos corregidos. |
| Integrante 3 | 13:00–20:00 | Filtros y resultados del extracto 2025, cálculo de KPIs, límites, viabilidad y recomendaciones. |

### Demostración breve y reproducible

Preparar la instalación de demostración y abrir Power BI antes de exponer. Mostrar el alcance 2025 y explicar una tarjeta. En el script de pruebas aisladas, presentar la secuencia 5 → 9 → 9 y el cambio SQL 13 → 17 → baja. Abrir el resumen de aserciones. Terminar mostrando por qué H2 no tiene una variación válida. Las pruebas se ejecutan en el entorno aislado, no sobre datos históricos durante la exposición.

### Transiciones entre integrantes

Integrante 1: “El diagnóstico exige trazabilidad y definiciones claras. Ahora mostraremos cómo la arquitectura convierte esas necesidades en controles.” Integrante 2: “Los controles aseguran coherencia técnica. A continuación veremos qué significan las cifras publicadas y qué decisiones pueden apoyar.”

### Respuestas a preguntas exigentes

| Pregunta | Respuesta defendible |
|---|---|
| ¿Por qué tres bases? | Separan origen/auditoría, organización de entidades y consumo analítico. La complejidad adicional se justifica por trazabilidad y reconstrucción. |
| ¿Estos pesos son reales? | Son valoraciones propuestas con razones y escala explícita. Los hechos observados provienen de SQL; los pesos no. |
| ¿Por qué no ventas o ticket promedio? | La fuente registra atenciones, sin precios de venta ni transacciones comerciales. Se eligieron KPIs coherentes con su grano. |
| ¿Por qué no hay ganancia? | La finalidad inmediata es gestión de información pública. Una evaluación de ahorro necesita costos y tiempos medidos. |
| ¿Ya es nacional y productivo? | La fuente es nacional; la instalación contiene extractos parciales. El piloto está probado; el despliegue institucional requiere aceptación y capacidad. |

## Anexo B. Referencias y reproducibilidad

Las notas al pie identifican la evidencia en el lugar de cada afirmación. Las fuentes institucionales describen al SIS y las categorías de atención. Las consultas locales y pruebas describen exclusivamente esta instalación y versión del proyecto. Fecha de consulta: 1 de diciembre de 2026.

Seguro Integral de Salud. Datos de atenciones realizadas a los asegurados. https://www.datosabiertos.gob.pe/dataset/datos-de-atenciones-realizadas-los-asegurados-sis

Seguro Integral de Salud. Plan Estratégico Institucional 2025–2030, misión institucional. https://sairc-capacitacion.fissal.gob.pe/Transparencia/2025/05/PEI2025-2030_05.2025.pdf

Seguro Integral de Salud. Resolución Jefatural 000061-2025-SIS/J, 13 de mayo de 2025. https://busquedas.elperuano.pe/dispositivo/NL/2398711-1

Ministerio de Salud. Récord histórico: Minsa supera los 90 millones de atenciones de asegurados SIS en 2024, 29 de enero de 2025. https://www.gob.pe/institucion/minsa/noticias/1099173-record-historico-minsa-supera-los-90-millones-de-atenciones-de-asegurados-sis-en-2024

Ministerio de Salud. Servicios y categorías del primer nivel de atención de salud. https://www.gob.pe/16728-servicios-y-categorias-del-primer-nivel-de-atencion-de-salud

Microsoft. Power BI Desktop projects: report folder. https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report

Equipo del proyecto. Consulta directa de agregados SQL, 1 de diciembre de 2026, evidencias/20261201/consulta_sql.json. https://github.com/Keyvelcarhuapoma/sis-datamart-bi/blob/main/evidencias/20261201/consulta_sql.json

Equipo del proyecto. Pruebas reales de SSIS en tres bases aisladas, 1 de diciembre de 2026, 30 aserciones. https://github.com/Keyvelcarhuapoma/sis-datamart-bi/blob/main/evidencias/20261201/elt/resultado_pruebas.json

### Localización de la evidencia de la entrega

| Archivo o carpeta | Qué permite revisar |
|---|---|
| evidencias/20261201/consulta_sql.json | Agregados, conciliación por mes, integridad y estados de lotes. |
| evidencias/20261201/elt/resultado_pruebas.json | Aserciones reales del ensayo aislado y resultados esperados/observados. |
| pruebas/validar_elt_aislado.ps1 | Repetir el ensayo en bases nuevas de prefijo exclusivo. Las elimina al finalizar, salvo opción de conservarlas. |
| pruebas/verificar_modelo_powerbi.ps1 | Consultar medidas en el motor real de Power BI Desktop. |
| excel/ | Diagnóstico, formulación y BSC con fuentes, fórmulas y alcance. |
| documentacion/MATRIZ_CUMPLIMIENTO_RUBRICA.md | Correspondencia entre criterio evaluado, sección y archivo. |

La publicación en GitHub no despliega SQL Server ni carga los datos históricos. Para reproducir los totales reales se requieren los mismos recursos y extractos de origen. Los casos sintéticos incluidos permiten reproducir la lógica sin distribuir archivos masivos.

La calificación final depende de la revisión del docente y de la sustentación oral. La matriz de cumplimiento describe evidencia entregada; no es una autoasignación de 20 puntos.

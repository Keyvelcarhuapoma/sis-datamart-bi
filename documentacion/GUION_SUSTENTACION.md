# Guion de sustentación: 20 minutos, tres integrantes

Ensayar con cronómetro. Las pausas de demostración forman parte de los tiempos. Sustituir los nombres de rol por los integrantes reales; no atribuir aprobaciones al SIS.

## Integrante 1 — 0:00 a 6:00 — Problema y estrategia

**0:00–1:00. Apertura.** «Presentamos un Data Mart de atenciones SIS. Buscamos transformar archivos y movimientos SQL en información trazable para analizar servicios, territorio y planes. Nuestro resultado es un piloto académico funcional. No afirmamos que represente toda la actividad nacional ni que calcule pacientes únicos.» Mostrar portada y resultados comprobados: 10.348.151 atenciones de fuente real, 19 periodos que concilian y 30 comprobaciones del ensayo aislado.

**1:00–2:00. Institución y alcance.** «El SIS es un organismo público del sector salud, adscrito al MINSA. Su misión institucional se relaciona con la protección financiera en salud. La escala citada, 26,3 millones de afiliados, corresponde al cierre de 2024 y sirve como contexto; no es un denominador del reporte. La visión del producto propuesto es entregar información consistente, trazable y comprensible.» Señalar fuente y fecha.

**2:00–3:10. Problema e Ishikawa.** «El problema no es solo almacenar archivos: es interpretar cifras con estructuras, periodos y clasificaciones diferentes sin perder su origen. El Ishikawa organiza datos, método, medición, tecnología, gobierno y operación. Tenemos evidencia de extractos parciales, etiquetas I e I-1 y un incidente histórico del log. La aprobación de metas y roles institucionales no está acreditada.» No presentar hipótesis organizacionales como entrevistas realizadas.

**3:10–4:20. PESTEL y FODA.** «El acceso a datos públicos y los conectores son oportunidades. Los cambios del contrato de fuente son un riesgo externo. Internamente, las capas y controles son capacidades verificables; la cobertura histórica parcial y la dependencia local limitan el despliegue. De allí se derivan versionado, conciliación y formación de usuarios.» Abrir un factor con su fuente y justificación. «Los pesos son juicios explícitos: importancia de un factor dividida por la suma de importancias. No salen automáticamente de SQL. La calificación EFE mide la respuesta; EFI clasifica fortaleza o debilidad.» Mostrar un cálculo en Excel, sin afirmar validación oficial.

**4:20–5:20. Canvas.** «El usuario es el analista o gestor. La propuesta de valor combina trazabilidad, consistencia y alcance visible. Las actividades son recibir, validar, conciliar y publicar; los recursos son datos, diccionario y herramientas. Los costos identifican componentes, pero no tienen montos inventados. El valor público esperado se evaluará mediante uso, calidad y tiempos de trabajo.»

**5:20–6:00. Objetivos y transición.** «El BSC conecta capacidades con procesos, información útil y sostenibilidad operativa. Los plazos parten de T0, la aprobación del plan. Son una propuesta, no compromisos ya asumidos por una entidad. El diagnóstico exige trazabilidad y definiciones claras. Ahora mostraremos cómo la arquitectura convierte esas necesidades en controles.»

## Integrante 2 — 6:00 a 13:00 — Construcción y validación

**6:00–7:10. Arquitectura.** «La fuente entra por CSV/Excel o por eventos SQL. RAW conserva entrada, lote y auditoría; normalizada organiza entidades; dimensional prepara el hecho y cinco dimensiones. SSIS coordina y SQL ejecuta la transformación. Es un ELT: conservamos primero y transformamos en el servidor. Python y BCP apoyan recepción y carga; Power BI consume vistas con DirectQuery.» Justificar cada herramienta por su función, no por popularidad.

**7:10–8:20. Modelo.** «El hecho tiene una fila por periodo, versión de IPRESS, servicio, plan y combinación demográfica. cantidad_atenciones es la medida aditiva y filas_origen conserva linaje. Las dimensiones son tiempo, IPRESS, servicio, seguro y demografía. Una versión de atributos no es un establecimiento nuevo; por eso el KPI de establecimientos usa el código de negocio. No contamos pacientes porque la fuente no proporciona su identificador.» Mostrar el modelo y una relación varios a uno.

**8:20–9:40. Desde cero.** «Primero se identifica el recurso oficial y su periodo, se revisan las 17 columnas del contrato y se conserva el archivo y su huella. La recepción asigna lote y conserva códigos como texto. Luego se validan conversiones, obligatoriedad, mes, cantidad, longitudes y texto dañado. Los registros limpios alimentan entidades y meses afectados. La publicación compara filas y atenciones y confirma el lote solo si concilia.» Diferenciar archivo descargado, recibido, validado y publicado.

**9:40–11:10. Demostración controlada.** Abrir `evidencias/20261201/elt/resultado_pruebas.json`. «El ensayo usa tres bases nuevas y datos sintéticos. La carga inicial publica 5; la corrección produce 9; repetir no vuelve a sumar. Los rechazos y un fallo simulado conservan la versión anterior. Desde una base de 19, el alta SQL agrega 13 y llegamos a 32; la versión siguiente sustituye ese aporte por 17 y llegamos a 36; la baja retira 17 y volvemos a 19; la cola agrega 7 y llegamos a 26. La versión repetida se rechaza.» Si se ejecuta en vivo, preparar la instalación y realizarlo únicamente en bases aisladas.

**11:10–12:10. Qué se corrigió.** «Detectamos dos defectos. La baja con JSON vacío no generaba fila de control porque OPENJSON devolvía cero filas; ahora una fila semilla conserva el movimiento. El lanzador leía un LASTEXITCODE que podía ser ajeno o vacío; ahora verifica DTExec y estado real del lote mediante el script responsable. El ensayo comprobó ambos recorridos.» Mostrar cambios concretos en código y evidencia, sin narrar una historia ficticia de desarrollo.

**12:10–13:00. Alcance de la prueba.** «Pasaron 30 comprobaciones en 14 ejecuciones. El corte histórico concilia 19 periodos y no presenta hechos huérfanos. Esto prueba consistencia de los recorridos ensayados. No demuestra capacidad para cualquier volumen: la carga completa 2019 necesita un nuevo ensayo del log. Los controles aseguran coherencia técnica. Ahora veremos qué significan las cifras y qué decisiones pueden apoyar.»

## Integrante 3 — 13:00 a 20:00 — Resultados y defensa

**13:00–14:20. Una tarjeta, desde su fórmula.** Seleccionar 2025. «Tenemos 192.821 atenciones de julio a diciembre. Primer nivel suma 140.095; dividimos por 192.821 y obtenemos 72,7%. Incluye I, 1 e I-1 a I-4. La proporción mide composición, no resolutividad. En los ensayos 2026, 41 en I más 72 en I-1 son 113: primer nivel es 100%. El antiguo 36,3% omitía I-1.» Mostrar el cálculo y aplicar un filtro, explicando que cambia numerador y denominador.

**14:20–15:30. Lectura del dashboard.** «SIS Gratuito representa 76,0% de las atenciones; fuera de Lima, con el criterio textual declarado, 75,0%. Hay 6.733 códigos de IPRESS con actividad y seis meses con datos. Las tarjetas de calidad muestran atributos faltantes o de formato inválido. No equivalen a errores clínicos. Hora de consulta no indica cuándo terminó la carga.» Recorrer segmentación, selección cruzada y establecimiento.

**15:30–16:35. Hallazgo de servicios.** «Consulta externa concentra 64.996 atenciones, 33,7% del extracto. Esto justifica explorar su distribución y conversar con responsables funcionales. No prueba demanda insatisfecha ni permite asignar recursos por sí solo. El control de crecimiento, apoyo diagnóstico y emergencia completan la lectura, sin mezclar registros con pacientes.»

**16:35–17:35. Mapa de calor.** «El número es cantidad; el color es participación en el total del mes. Los intervalos son de visualización, sin carácter sanitario. Un color más intenso no demuestra peor calidad. Los meses vacíos no son cero demanda. El calendario de cobertura muestra por qué no calculamos crecimiento anual: cada año dispone de meses distintos.» Mostrar leyenda, una celda y el total de su mes.

**17:35–18:45. Viabilidad.** «El piloto es técnicamente viable en los recorridos pequeños probados. Para operación institucional faltan capacidad, responsables, respaldo y aceptación. Que el SIS tenga financiamiento público no incorpora costos a este Data Mart ni demuestra presupuesto aprobado para desplegarlo. Su finalidad es valor público: reducir incertidumbre y facilitar trabajo analítico. Para afirmar ahorro debemos medir antes y después la misma tarea, su tiempo y costo, descontando operación. No inventamos ROI ni ganancias.»

**18:45–20:00. Recomendaciones y cierre.** «Primero validar fichas y reglas con responsables funcionales. Después completar historia y probar capacidad. Luego medir uso y tiempos en un piloto de usuarios y planificar despliegue compartido. La entrega conecta diagnóstico, arquitectura, controles, visualización y decisiones. Su principal fortaleza es que cada cifra tiene origen y cada afirmación tiene un límite.» Reservar los últimos 20 segundos para abrir preguntas, sin exceder el tiempo.

## Preguntas de defensa

| Pregunta | Respuesta breve y verificable |
|---|---|
| ¿Dónde están las ventas y el ticket promedio de la guía? | Son ejemplos comerciales. La fuente SIS no contiene ventas ni precio; usamos KPIs compatibles con atenciones. |
| ¿Es 72,7% cobertura de la población? | No. Es la proporción de atenciones de primer nivel dentro del extracto filtrado. |
| ¿Puede afirmar inequidad entre regiones? | No con volumen solamente. Hacen falta población, necesidad sanitaria, capacidad y reporte comparable. |
| ¿Por qué no calcula crecimiento 2018–2025? | Los meses y la selección difieren. Una diferencia de extractos no estima crecimiento nacional. |
| ¿Cómo demuestra un incremental? | Clave y versión, aporte anterior sustituido o eliminado, conciliación de capas y evidencia de alta/cambio/baja. |
| ¿El proyecto ya está productivo por estar en GitHub? | GitHub distribuye archivos; la ejecución requiere SQL, SSIS y Power BI configurados. |
| ¿Por qué hay pesos EFE/EFI y no datos reales? | Los hechos están documentados; el peso expresa una valoración normalizada y revisable. No se disfraza como medición. |
| ¿Se obtendrá ganancia? | No está medida. El objetivo inmediato es información pública útil; ahorro o rentabilidad exigen una evaluación adicional con costos reales. |

# Correspondencia de la entrega con la rúbrica

Corte de evidencia: **1 de diciembre de 2026**. La matriz permite revisar cada exigencia y localizar su sustento. No asigna una nota ni certifica una sustentación que todavía debe realizar el equipo.

| Criterio | Máximo | Evidencia entregada | Cómo revisarla |
|---|---:|---|---|
| Diagnóstico estratégico | 4 | Informe §§1–5; Excel 01: Ficha institucional, PESTEL, EFE, EFI, Canvas e Ishikawa; Excel 02: FODA y objetivos | Contrastar misión y escala con fuentes institucionales. Seguir problema → causas → estrategias → objetivos. Distinguir valoraciones propuestas de hechos medidos. |
| Diseño técnico BI | 5 | Informe §§6–10; SQL, paquete SSIS, modelo semántico, catálogo de KPIs y diccionario | Revisar cinco dimensiones, grano, relaciones, transformación, validaciones, conciliación y cálculo manual del 72,7%. Repetir el ensayo aislado. |
| Dashboard Power BI | 5 | Proyecto PBIP con ocho páginas visibles y una de detalle; evidencia incorporada en los documentos; prueba DAX | Probar segmentación por año y territorio, selección cruzada, navegación, detalle, comparación y mapa de calor. SQL debe estar disponible. |
| Storytelling y resultados | 3 | Informe §§11–14; presentación; guion; cifras y recomendaciones trazables | Explicar consulta externa, composición por nivel, periodos incompletos, decisiones condicionadas y límites. Evitar afirmaciones de cobertura o rentabilidad sin denominadores. |
| Informe y sustentación | 3 | Informe Word; tres Excel; manual; presentación; guion de 20 minutos para tres roles | Ensayar tiempos y transiciones, comprobar legibilidad y preparar preguntas. El dominio y la exposición oral los demuestra el equipo. |

## Archivos de entrega

- `entrega_final/Informe_Final_DataMart_SIS.docx`: documento editable con referencias y anexos.
- `entrega_final/Informe_Final_DataMart_SIS.pdf`: informe de lectura de 18 páginas.
- `entrega_final/Presentacion_Final_DataMart_SIS.pdf`: 21 diapositivas para exponer.
- `entrega_final/Informe_Final_DataMart_SIS.md`: versión consultable en GitHub.
- `excel/01_Diagnostico_SIS.xlsx`: contexto, diagnóstico y método de valoración.
- `excel/02_Estrategias_SIS.xlsx`: formulación y objetivos.
- `excel/03_Balanced_Scorecard_SIS.xlsx`: indicadores, mapa y responsables propuestos.
- `PowerBI/SIS_Final_3BD.pbip`: reporte y modelo semántico editables.
- `documentacion/GUION_SUSTENTACION.md`: relato, tiempos y defensa.
- `documentacion/MANUAL_USUARIO.md`: operación y lectura del reporte.

## Evidencia que sí se comprobó

1. Consulta directa de la instalación: 1.040.000 filas de fuente real y 10.348.151 atenciones en extractos parciales 2018, 2019 y 2025; nueve filas sintéticas de 2026 con 113 atenciones.
2. Conciliación de filas de origen y atenciones para los 19 periodos publicados entre normalizada y dimensional; cero hechos huérfanos y 25 claves foráneas confiables en las tres capas.
3. Ensayo real con SSIS/DTExec en tres bases aisladas: 30 comprobaciones aprobadas, 14 ejecuciones controladas. Incluye corrección, repetición, rechazo, reversión, altas, cambios, bajas y cola SQL.
4. Apertura nativa del PBIP y 39 comprobaciones aprobadas contra el motor DAX. Las capturas integradas en los documentos corresponden al reporte real conectado a SQL.

## Límites que deben defenderse

- El origen nacional no convierte los extractos en totales nacionales completos. Los años tienen meses y volúmenes distintos.
- La carga histórica completa de 2019 registró un fallo de capacidad del log. La prueba pequeña aprobada no demuestra resuelto el volumen completo.
- No hay identificador de paciente, costo ni presupuesto integrado. No se calculan pacientes únicos, cobertura poblacional, utilidad, ROI ni ahorro logrado.
- Las metas 80/70/85% no tienen aprobación institucional acreditada y se retiraron de los indicadores activos.
- Pesos, calificaciones estratégicas, roles de adopción y plazos T0 son propuestas documentadas, no acuerdos oficiales del SIS.

## Ensayo antes de exponer

Abrir SQL y Power BI con anticipación; ensayar el guion en 20 minutos; mostrar una tarjeta y su consulta; explicar una limitación sin ocultarla; conservar evidencia de los ensayos. La calidad del material respalda la evaluación, pero el 20/20 depende del docente y de la sustentación.

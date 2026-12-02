# Fuentes y trazabilidad de la entrega final

Corte de SQL y ensayos ELT/DAX: **01/12/2026**. Revisión de los archivos Office y cierre de entrega: **02/12/2026**. Las fechas distinguen la captura del dato de la preparación del documento.

## Referencias institucionales y técnicas

- **Seguro Integral de Salud.** [Datos de atenciones realizadas a los asegurados](https://www.datosabiertos.gob.pe/dataset/datos-de-atenciones-realizadas-los-asegurados-sis).
- **Seguro Integral de Salud.** [Plan Estratégico Institucional 2025–2030, misión institucional](https://sairc-capacitacion.fissal.gob.pe/Transparencia/2025/05/PEI2025-2030_05.2025.pdf).
- **Seguro Integral de Salud.** [Resolución Jefatural 000061-2025-SIS/J, 13 de mayo de 2025](https://busquedas.elperuano.pe/dispositivo/NL/2398711-1).
- **Ministerio de Salud.** [Récord histórico: Minsa supera los 90 millones de atenciones de asegurados SIS en 2024, 29 de enero de 2025](https://www.gob.pe/institucion/minsa/noticias/1099173-record-historico-minsa-supera-los-90-millones-de-atenciones-de-asegurados-sis-en-2024).
- **Ministerio de Salud.** [Servicios y categorías del primer nivel de atención de salud](https://www.gob.pe/16728-servicios-y-categorias-del-primer-nivel-de-atencion-de-salud).
- **Microsoft.** [Power BI Desktop projects: report folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report).
- **Equipo del proyecto.** [Consulta directa de agregados SQL, 1 de diciembre de 2026, evidencias/20261201/consulta_sql.json](https://github.com/Keyvelcarhuapoma/sis-datamart-bi/blob/main/evidencias/20261201/consulta_sql.json).
- **Equipo del proyecto.** [Pruebas reales de SSIS en tres bases aisladas, 1 de diciembre de 2026, 30 aserciones](https://github.com/Keyvelcarhuapoma/sis-datamart-bi/blob/main/evidencias/20261201/elt/resultado_pruebas.json).

## Evidencia local reproducible

- [Agregados SQL](../evidencias/20261201/consulta_sql.json): conteos y sumas observados por año, mes, territorio y servicio.
- [Ensayo SSIS](../evidencias/20261201/elt/resultado_pruebas.json): 30 aserciones aprobadas en tres bases aisladas con datos sintéticos.
- [Consulta DAX](../evidencias/20261201/powerbi_dax.json): 39 comprobaciones contra el motor de Power BI Desktop, comparadas con SQL.
- [Excel nativo](../evidencias/20261201/excel_nativo.json): apertura y cálculo sin errores de fórmula; selector de años 2018, 2019 y 2025 contrastado.
- [Modelo Power BI](../PowerBI/SIS_Final_3BD.pbip): resumen y mapa de calor editables. Las capturas incorporadas en el informe y la presentación se conservan en esos documentos; no se distribuyen como archivos de imagen independientes.

## Qué proviene de cada fuente

Los conteos son observaciones de la instalación y sus extractos; no sustituyen los totales nacionales del publicador. La cifra de afiliados al cierre de 2024 solo describe escala institucional. El diccionario y las categorías del MINSA sustentan la interpretación; no acreditan completitud ni un padrón territorial actualizado.

Los códigos S01, S02 y siguientes son identificadores internos del catálogo de fuentes de los Excel. Su significado debe consultarse en la hoja de fuentes del libro correspondiente. No son códigos oficiales del SIS ni resultados generados por SQL.

La importancia, los pesos, las calificaciones EFE/EFI y las prioridades estratégicas son valoraciones técnicas propuestas con escala y justificación. La importancia se normaliza dividiéndola por la suma de importancias; el ponderado es peso por calificación. Su cálculo es reproducible, pero no se presenta como encuesta, aprobación institucional o dato estadístico observado. Las metas y plazos del BSC también requieren validación funcional.

## Identidad visual

Logo SIS reproducido desde [Seeklogo](https://seeklogo.com/vector-logo/562994/seguro-integral-de-salud-peru). Se utiliza como identificación del objeto de estudio; el proyecto es académico y no acredita una publicación oficial de la entidad.

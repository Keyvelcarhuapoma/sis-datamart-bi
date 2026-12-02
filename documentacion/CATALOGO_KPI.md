# Catálogo de indicadores y reglas de interpretación

Versión: 01/12/2026. Fuente de consumo: vistas `pbi` de `SIS_DIMENSIONAL`, mediante DirectQuery. Las proporciones mantienen el mismo contexto de filtros del denominador, y restringen el numerador con `KEEPFILTERS`. Un denominador sin atenciones devuelve vacío; un atributo ausente con denominador positivo puede representar 0% de incidencia.

| Indicador | Definición | Unidad y límite |
|---|---|---|
| Atenciones registradas | `SUM(Fact_Atenciones[cantidad_atenciones])` | Conteo agregado; no personas únicas. Tarjeta con número completo. |
| Filas publicadas | Suma de `filas_origen` del hecho | Registros de origen representados; no filas físicas del hecho ni atenciones. |
| Periodos publicados / meses con datos | Conteo distinto de periodos con hechos en el contexto | Presencia de datos; no acredita mes completo. |
| Primer nivel | Atenciones de niveles `I`, `1`, `I-1`, `I-2`, `I-3`, `I-4` / total de atenciones | % de composición; no resolutividad ni cobertura poblacional. |
| SIS Gratuito | Atenciones del plan SIS Gratuito / total de atenciones | % de atenciones, no porcentaje de afiliados asegurados. |
| Fuera de Lima | Atenciones con región informada distinta de LIMA y LIMA METROPOLITANA / total | Criterio textual original explícito; no mide inequidad ni acceso. |
| IPRESS con actividad | Códigos de IPRESS distintos, no vacíos y con atenciones positivas | Establecimientos por clave de negocio; no cuenta versiones de atributos como establecimientos nuevos. |
| Atenciones sin nivel informado | Atenciones de nivel vacío, 0, NO INFORMADO o SIN DATO / total | Incidencia de calidad del atributo; no nivel clínico. |
| Atenciones con ubigeo no válido | Atenciones cuyo ubigeo no tiene seis caracteres, prefijo 01–25 o cuatro caracteres finales numéricos / total | Control de formato y prefijo. No contrasta existencia en un padrón oficial de distritos. |
| Participación territorial mensual | Atenciones de la región / atenciones de todas las regiones del mismo mes y restantes filtros | Base del color del mapa de calor. No es un umbral sanitario. |
| Variación H2 | Comparación solo cuando existen ambos semestres comparables | Vacío si falta base. No imputar un semestre ni convertir la ausencia en 0%. |
| Hora de consulta | Hora de ejecución de la consulta del reporte | No es fecha de publicación ni certificado de carga completada. |

## Ejemplo replicable: 2025

En el extracto julio–diciembre: total = **192.821**, primer nivel = **140.095**.

`140.095 / 192.821 × 100 = 72,655...%`, presentado como **72,7%**.

SIS Gratuito: `146.545 / 192.821 = 76,0005...%`. Fuera de Lima: `144.694 / 192.821 = 75,0406...%`. Los tres numeradores pertenecen al mismo contexto temporal; no se suman sus porcentajes porque los grupos se superponen.

## Caso que detectó una clasificación incompleta

Los ensayos 2026 tienen 41 atenciones en `I` y 72 en `I-1`. El numerador correcto es 113 y la proporción es **100%**. Contar únicamente `I` producía 36,3% y omitía la subcategoría I-1. Los ensayos quedan fuera de las páginas de gestión, pero son visibles en la página técnica.

## Mapa de calor

Cada celda contiene la cantidad de atenciones. Su color representa la participación de esa región en el total del mes: menos de 3%, de 3% a menos de 10%, de 10% a menos de 20%, y desde 20%. Son intervalos de visualización propuestos, sin metas institucionales. Los meses sin registros permanecen vacíos. Una celda vacía no demuestra cero demanda ni ausencia de atención.

## Metas retiradas y mediciones futuras

Las referencias heredadas de 80%, 70% y 85% devuelven vacío y no generan brechas activas. Para incorporar metas se requiere definición, responsable, aprobación, periodo y población o ámbito pertinente. Para cobertura poblacional hacen falta afiliados/población compatibles; para rentabilidad o ahorro hacen falta costos y tiempos medidos. No se sustituyen por datos inventados.

Las consultas reproducibles y su corte están en `evidencias/20261201/consulta_sql.json` y `powerbi_dax.json`. Una nueva carga cambia los totales y requiere un nuevo corte de conciliación.

# Data Mart SIS | Integración, análisis y planeamiento estratégico

Proyecto académico para integrar registros agregados de atenciones del Seguro Integral de Salud, conservar su trazabilidad y analizarlos con Power BI. Incluye tres libros de planeamiento estratégico.

## Entrega final y rúbrica

Corte de datos: **1 de diciembre de 2026**. Entrega revisada el **2 de diciembre de 2026**: diagnóstico articulado, Canvas e Ishikawa, arquitectura, KPIs, reporte Power BI, informe y sustentación. Consulta la [matriz de cumplimiento](documentacion/MATRIZ_CUMPLIMIENTO_RUBRICA.md) para localizar la evidencia de los cinco criterios. La nota final depende del docente y de la defensa oral.

- [Informe final editable en Word](entrega_final/Informe_Final_DataMart_SIS.docx) con [PDF](entrega_final/Informe_Final_DataMart_SIS.pdf) y [versión de lectura en GitHub](entrega_final/Informe_Final_DataMart_SIS.md).
- [Presentación final, 21 diapositivas en PDF](entrega_final/Presentacion_Final_DataMart_SIS.pdf).
- [Fuentes y separación entre hechos y valoraciones](documentacion/FUENTES_RUBRICA.md).
- [Guion de 20 minutos para tres integrantes](documentacion/GUION_SUSTENTACION.md).
- [Catálogo de KPIs y cálculos](documentacion/CATALOGO_KPI.md).
- [Cambios y verificaciones de esta versión](documentacion/CIERRE_20261201.md).
- [Evidencia de validación SQL y Power BI](evidencias/20261201/).

El archivo `ENTREGA_SHA256.json` registra los bytes y la huella SHA-256 de cada archivo versionado, excluyendo el propio manifiesto. Las huellas corresponden a los contenidos canónicos de Git y a la descarga ZIP; Git puede convertir los saltos de línea al extraer un clon en Windows.

La entrega conserva código, modelos editables, documentos y resultados de validación. No incluye archivos de imagen independientes; los recursos visuales integrados en el informe y la presentación se conservan dentro de esos documentos.

## Arquitectura

```text
CSV / Excel y eventos SQL
             |
          SSIS / ELT
             |
SIS_RAW -> SIS_NORMALIZADA -> SIS_DIMENSIONAL -> Power BI
```

RAW conserva la entrada y auditoría. La capa normalizada organiza las entidades. La dimensional agrega hechos con cinco dimensiones: tiempo, IPRESS, servicio, seguro y demografía. Las atenciones no representan pacientes únicos.

## Contenido

| Carpeta o archivo | Contenido |
|---|---|
| `sql/` | Creación de bases lógicas, tablas, procedimientos, vistas y ejemplos incrementales |
| `motor/` | Paquete y proyecto SSIS, SQL de transformación y fuentes de compilación |
| `app/` | Centro local de cargas CSV/Excel y publicación de eventos SQL |
| `PowerBI/` | Proyecto PBIP, reporte y modelo semántico |
| `excel/` | Diagnóstico, formulación estratégica y Balanced Scorecard |
| `ejemplos/` | Casos sintéticos para demostrar aceptación, corrección y rechazo |
| `documentacion/` | Manual, diccionario, arquitectura, alcance y fuentes |
| `entrega_final/` | Informe en Word y PDF, presentación y versión de lectura del informe |
| `evidencias/` | Resultados verificables de SQL, SSIS, DAX y Excel |
| `pruebas/` | Verificación de archivos y ensayos funcionales reproducibles |

## Requisitos

- Windows y Windows PowerShell 5.1.
- SQL Server compatible con el proyecto y SSIS **170 / SQL Server 2025** instalado. El paquete no es intercambiable automáticamente con otro runtime SSIS.
- Proveedor Microsoft OLE DB Driver 19 y permisos Windows para las bases del proyecto.
- Python 3.10 o superior con Tkinter. La lectura de Excel utiliza openpyxl.
- Power BI Desktop con soporte de proyectos PBIP. Visual Studio con extensión SSIS es opcional para editar la solución.

El perfil distribuido utiliza `localhost` y autenticación integrada de Windows. No se incluyen usuarios ni contraseñas. Para otro servidor deben ajustarse también las conexiones de la aplicación, SSIS y el modelo semántico.

## Instalación en un equipo nuevo

1. Clona o descarga este repositorio en una carpeta corta, por ejemplo `C:\Proyectos\SIS`.
2. Crea el entorno de Python desde esa carpeta:

   ```powershell
   py -3 -m venv .venv
   .\.venv\Scripts\python.exe -m pip install -r requirements.txt
   ```

3. Configura la ruta local de entrada del paquete:

   ```powershell
   powershell.exe -NoProfile -File .\Configurar_Proyecto.ps1
   ```

4. Ejecuta `RECONSTRUIR_BD.cmd`. Crea `SIS_RAW`, `SIS_NORMALIZADA` y `SIS_DIMENSIONAL` y aplica su estructura. Se requiere permiso de creación de bases. El inicializador rechaza bases existentes que no tengan la marca del proyecto y establece MAXDOP=1 dentro de las tres bases del proyecto.
5. Abre `INICIAR.cmd` y carga un caso sintético de `ejemplos`. La recreación de la estructura no carga millones de registros históricos.
6. Abre `PowerBI/SIS_Final_3BD.pbip` y conecta con autenticación Windows a `localhost`.

No se ejecuta la instalación ni la carga por clonar este repositorio. GitHub conserva los archivos; SQL Server y Power BI se ejecutan en el equipo que configure el proyecto.

## Demostración

| Acción | Archivo o control | Resultado esperado |
|---|---|---|
| Alta de un mes de prueba | `ejemplos/01_nuevo_2026_UTF8.csv` | Publicación confirmada de un caso pequeño |
| Corrección del mismo mes | `ejemplos/02_correccion_2026_UTF8.csv` | Sustitución dentro del ámbito y conciliación |
| Reenvío idéntico | El mismo archivo otra vez | Sin duplicación de la publicación |
| Rechazo | Ejemplos identificados como RECHAZADO | Incidencia registrada sin publicación parcial |
| Evento incremental SQL | `sql/91_Prueba_Incremental_EndToEnd.sql` | Entrada, publicación y verificación en las tres capas |

Los archivos representan snapshots completos de un ámbito de demostración. Los movimientos individuales se reciben por la interfaz SQL con clave y versión. Las pruebas modifican las bases del proyecto; deben ejecutarse en una instalación de demostración, no sobre otras bases de trabajo.

## Planeamiento y análisis

- `excel/01_Diagnostico_SIS.xlsx`: ficha institucional, PESTEL, dependencias, EFE, EFI, Canvas, Ishikawa y capacidades.
- `excel/02_Estrategias_SIS.xlsx`: FODA, objetivos, matrices adaptadas y secuencia de decisión.
- `excel/03_Balanced_Scorecard_SIS.xlsx`: OCP, indicadores, mapa y responsables.

Los pesos y calificaciones son propuestas técnicas justificadas, no mediciones oficiales. Los OLP tienen un horizonte propuesto de 24 meses y el primer despliegue operativo es de 30–60 días desde la aprobación del plan. Las matrices comerciales que requieren variables no disponibles se presentan como adaptaciones explícitas, sin inventar rentabilidad o mercado.

## Datos, alcance y estado

La instalación de origen contiene extractos de 2018, 2019 y 2025 con meses diferentes, además de ensayos 2026. El repositorio no incluye el respaldo de esas bases ni sus datos masivos. Los conteos históricos, fuentes, limitaciones e incidencias pendientes se detallan en [Alcance y fuentes](documentacion/ALCANCE_Y_FUENTES.md).

El modelo Power BI usa DirectQuery y necesita SQL Server disponible. La hora de consulta no demuestra que una carga haya terminado. Las referencias heredadas 80/70/85% se retiraron de los indicadores activos por no contar con aprobación funcional acreditada. Las páginas de gestión presentan 2018, 2019 y 2025; la página técnica conserva visibles los ensayos 2026.

El corte real contiene 10.348.151 atenciones de extractos parciales y 113 atenciones sintéticas identificadas. En 2025, el extracto julio–diciembre tiene 192.821 atenciones. La nueva página **07 Calor mensual** combina cantidad y participación territorial mensual, sin interpretar los colores como metas sanitarias.

## Documentación

- [Manual de usuario](documentacion/MANUAL_USUARIO.md)
- [Diccionario de datos](documentacion/DICCIONARIO_DATOS.json)
- [Diagrama completo](documentacion/DIAGRAMA_COMPLETO.html)
- [Preparación para GitHub](documentacion/CAMBIOS_PARA_GITHUB.md)

## Verificación sin conectar a SQL

```powershell
py -3 pruebas/verificar_entrega.py
```

Comprueba la entrega local, no ejecuta el ETL ni sustituye una prueba funcional de extremo a extremo.

## Verificación funcional

```powershell
powershell.exe -NoProfile -File pruebas/validar_elt_aislado.ps1
```

El ensayo crea tres bases de nombre exclusivo, configura una copia temporal del paquete y ejecuta SSIS. Las elimina al finalizar. Requiere los mismos componentes que la instalación. El resultado registrado en [resultado_pruebas.json](evidencias/20261201/elt/resultado_pruebas.json) tiene **30 comprobaciones aprobadas**. No carga ni modifica los históricos del proyecto.

Con el PBIP actualizado abierto, se pueden contrastar medidas reales:

```powershell
powershell.exe -NoProfile -File pruebas/verificar_modelo_powerbi.ps1
```

La baja SQL con JSON vacío y el control del resultado del lanzador incremental se corrigieron y se probaron. El incidente histórico de capacidad del log en la carga masiva 2019 permanece documentado y necesita otro ensayo de volumen; la prueba pequeña no lo certifica resuelto.

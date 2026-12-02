# Manual básico de usuario

## Preparar el equipo

Sigue primero la instalación del README. Se requieren las tres bases y SSIS 170. La aplicación no instala SQL Server ni SSIS.

## Cargar un archivo

1. Abre `INICIAR.cmd`.
2. Pulsa **Subir snapshot mensual** y selecciona un CSV o Excel de `ejemplos`.
3. Espera la confirmación **PUBLICADO_SQL**. Una recepción no es una publicación confirmada.
4. Si aparece **REQUIERE_REVISION**, abre la evidencia de esa recepción en `operacion` y revisa el lote. No modifiques estados para ocultar errores.

Cada archivo debe contener un snapshot completo de los meses incluidos dentro del ámbito de demostración. Los meses no recibidos se conservan. Un archivo parcial no equivale a un movimiento incremental.

## Probar el incremental

1. En SSMS abre `sql/91_Prueba_Incremental_EndToEnd.sql` conectado a SIS_RAW.
2. Ejecuta el bloque de entrada de la prueba. Utiliza una clave y una versión superior a la recibida para esa clave.
3. En la aplicación pulsa **Publicar cambios SQL**.
4. Espera **PUBLICADO_INCREMENTAL**. **SIN_PENDIENTES** solo indica que no se encontró trabajo en la cola.
5. Ejecuta el bloque de verificación del script para contrastar RAW, normalizada y dimensional. Revisa además el estado del lote.

## Consultar Power BI

Abre `PowerBI/SIS_Final_3BD.pbip`. Usa autenticación Windows contra localhost. El modelo usa DirectQuery, por lo que necesita SQL Server disponible. Un repositorio Git no sustituye a SQL Server ni aloja un dashboard en ejecución.

- Atenciones suma `cantidad_atenciones`; no cuenta personas únicas.
- Períodos publicados cuenta períodos con hechos. Tener registros no acredita completitud.
- Hora de consulta usa NOW(); no indica la última carga completada.
- Los porcentajes de planes y nivel describen el ámbito filtrado. La tarjeta de atenciones muestra el número completo para evitar redondear un valor pequeño a 0,00 millones.
- Primer nivel incluye I, 1 e I-1 a I-4. Las IPRESS se cuentan por su código, sin duplicar versiones de atributos.
- Las referencias 80%, 70% y 85% heredadas se retiraron de las tarjetas activas por no tener acreditación de meta oficial.
- Las páginas de gestión excluyen los ensayos 2026 y abren por defecto en 2025. La página técnica permite revisar los ensayos publicados.

### Recorrido sugerido

1. En **01 Resumen**, seleccionar 2025: deben verse 192.821 atenciones, 72,7% de primer nivel y seis meses con datos en el corte del 01/12/2026. Los nuevos eventos o cargas pueden cambiar ese corte.
2. En **02 Territorio**, filtrar región y provincia. Seleccionar una barra cruza los restantes visuales. Revisar siempre si persisten filtros antes de comparar otra región.
3. En **03 Perfil y servicios**, interpretar servicio, plan y demografía como composición de atenciones. No inferir recurrencia de pacientes.
4. En **04 Comparación**, revisar meses disponibles. Un indicador vacío por falta de base comparable es correcto y no debe reemplazarse por cero.
5. En **05 Establecimientos**, usar los selectores de territorio y establecimiento antes de revisar la tabla.
6. En **06 Alcance y criterios**, comprobar unidad, periodos y limitaciones.
7. En **07 Calor mensual**, cada celda muestra cantidad y el color representa participación en el mes: <3%, 3–<10%, 10–<20% y ≥20%. Los umbrales son visuales, no metas sanitarias. Vacío significa que no hay registros en ese contexto, sin acreditar ausencia de atención.

Los totales del extracto 2025 corresponden a julio–diciembre, 2019 a enero–febrero y 2018 a enero–abril. No usar esos totales para calcular crecimiento anual. Para restablecer un filtro de selección visual, volver a pulsar el elemento seleccionado o limpiar su segmentación. La navegación de botones en Power BI Desktop requiere Ctrl+clic; las pestañas inferiores abren directamente las páginas.

### Confirmar una publicación

Revisar estado del lote, validaciones y conciliación, no solo la barra de progreso. `SIN_PENDIENTES` significa que la cola no tenía eventos disponibles en esa ejecución; puede coexistir con intentos fallidos anteriores. `REQUIERE_REVISION` exige leer la evidencia y resolver la causa. No cambiar a mano un estado a EXITOSO ni reutilizar una versión ya recibida.

## Consultar los Excel

En `excel` están diagnóstico, estrategias y BSC. Las entradas de valoración estratégica son propuestas técnicas justificadas. No se interpretan como mediciones institucionales. El BSC permite seleccionar 2018, 2019 o 2025; conserva los datos de origen como una instantánea.

## Cerrar y revisar

Espera a que termine una carga antes de cerrar la aplicación. Los archivos de operación permanecen locales y están excluidos de Git. El repositorio no incluye una tarea programada instalada automáticamente.

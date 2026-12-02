param([string]$Servidor='localhost',[string]$Destino=(Join-Path $PSScriptRoot '../evidencias/20261201'))
$ErrorActionPreference='Stop'
New-Item -ItemType Directory -Path $Destino -Force|Out-Null
$cn=[System.Data.SqlClient.SqlConnection]::new("Data Source=$Servidor;Initial Catalog=SIS_DIMENSIONAL;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;Connect Timeout=10")
$cn.Open()
function Datos([string]$sql){
 $cmd=$cn.CreateCommand();$cmd.CommandTimeout=180;$cmd.CommandText="SET NOCOUNT ON; $sql FOR JSON PATH,INCLUDE_NULL_VALUES"
 $rd=$cmd.ExecuteReader();$sb=[Text.StringBuilder]::new();try{while($rd.Read()){[void]$sb.Append($rd.GetString(0))}}finally{$rd.Close()}
 return ,@(($sb.ToString()|ConvertFrom-Json))
}
try{
 $e=[ordered]@{capturado_utc=[DateTime]::UtcNow.ToString('o');metodo='Consulta directa SQL; agregados sin datos personales';ambito='Extractos parciales 2018, 2019, 2025; 2026 sintetico'}
 $e.anual=Datos @'
SELECT t.anio,COUNT_BIG(*) filas,SUM(f.cantidad_atenciones) atenciones,COUNT(DISTINCT t.periodo_codigo) meses,
 SUM(CASE WHEN i.nivel_eess IN(N'I',N'1',N'I-1',N'I-2',N'I-3',N'I-4') THEN f.cantidad_atenciones ELSE 0 END) primer_nivel,
 SUM(CASE WHEN i.nivel_eess IN(N'0',N'',N'SIN DATO',N'NO INFORMADO') THEN f.cantidad_atenciones ELSE 0 END) nivel_no_informado,
 SUM(CASE WHEN s.plan_seguro LIKE N'%GRATUITO%' THEN f.cantidad_atenciones ELSE 0 END) gratuito,
 SUM(CASE WHEN i.region NOT IN(N'LIMA',N'LIMA METROPOLITANA',N'',N'0',N'SIN DATO',N'NO INFORMADO') THEN f.cantidad_atenciones ELSE 0 END) fuera_lima,
 COUNT(DISTINCT CASE WHEN f.cantidad_atenciones>0 THEN i.cod_ipress END) ipress,
 SUM(CASE WHEN i.ubigeo_valido=0 THEN f.cantidad_atenciones ELSE 0 END) ubigeo_no_valido
 FROM dm.Fact_Atenciones f JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk JOIN dm.Dim_IPRESS i ON i.id_ipress_sk=f.id_ipress_sk JOIN dm.Dim_Seguro s ON s.id_seguro_sk=f.id_seguro_sk GROUP BY t.anio ORDER BY t.anio
'@
 $e.mensual=Datos @'
SELECT t.anio,t.numero_mes mes,t.periodo_codigo,COUNT_BIG(*) filas,SUM(f.cantidad_atenciones) atenciones,
 SUM(CASE WHEN i.nivel_eess IN(N'I',N'1',N'I-1',N'I-2',N'I-3',N'I-4') THEN f.cantidad_atenciones ELSE 0 END) primer_nivel,
 SUM(CASE WHEN s.plan_seguro LIKE N'%GRATUITO%' THEN f.cantidad_atenciones ELSE 0 END) gratuito,
 SUM(CASE WHEN i.region IN(N'',N'0',N'SIN DATO',N'NO INFORMADO') THEN f.cantidad_atenciones ELSE 0 END) region_no_informada
 FROM dm.Fact_Atenciones f JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk JOIN dm.Dim_IPRESS i ON i.id_ipress_sk=f.id_ipress_sk JOIN dm.Dim_Seguro s ON s.id_seguro_sk=f.id_seguro_sk GROUP BY t.anio,t.numero_mes,t.periodo_codigo ORDER BY t.periodo_codigo
'@
 $e.territorio_2025=Datos @'
SELECT i.region,t.numero_mes mes,SUM(f.cantidad_atenciones) atenciones FROM dm.Fact_Atenciones f JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk JOIN dm.Dim_IPRESS i ON i.id_ipress_sk=f.id_ipress_sk WHERE t.anio=2025 GROUP BY i.region,t.numero_mes ORDER BY i.region,t.numero_mes
'@
 $e.servicios_2025=Datos @'
SELECT TOP(10) s.cod_servicio,s.desc_servicio,SUM(f.cantidad_atenciones) atenciones FROM dm.Fact_Atenciones f JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk JOIN dm.Dim_Servicio s ON s.id_servicio_sk=f.id_servicio_sk WHERE t.anio=2025 GROUP BY s.cod_servicio,s.desc_servicio ORDER BY atenciones DESC,s.cod_servicio
'@
 $e.conciliacion=Datos @'
SELECT n.anio,n.mes,n.filas_normalizada,d.filas_dimensional,n.atenciones_normalizada,d.atenciones_dimensional,
 CASE WHEN n.filas_normalizada=d.filas_dimensional AND n.atenciones_normalizada=d.atenciones_dimensional THEN 1 ELSE 0 END cumple
 FROM (SELECT anio,mes,COUNT_BIG(*) filas_normalizada,SUM(cantidad_atenciones) atenciones_normalizada FROM SIS_NORMALIZADA.oltp.Registro_Atencion GROUP BY anio,mes)n
 FULL JOIN (SELECT t.anio,t.numero_mes mes,SUM(f.filas_origen) filas_dimensional,SUM(f.cantidad_atenciones) atenciones_dimensional FROM dm.Fact_Atenciones f JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk GROUP BY t.anio,t.numero_mes)d ON n.anio=d.anio AND n.mes=d.mes ORDER BY COALESCE(n.anio,d.anio),COALESCE(n.mes,d.mes)
'@
 $e.integridad=Datos @'
SELECT N'SIS_RAW' base,COUNT(*) fk,SUM(CASE WHEN is_disabled=1 OR is_not_trusted=1 THEN 1 ELSE 0 END) no_confiables FROM SIS_RAW.sys.foreign_keys
UNION ALL SELECT N'SIS_NORMALIZADA',COUNT(*),SUM(CASE WHEN is_disabled=1 OR is_not_trusted=1 THEN 1 ELSE 0 END) FROM SIS_NORMALIZADA.sys.foreign_keys
UNION ALL SELECT N'SIS_DIMENSIONAL',COUNT(*),SUM(CASE WHEN is_disabled=1 OR is_not_trusted=1 THEN 1 ELSE 0 END) FROM SIS_DIMENSIONAL.sys.foreign_keys
'@
 $e.calidad=Datos @'
SELECT COUNT_BIG(*) filas,SUM(CASE WHEN t.id_tiempo_sk IS NULL OR i.id_ipress_sk IS NULL OR s.id_servicio_sk IS NULL OR p.id_seguro_sk IS NULL OR d.id_demografia_sk IS NULL THEN CONVERT(bigint,1) ELSE 0 END) huerfanos,
 SUM(CASE WHEN f.cantidad_atenciones<0 THEN CONVERT(bigint,1) ELSE 0 END) atenciones_negativas,
 SUM(CASE WHEN t.numero_mes NOT BETWEEN 1 AND 12 THEN CONVERT(bigint,1) ELSE 0 END) meses_invalidos
 FROM dm.Fact_Atenciones f LEFT JOIN dm.Dim_Tiempo t ON t.id_tiempo_sk=f.id_tiempo_sk LEFT JOIN dm.Dim_IPRESS i ON i.id_ipress_sk=f.id_ipress_sk LEFT JOIN dm.Dim_Servicio s ON s.id_servicio_sk=f.id_servicio_sk LEFT JOIN dm.Dim_Seguro p ON p.id_seguro_sk=f.id_seguro_sk LEFT JOIN dm.Dim_Demografia d ON d.id_demografia_sk=f.id_demografia_sk
'@
 $e.publicacion=Datos 'SELECT version,id_lote,fecha FROM dm.Publicacion'
 $e.lotes=Datos "SELECT TOP(12) modo,estado,fecha_inicio,fecha_fin,filas_origen,filas_aceptadas,filas_rechazadas,filas_dm,atenciones_dm FROM SIS_RAW.etl.Lotes ORDER BY fecha_inicio DESC"
 $e|ConvertTo-Json -Depth 12|Set-Content -LiteralPath (Join-Path $Destino 'consulta_sql.json') -Encoding utf8
 @($e.mensual)|Export-Csv (Join-Path $Destino 'mensual.csv') -NoTypeInformation -Encoding utf8
 @($e.territorio_2025)|Export-Csv (Join-Path $Destino 'territorio_2025.csv') -NoTypeInformation -Encoding utf8
 if(@($e.conciliacion|Where-Object cumple -ne 1).Count){throw 'Diferencias entre normalizada y dimensional'}
 Write-Output ($e.anual|ConvertTo-Json -Compress)
 Write-Output ('Conciliacion: '+$e.conciliacion.Count+' periodos. Integridad: '+($e.integridad|ConvertTo-Json -Compress))
}finally{$cn.Dispose()}

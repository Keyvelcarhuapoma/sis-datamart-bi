param([string]$Destino=(Join-Path $PSScriptRoot '../evidencias/20261201/elt'),[switch]$ConservarBases)
# Prueba real de SSIS con bases nuevas y nombres exclusivos. Nunca carga datos en las bases SIS originales.
$ErrorActionPreference='Stop'
$repo=Split-Path $PSScriptRoot
$token=[guid]::NewGuid().ToString('N').Substring(0,8)
$prefijo='SIS_QA_'+$token
$trabajo=Join-Path ([IO.Path]::GetTempPath()) ('sis_rubrica_'+$token)
$names=[ordered]@{'SIS_NORMALIZADA'=($prefijo+'_NORMALIZADA');'SIS_DIMENSIONAL'=($prefijo+'_DIMENSIONAL');'SIS_RAW'=($prefijo+'_RAW')}
$cn=[System.Data.SqlClient.SqlConnection]::new('Data Source=localhost;Initial Catalog=master;Integrated Security=True;Encrypt=True;TrustServerCertificate=True')
$cn.Open()
function Scalar([string]$sql){$cmd=$cn.CreateCommand();$cmd.CommandTimeout=120;$cmd.CommandText=$sql;return $cmd.ExecuteScalar()}
function Exec([string]$sql){[void](Scalar $sql)}
$resultados=[Collections.Generic.List[object]]::new()
function Total {return [long](Scalar ("SELECT COALESCE(SUM(cantidad_atenciones),0) FROM ["+$names['SIS_DIMENSIONAL']+"].dm.Fact_Atenciones"))}
function Registrar($caso,$esperado,$obtenido,$detalle){
 $ok=($esperado -eq $obtenido);$resultados.Add([ordered]@{caso=$caso;esperado=$esperado;obtenido=$obtenido;cumple=$ok;detalle=$detalle})
 Write-Output "$caso : $ok ($obtenido)"
 if(-not $ok){throw "Fallo de asercion: $caso"}
}
function Cargar($caso,$archivo,[switch]$Fallo,[switch]$Rollback,[switch]$SQL){
 $dir=Join-Path $Destino $caso
 $args=@('-NoProfile','-ExecutionPolicy','Bypass','-File')
 if($SQL){$args+=@(Join-Path $trabajo 'motor/Ejecutar_Incremental.ps1');$args+=@('-CarpetaEvidencia',$dir)}else{
  $args+=@(Join-Path $trabajo 'motor/Ejecutar_3BD.ps1');$args+=@('-Archivo',(Join-Path $trabajo ('ejemplos/'+$archivo)),'-CarpetaEvidencia',$dir)
  if($Rollback){$args+='-SimularFallo'}
 }
 $psArgs=($args|ForEach-Object {'"'+([string]$_).Replace('"','\"')+'"'}) -join ' '
 $proceso=Start-Process -FilePath powershell.exe -ArgumentList $psArgs -WindowStyle Hidden -Wait -PassThru -RedirectStandardOutput (Join-Path $Destino ($caso+'.log')) -RedirectStandardError (Join-Path $Destino ($caso+'.error.log'))
 $salida=$proceso.ExitCode
 if($Fallo){Registrar ($caso+'_rechazo') $true ($salida -ne 0) 'El ejecutor debe devolver error y conservar la publicacion previa.'}
 else{Registrar ($caso+'_ejecucion') 0 $salida 'DTExec y conciliacion confirmados por el ejecutor.'}
}
function Cambio($version,$operacion,$cantidad,$cola=$false){
 $datos=[ordered]@{ANIO='2026';MES='10';REGION='LIMA';PROVINCIA='LIMA';UBIGEO_DISTRITO='150101';DISTRITO='LIMA';COD_UNIDAD_EJECUTORA='9999';DESC_UNIDAD_EJECUTORA='UNIDAD PRUEBA AISLADA';COD_IPRESS='QA0001';IPRESS='IPRESS PRUEBA AISLADA';NIVEL_EESS='I-1';PLAN_SEGURO='SIS GRATUITO';COD_SERVICIO='QA01';DESC_SERVICIO='SERVICIO PRUEBA AISLADA';SEXO='MASCULINO';GRUPO_EDAD='18 - 29 ANOS';ATENCIONES=[string]$cantidad}|ConvertTo-Json -Compress
 if($operacion -eq 'D'){$datos='{}'}
 $proc=if($cola){'RecibirCambio'}else{'InsertarRegistroOrigen'}
 $sql="USE ["+$names['SIS_RAW']+"]; EXEC raw.$proc @ClaveOrigen=N'QA-INCREMENTAL',@Version=$version,@Operacion='$operacion',@Datos=N'"+$datos.Replace("'","''")+"';"
 Exec $sql
}
$inicio=[DateTime]::UtcNow
try{
 New-Item -ItemType Directory -Path $trabajo,$Destino -Force|Out-Null
 foreach($db in $names.Values){if($db -notmatch '^SIS_QA_[a-f0-9]{8}_(RAW|NORMALIZADA|DIMENSIONAL)$'){throw 'Nombre de prueba inseguro'};if((Scalar "SELECT DB_ID(N'$db')") -ne [DBNull]::Value){throw 'La base de prueba ya existe. Se cancela para proteger datos.'}}
 foreach($folder in @('motor','sql','ejemplos')){Copy-Item (Join-Path $repo $folder) $trabajo -Recurse}
 Copy-Item (Join-Path $repo 'Inicializar.ps1') $trabajo
 Get-ChildItem $trabajo -File -Recurse|Where-Object Extension -in '.ps1','.sql','.cs','.dtsx','.params','.database','.dtproj'|ForEach-Object{
  $txt=Get-Content -LiteralPath $_.FullName -Raw -Encoding utf8
  foreach($key in $names.Keys){$txt=$txt.Replace($key,$names[$key])}
  [IO.File]::WriteAllText($_.FullName,$txt,[Text.UTF8Encoding]::new($_.Extension -eq '.ps1'))
 }
 & powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $trabajo 'Inicializar.ps1') *> (Join-Path $Destino 'inicializacion.log')
 if($LASTEXITCODE -ne 0){throw 'Inicializacion aislada fallida'}
 Cargar '01_alta_snapshot' '01_nuevo_2026_UTF8.csv';Registrar 'snapshot_5' 5 (Total) 'Una fila sintetica de cinco atenciones.'
 Cargar '02_correccion' '02_correccion_2026_UTF8.csv';Registrar 'reemplazo_9' 9 (Total) 'El mismo mes se reemplaza; no se suma 5+9.'
 Cargar '03_idempotencia' '02_correccion_2026_UTF8.csv';Registrar 'repeticion_9' 9 (Total) 'Repetir el snapshot no duplica atenciones.'
 Cargar '04_aportes' '07_dos_aportes_iguales.csv';Registrar 'aportes_19' 19 (Total) 'Dos aportes legitimos de 5 se agregan a 10, ademas de enero 9.'
 foreach($par in @(@('05_nulo','05_nulo_RECHAZADO.csv'),@('06_anio','06_anio_no_autorizado_RECHAZADO.csv'),@('07_largo','08_truncamiento_RECHAZADO.csv'),@('08_encoding','09_texto_danado_RECHAZADO.csv'))){Cargar $par[0] $par[1] -Fallo;Registrar ($par[0]+'_sin_publicacion') 19 (Total) 'El dato invalido no altera el Data Mart.'}
 Cargar '09_rollback' '01_nuevo_2026_UTF8.csv' -Rollback -Fallo;Registrar 'rollback_conserva_19' 19 (Total) 'El fallo simulado revierte la correccion de enero.'
 Cambio 1 'U' 13;Cargar '10_incremental_alta' '' -SQL;Registrar 'incremental_32' 32 (Total) 'Registro recibido mediante raw.InsertarRegistroOrigen.'
 Cambio 2 'U' 17;Cargar '11_incremental_cambio' '' -SQL;Registrar 'incremental_36' 36 (Total) 'La version 2 sustituye 13 por 17.'
 $rechazado=$false;try{Cambio 2 'U' 17}catch{$rechazado=$true};Registrar 'version_repetida_rechazada' $true $rechazado 'La ruta directa exige version estrictamente mayor.'
 Cambio 3 'D' 0;Cargar '12_incremental_baja' '' -SQL;Registrar 'baja_19' 19 (Total) 'La baja retira el aporte SQL y conserva los snapshots.'
 Cambio 4 'U' 7 $true;Cargar '13_cola_eventos' '' -SQL;Registrar 'cola_26' 26 (Total) 'La ruta raw.RecibirCambio tambien se publica.'
 Cargar '14_sin_pendientes' '' -SQL;Registrar 'sin_pendientes_26' 26 (Total) 'Una segunda publicacion no altera el total.'
 Registrar 'conciliacion_final' 26 ([long](Scalar ("SELECT COALESCE(SUM(cantidad_atenciones),0) FROM ["+$names['SIS_NORMALIZADA']+"].oltp.Registro_Atencion"))) 'Normalizada y dimensional concilian.'
}finally{
 $salida=[ordered]@{inicio_utc=$inicio.ToString('o');fin_utc=[DateTime]::UtcNow.ToString('o');entorno='SQL Server y DTExec locales, bases aisladas con datos sinteticos';bases=@($names.Values);aserciones=@($resultados);completado=(@($resultados|Where-Object caso -eq 'conciliacion_final').Count -eq 1 -and @($resultados|Where-Object cumple -eq $false).Count -eq 0)}
 $salida|ConvertTo-Json -Depth 8|Set-Content (Join-Path $Destino 'resultado_pruebas.json') -Encoding utf8
 $cn.ChangeDatabase('master')
 if(-not $ConservarBases){foreach($db in $names.Values){if($db -match '^SIS_QA_[a-f0-9]{8}_(RAW|NORMALIZADA|DIMENSIONAL)$'){Exec "IF DB_ID(N'$db') IS NOT NULL BEGIN ALTER DATABASE [$db] SET SINGLE_USER WITH ROLLBACK IMMEDIATE; DROP DATABASE [$db]; END"}}}
 $cn.Dispose()
}

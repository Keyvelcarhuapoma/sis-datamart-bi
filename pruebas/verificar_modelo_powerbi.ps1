param([string]$Destino=(Join-Path $PSScriptRoot '../evidencias/20261201/powerbi_dax.json'))
# Requiere Power BI Desktop abierto con el PBIP de esta entrega y SQL disponible.
# Solo lee el motor local de Analysis Services. No publica ni cambia el modelo.
$ErrorActionPreference='Stop'
Add-Type -Path 'C:\Program Files\Microsoft Power BI Desktop\bin\Microsoft.PowerBI.AdomdClient.dll'
$workspace=Join-Path $env:LOCALAPPDATA 'Microsoft\Power BI Desktop\AnalysisServicesWorkspaces'
$found=$null
foreach($file in (Get-ChildItem $workspace -Filter 'msmdsrv.port.txt' -Recurse | Sort-Object LastWriteTime -Descending)){
 $port=([IO.File]::ReadAllText($file.FullName,[Text.Encoding]::Unicode)).Trim()
 if($port -notmatch '^\d+$'){continue}
 $c=[Microsoft.AnalysisServices.AdomdClient.AdomdConnection]::new("Data Source=localhost:$port;Timeout=5")
 try{
  $c.Open();$cmd=$c.CreateCommand();$cmd.CommandTimeout=60
  $cmd.CommandText='EVALUATE ROW("julio", CALCULATE([Jul], Dim_Tiempo[anio]=2025))'
  $r=$cmd.ExecuteReader();$ok=$r.Read();$r.Close()
  if($ok){$found=$c;break}
 }catch{$c.Dispose()}
}
if(-not $found){throw 'No se encontro abierto el modelo final con las medidas mensuales. Abra el PBIP actualizado.'}
try{
 $cmd=$found.CreateCommand();$cmd.CommandTimeout=120
 $cmd.CommandText=@'
EVALUATE
SUMMARIZECOLUMNS(Dim_Tiempo[anio],
 "atenciones",[Total Atenciones],
 "primer_nivel",[% Atenciones Primer Nivel],
 "gratuito",[% Cobertura SIS Gratuito],
 "fuera_lima",[% Atenciones en Regiones],
 "ipress",[IPRESS con actividad],
 "meses",[Meses con datos],
 "nivel_no_informado",[% Nivel no informado],
 "ubigeo_incompleto",[% Ubigeo no valido],
 "referencia_retirada",[Meta Primer Nivel])
ORDER BY Dim_Tiempo[anio]
'@
 $rd=$cmd.ExecuteReader();$data=[Collections.Generic.List[object]]::new()
 try{while($rd.Read()){$row=[ordered]@{};for($i=0;$i -lt $rd.FieldCount;$i++){$row[$rd.GetName($i)]=if($rd.IsDBNull($i)){$null}else{$rd.GetValue($i)}};$data.Add($row)}}finally{$rd.Close()}
 $extra=$found.CreateCommand();$extra.CommandTimeout=60;$extra.CommandText=@'
EVALUATE ROW("sin_datos",CALCULATE([% Atenciones Primer Nivel],Dim_Tiempo[anio]=1990),
 "categoria_I1",CALCULATE([% Atenciones Primer Nivel],Dim_Tiempo[anio]=2026,Dim_IPRESS[nivel_eess]="I-1"),
 "H2_sin_base",[Variacion H2 porcentual])
'@
 $rd=$extra.ExecuteReader();$limites=[ordered]@{}
 try{
  if($rd.Read()){
   for($i=0;$i -lt $rd.FieldCount;$i++){
    $limites[$rd.GetName($i)]=if($rd.IsDBNull($i)){$null}else{$rd.GetValue($i)}
   }
  }
 }finally{$rd.Close()}
 $sqlPath=Join-Path $PSScriptRoot '../evidencias/20261201/consulta_sql.json'
 $sql=Get-Content -LiteralPath $sqlPath -Raw -Encoding utf8|ConvertFrom-Json
 $checks=[Collections.Generic.List[object]]::new()
 foreach($r in $data){
  $anio=[int]$r['Dim_Tiempo[anio]'];$base=@($sql.anual|Where-Object anio -eq $anio)
  if($base.Count -ne 1){throw "No hay base SQL unica para $anio"}
  $b=$base[0]
  $expected=[ordered]@{atenciones=$b.atenciones;primer_nivel=([double]$b.primer_nivel/$b.atenciones);gratuito=([double]$b.gratuito/$b.atenciones);fuera_lima=([double]$b.fuera_lima/$b.atenciones);ipress=$b.ipress;meses=$b.meses;nivel_no_informado=([double]$b.nivel_no_informado/$b.atenciones);ubigeo_incompleto=([double]$b.ubigeo_no_valido/$b.atenciones)}
  foreach($k in $expected.Keys){$value=$r['['+$k+']'];$pass=($null -ne $value -and [math]::Abs([double]$value-[double]$expected[$k]) -lt 0.000000001);$checks.Add(@{caso="$anio/$k";esperado=$expected[$k];obtenido=$value;cumple=$pass})}
  $checks.Add(@{caso="$anio/meta_retirada";esperado=$null;obtenido=$r['[referencia_retirada]'];cumple=($null -eq $r['[referencia_retirada]'])})
 }
 $checks.Add(@{caso='sin_datos_vacio';cumple=($null -eq $limites['[sin_datos]'])})
 $checks.Add(@{caso='subcategoria_I1_incluida';cumple=($limites['[categoria_I1]'] -eq 1)})
 $checks.Add(@{caso='H2_sin_base_vacio';cumple=($null -eq $limites['[H2_sin_base]'])})
 $pass=(@($checks|Where-Object cumple -eq $false).Count -eq 0 -and $data.Count -eq $sql.anual.Count)
 $res=[ordered]@{capturado_utc=[DateTime]::UtcNow.ToString('o');metodo='Consulta DAX ejecutada contra el motor real de Power BI Desktop';base_sql=$sql.capturado_utc;anual=@($data);limites=$limites;comprobaciones=@($checks);completado=$pass}
 $res|ConvertTo-Json -Depth 8|Set-Content -LiteralPath $Destino -Encoding utf8
 $data|ConvertTo-Json -Depth 5
 $limites|ConvertTo-Json
 if(-not $pass){throw 'DAX y el corte SQL no coinciden. Revise el modelo abierto y si cambiaron los datos desde la consulta SQL.'}
 Write-Output ('Comprobaciones DAX/SQL aprobadas: '+$checks.Count)
}finally{$found.Dispose()}

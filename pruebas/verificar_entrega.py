from pathlib import Path
import ast,csv,json,sys,xml.etree.ElementTree as ET,zipfile
r=Path(__file__).resolve().parents[1]
required=['README.md','Inicializar.ps1','Configurar_Proyecto.ps1','INICIAR.cmd','Iniciar.ps1','requirements.txt','motor/SIS_ELT_3BD.dtsx','motor/fuentes/entrada.csv','PowerBI/SIS_Final_3BD.pbip','entrega_final/Informe_Final_DataMart_SIS.docx','entrega_final/Informe_Final_DataMart_SIS.pdf','entrega_final/Presentacion_Final_DataMart_SIS.pdf','documentacion/FUENTES_RUBRICA.md','documentacion/MATRIZ_CUMPLIMIENTO_RUBRICA.md','documentacion/MANUAL_USUARIO.md','documentacion/GUION_SUSTENTACION.md']
for name in required:
    if not (r/name).is_file():raise AssertionError('Falta '+name)
for p in r.rglob('*.py'):
    if '.venv' not in p.parts:ast.parse(p.read_text(encoding='utf-8-sig'),filename=str(p))
for p in (r/'PowerBI').rglob('*.json'):json.loads(p.read_text(encoding='utf-8-sig'))
pbip=json.loads((r/'PowerBI/SIS_Final_3BD.pbip').read_text(encoding='utf-8-sig'))
for artifact in pbip['artifacts']:
    if not (r/'PowerBI'/artifact['report']['path']).is_dir():raise AssertionError('Reporte PBIP ausente')
ET.parse(r/'motor/SIS_ELT_3BD.dtsx')
books=[p for p in (r/'excel').glob('*.xlsx') if not p.name.startswith('~$')]
ns={'s':'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
def coordinates(ref):
    col=''.join(c for c in ref if c.isalpha())
    row=int(''.join(c for c in ref if c.isdigit()))
    n=0
    for c in col:n=n*26+ord(c.upper())-64
    return row,n
for p in books:
    with zipfile.ZipFile(p) as z:
        if z.testzip() is not None:raise AssertionError('Excel dañado '+p.name)
        for sheet in z.namelist():
            if not (sheet.startswith('xl/worksheets/sheet') and sheet.endswith('.xml')):continue
            root=ET.fromstring(z.read(sheet));ranges=[]
            for m in root.findall('.//s:mergeCell',ns):
                ends=m.attrib['ref'].split(':');a,b=coordinates(ends[0]),coordinates(ends[-1])
                for x,y,ref in ranges:
                    if a[0]<=y[0] and x[0]<=b[0] and a[1]<=y[1] and x[1]<=b[1]:
                        raise AssertionError(f'Combinaciones superpuestas: {p.name} {sheet}: {ref} y {m.attrib["ref"]}')
                ranges.append((a,b,m.attrib['ref']))
            if root.find('.//s:pane',ns) is not None:raise AssertionError('Panel inmovilizado en '+p.name)
if len(books)!=3:raise AssertionError('Se requieren tres Excel')
with zipfile.ZipFile(r/'entrega_final/Informe_Final_DataMart_SIS.docx') as z:
    for name in z.namelist():
        if name.endswith('.xml'):ET.fromstring(z.read(name))
    n={'w':'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
    document=ET.fromstring(z.read('word/document.xml'))
    notes=ET.fromstring(z.read('word/footnotes.xml'))
    ids={a.attrib['{'+n['w']+'}id'] for a in notes.findall('w:footnote',n)}
    for a in document.findall('.//w:footnoteReference',n):
        if a.attrib['{'+n['w']+'}id'] not in ids:raise AssertionError('Nota sin referencia')
for filename,field in [('elt/resultado_pruebas.json','aserciones'),('powerbi_dax.json','comprobaciones')]:
    evidence=json.loads((r/'evidencias/20261201'/filename).read_text(encoding='utf-8-sig'))
    if not evidence['completado'] or not evidence[field] or not all(x['cumple'] for x in evidence[field]):raise AssertionError('Ensayo incompleto '+filename)
for p in (r/'ejemplos').glob('*.csv'):
    raw=p.read_bytes()
    encoding='utf-16' if raw[:2] in (b'\xff\xfe',b'\xfe\xff') else 'cp1252' if 'windows1252' in p.name else 'utf-8-sig'
    with p.open(encoding=encoding,newline='') as f:
        if len(next(csv.reader(f)))!=17:raise AssertionError('Cabecera de ejemplo incorrecta '+p.name)
print('Entrega válida: Python/XML/JSON, PBIP, 3 Excel sin combinaciones superpuestas, informe con notas, PDFs, evidencias de pruebas y cabeceras. Verificación de archivos sin conexión a SQL.')

# Archivado y compresión

Desde el directorio que contiene fichero.log, con permisos adecuados:

```bash
touch yourfile.txt
tar cvfj ficheros.tar.bz2 fichero.log yourfile.txt
tar tvfj ficheros.tar.bz2
```

c: crear; v: salida detallada; f: nombre del archivo; j: bzip2; t: listar sin extraer. Se eligió bzip2 siguiendo los métodos estudiados en clase.

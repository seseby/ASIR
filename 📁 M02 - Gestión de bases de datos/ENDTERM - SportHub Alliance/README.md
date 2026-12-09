# 🏟️ SportHub Alliance — Pipeline ETL automatizado

Proyecto Endterm del módulo M02 — Gestión de bases de datos (ASIR, curso 2026-2027).

## 🎯 Objetivo

Automatizar el traslado de datos de una base de datos relacional MariaDB a PostgreSQL mediante procedimientos almacenados, ficheros CSV y tareas programadas, manteniendo la integridad referencial y comprobando la coherencia de los datos.

## 🛠️ Tecnologías

- MariaDB 10.4, HeidiSQL y XAMPP.
- PostgreSQL 18, pgAdmin 4 y psql.
- SQL dinámico, PL/pgSQL, CSV UTF-8 y Programador de tareas de Windows.

## 🏗️ Arquitectura

```mermaid
flowchart TD
    A["MariaDB: midterm"] --> B["Event Scheduler: cada minuto"]
    B --> C["exportar_todo / exportar_tabla"]
    C --> D["19 CSV"]
    D --> E["TXT de confirmación"]
    F["Programador de tareas: cada 5 minutos"] --> G["importacion_automatica"]
    E --> G
    G --> H["importar_todo / importar_tabla"]
    H --> I["PostgreSQL: sporthub_bi"]
    A --> J["Validación SQL"]
    I --> J
```

La extracción genera un identificador temporal común para los 19 CSV. Solo al finalizar correctamente se crea el fichero testigo `completo_FECHA.txt`. La carga selecciona el lote completo más reciente, vacía las tablas de destino e importa los registros respetando sus dependencias.

## ⚙️ Implementación

| Script | Función |
| --- | --- |
| [Exportar_tabla.sql](Codigo_ETL/Exportar_tabla.sql) | Exportación individual con SQL dinámico |
| [Exportar_todo.sql](Codigo_ETL/Exportar_todo.sql) | Exportación de 19 tablas y fichero testigo |
| [Evento_exportacion.sql](Codigo_ETL/Evento_exportacion.sql) | Programación de la extracción |
| [Creacion_BD_Postgre.sql](Codigo_ETL/Creacion_BD_Postgre.sql) | Esquema relacional e índices |
| [Importar_tabla.sql](Codigo_ETL/Importar_tabla.sql) | Carga individual con COPY |
| [Importar_todo.sql](Codigo_ETL/Importar_todo.sql) | Carga completa transaccional |
| [Importacion_automatica.sql](Codigo_ETL/Importacion_automatica.sql) | Detección del último lote completo |
| [Validacion_datos.sql](Codigo_ETL/Validacion_datos.sql) | Consultas comparativas |

## 🚀 Puesta en marcha

1. Disponer de la base MariaDB de origen `midterm`, con las 19 tablas compatibles y datos de prueba.
2. Crear el directorio `C:/SportHub_Alliance/ETL/Ficheros_CSV` o adaptar las rutas en los cuatro procedimientos que lo utilizan. Los servicios de ambos motores necesitan los permisos de fichero correspondientes; comprobar también `secure_file_priv` y los permisos SQL.
3. Ejecutar en MariaDB los scripts Exportar_tabla, Exportar_todo y Evento_exportacion, por ese orden.
4. Crear una base vacía llamada `sporthub_bi` y conectarse a ella. Ejecutar Creacion_BD_Postgre, Importar_tabla, Importar_todo e Importacion_automatica.
5. Probar manualmente `CALL exportar_todo();` en MariaDB y `CALL importacion_automatica();` en PostgreSQL.
6. Activar el scheduler y el evento en MariaDB:

```sql
SET GLOBAL event_scheduler = ON;
ALTER EVENT evento_exportacion ENABLE;
```

7. Configurar una tarea de Windows cada cinco minutos, sin instancias simultáneas. En el laboratorio se ejecuta con la sesión iniciada. Programa: `C:\Program Files\PostgreSQL\18\bin\psql.exe`. Argumentos:

```text
-h localhost -p 5432 -U postgres -d sporthub_bi -w -v ON_ERROR_STOP=1 -c "CALL importacion_automatica();"
```

Configurar la autenticación local con `pgpass.conf` sin publicar credenciales. Para detener las pruebas, desactivar la tarea y ejecutar `ALTER EVENT evento_exportacion DISABLE;`.

**Aviso:** la carga reemplaza todos los registros de destino mediante TRUNCATE. Utilizar una base de laboratorio dedicada, nunca una base de producción.

## 📄 Formato de intercambio

CSV sin cabecera, delimitador punto y coma, comillas dobles, UTF-8, valores NULL sin comillas, fechas ISO y nombres con formato YYYYMMDD_HHMMSS.

## 📊 Resultados del laboratorio

| Indicador | Resultado |
| --- | ---: |
| Tablas migradas | 19 |
| Registros en origen y destino | 240 en cada uno |
| Tablas con recuentos coincidentes | 19/19 |
| Valores NULL en socio_club.fecha_baja | 12 en cada motor |
| Índices adicionales | 10 |
| Índices finales | 35 |

También se comprobó la sincronización automática de la inserción y eliminación de un país, las relaciones entre países y ciudades y la conservación de caracteres especiales. No se realizó una comparación exhaustiva de todos los campos ni un benchmark de rendimiento.

## 🛡️ Tratamiento de errores

- Fichero testigo para no seleccionar exportaciones incompletas.
- Orden de carga basado en claves foráneas.
- Rollback de TRUNCATE y COPY ante un fallo durante la llamada al procedimiento.
- Prueba controlada con un lote inexistente: `CALL importar_todo('00000000_000000');`.

## 🧠 Mejoras futuras

Cargas incrementales, logs persistentes, mínimo privilegio, escape de comillas interiores, control de lotes ya importados, limpieza de CSV, snapshots coherentes y copias de seguridad.

## 🔒 Publicación

Versión pública del código académico, con rutas genéricas y sin credenciales. Los CSV originales, las capturas, el vídeo y la memoria académica no se incluyen en esta versión para evitar divulgar información no revisada. Para reproducir la extracción se requiere el esquema y los datos de origen del Midterm. La adaptación de rutas de esta copia no se ha vuelto a ejecutar contra los motores.

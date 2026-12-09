# 🏨 Análisis de reservas hoteleras — XML, XSD, XPath, XSLT y Tableau

Proyecto Midterm del módulo **M04 — Lenguajes de marcas y sistemas de gestión de información**, desarrollado durante el ciclo ASIR (2026-2027).

## 🎯 Objetivo

Auditar un catálogo de reservas hoteleras, validar su estructura y restricciones, extraer indicadores mediante consultas XPath, transformar el modelo jerárquico XML en un formato tabular CSV y construir un cuadro de mando interactivo para analizar ingresos estimados y demanda hotelera.

## 🛠️ Tecnologías utilizadas

| Tecnología | Función |
| --- | --- |
| XML | Representación jerárquica de las reservas |
| XSD | Validación de estructura, tipos, cardinalidades y restricciones |
| XPath | Extracción de indicadores mediante consultas |
| XSLT 1.0 | Transformación del XML a CSV |
| CSV UTF-8 | Intercambio de datos con la herramienta BI |
| Tableau Public | Visualización y análisis de datos |

## 🏗️ Arquitectura del proyecto

```mermaid
flowchart TD
    A["XML de reservas: 350"] --> B["Auditoría y validación XSD"]
    B --> C["XML validado"]
    C --> D["Consultas XPath"]
    C --> E["Transformación XSLT 1.0"]
    E --> F["CSV: 316 reservas no canceladas"]
    F --> G["Tableau Public"]
    G --> H["Dashboard de ingresos y demanda"]
```

## 1. Auditoría y validación XML

El esquema comprueba la estructura del catálogo, el formato de los identificadores, los estados de reserva, las categorías hoteleras de 1 a 5 estrellas, las fechas, el número de noches, los datos de ocupación, los precios positivos, los códigos de régimen, los servicios adicionales y las puntuaciones de clientes.

- [Esquema XSD](esquema.xsd)
- [XML validado de reservas](datos_reservas.xml)

## 2. Consultas XPath

Se utilizan expresiones de selección, filtros, operadores lógicos y funciones de agregación para extraer información del catálogo.

[Consultar las cinco expresiones XPath y sus resultados](consultas_xpath.md).

## 3. Transformación XML → CSV

La hoja XSLT ordena las reservas por fecha de check-in, excluye las canceladas, traduce los códigos de régimen (SA, AD, MP, PC y TI) a sus nombres descriptivos y genera una tabla de 12 columnas en UTF-8.

- [Transformación XSLT](transformacion.xslt)
- [CSV procesado](reservas_procesadas.csv)

## 4. Business Intelligence con Tableau

El cuadro de mando estudia los ingresos estimados por régimen y categoría hotelera, el número de reservas por país, la evolución temporal de la demanda, el perfil nacional o internacional y el segmento de familias con niños.

Campo calculado utilizado:

```text
Ingreso Alojamiento Estimado = Noches × Precio_Noche
```

🔗 **[Ver el dashboard en Tableau Public](https://public.tableau.com/app/profile/ionut.cristea3511/viz/Analisis_Ingresos_Demanda_Hotelera/Dashboard1)**

## 📊 Resultados y validación

| Indicador | Resultado |
| --- | ---: |
| Reservas de origen | 350 |
| Confirmadas | 168 |
| Completadas | 148 |
| Canceladas excluidas del CSV | 34 |
| Reservas procesadas | 316 |
| Columnas del CSV | 12 |
| Validación XML contra XSD | Correcta |
| España: reservas no canceladas | 84 |
| Francia: reservas no canceladas | 67 |
| Mes con más reservas no canceladas | Marzo (40) |

Se ha verificado que el XML original cumple su esquema XSD y que la transformación reproduce los registros del CSV de entrega. La seudonimización de los datos de cliente no altera los campos exportados al CSV. Las cifras se refieren exclusivamente al conjunto de datos académico, no a estadísticas hoteleras reales.

## ▶️ Reproducción del flujo

Con herramientas compatibles con XSD 1.0, XPath y XSLT 1.0, por ejemplo libxml2 y libxslt, es posible validar y transformar los archivos localmente:

```bash
xmllint --noout --schema esquema.xsd datos_reservas.xml
xsltproc -o reservas_procesadas.csv transformacion.xslt datos_reservas.xml
```

Después se puede importar el CSV generado en Tableau, comprobar los tipos de datos y aplicar el campo calculado para construir las visualizaciones.

## 🧠 Competencias desarrolladas

- Modelado de datos jerárquicos y definición de restricciones.
- Auditoría y validación de datos estructurados.
- Consultas declarativas XPath.
- Transformación entre formatos mediante XSLT.
- Preparación de datos para Business Intelligence.
- Creación de visualizaciones y cuadros de mando interactivos.

## 🔒 Versión pública

Se conservan las 350 reservas del proyecto con nombres, correos e identificadores de cliente sustituidos por valores de prueba. El XSD y la lógica XSLT son los de la entrega académica. Los datos del CSV mantienen las mismas filas y valores. No se publica el documento de enunciado y entrega de La Salle. El dashboard se referencia mediante su URL de Tableau Public; el archivo binario TWBX original no se incluye en el repositorio en esta versión.

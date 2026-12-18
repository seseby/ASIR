# 🛡️ Vulnera — Buscador de vulnerabilidades con HTML, CSS y JavaScript

Proyecto Endterm del módulo **M04 — Lenguajes de marcas y sistemas de gestión de información**, desarrollado durante el ciclo ASIR (2026-2027).

## 🎯 Objetivo

Facilitar la consulta de vulnerabilidades publicadas en la European Union Vulnerability Database (EUVD), gestionada por ENISA. Vulnera permite localizar una vulnerabilidad por su identificador CVE o buscar un producto, filtrar los resultados por severidad y consultar la ficha oficial de cada registro.

🔗 **[Abrir Vulnera](https://vulnera-ble.vercel.app/)** · **[Consultar el código fuente y la documentación](https://github.com/seseby/Vulnera)**

## 🛠️ Tecnologías utilizadas

| Tecnología | Función |
| --- | --- |
| HTML5 | Estructura semántica y validación del formulario |
| CSS3 | Diseño adaptable con Grid, Flexbox y media queries |
| JavaScript | Consultas asíncronas, filtros y actualización del DOM |
| API de EUVD y JSON | Consulta e intercambio de datos sobre vulnerabilidades |
| Git y GitHub | Control de versiones y alojamiento del código fuente |
| Vercel | Despliegue automático y redirección de peticiones a EUVD |

## 🏗️ Arquitectura del proyecto

```mermaid
flowchart TD
    A["Formulario de búsqueda"] --> B["JavaScript · Fetch API"]
    B --> C["Vercel · /api/search"]
    C --> D["API de EUVD"]
    D --> E["Respuesta JSON"]
    E --> F["Tabla de resultados y paginación"]
    E --> G["Contadores globales por severidad"]
    F --> H["Ficha oficial de EUVD"]
```

## 1. Diseño de la interfaz

La interfaz se adapta a móviles y ordenadores. Permite alternar entre el tema claro y el oscuro, plegar los filtros y navegar entre las secciones de la página.

![Buscador de Vulnera con filtros y contadores por severidad](https://raw.githubusercontent.com/seseby/Vulnera/main/img/screenshots/buscador.png)

## 2. Búsqueda e integración con EUVD

El formulario valida el formato del identificador CVE y permite combinar la búsqueda por CVE o palabra clave con un filtro de severidad. JavaScript envía las consultas a través de Vercel y muestra mensajes durante la carga, cuando la búsqueda no devuelve resultados o si falla la conexión.

- [Lógica del buscador](https://github.com/seseby/Vulnera/blob/main/js/main.js)
- [Configuración de Vercel](https://github.com/seseby/Vulnera/blob/main/vercel.json)

## 3. Clasificación y paginación

La tabla muestra 20 resultados por página y conserva los filtros al avanzar o retroceder. Cada fila incluye el identificador EUVD, los CVE disponibles, la puntuación CVSS, la severidad y un enlace a la ficha oficial.

Los contadores resumen la búsqueda completa. Al consultar la segunda página, por ejemplo, se mantienen los totales de todas las coincidencias por severidad.

## 📊 Resultados y clasificación CVSS

| Severidad | Puntuación CVSS |
| --- | ---: |
| Crítica | 9,0 – 10,0 |
| Alta | 7,0 – 8,9 |
| Media | 4,0 – 6,9 |
| Baja | 0,1 – 3,9 |

Los registros sin puntuación o con una puntuación de cero quedan fuera de los cuatro contadores. Por eso su suma puede ser inferior al total de resultados.

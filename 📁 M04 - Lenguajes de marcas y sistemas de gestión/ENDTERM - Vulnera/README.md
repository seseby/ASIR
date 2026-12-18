# Vulnera — Buscador de vulnerabilidades

Vulnera permite consultar la European Union Vulnerability Database (EUVD), gestionada por ENISA. Su objetivo es facilitar la consulta de las vulnerabilidades que afectan a un producto y ayudar a identificar las más graves según su puntuación CVSS.

**[Abrir la aplicación](https://vulnera-ble.vercel.app/)** · **[Ver código y documentación en GitHub](https://github.com/seseby/Vulnera)**

![Buscador de Vulnera con filtros y contadores por severidad](https://raw.githubusercontent.com/seseby/Vulnera/main/img/screenshots/buscador.png)

## Funcionalidades principales

- Búsqueda por identificador CVE o palabra clave y filtrado por severidad.
- Contadores por severidad que abarcan todos los resultados de la búsqueda.
- Tabla paginada que conserva los filtros y enlaza cada registro con su ficha oficial en EUVD.
- Interfaz adaptable a móviles y escritorio con tema claro y oscuro.

## Tecnologías

| Tecnología | Uso en Vulnera |
| --- | --- |
| HTML5 y CSS3 | Formulario, validación y diseño adaptable |
| JavaScript sin frameworks | Consultas asíncronas y actualización de la interfaz |
| API de EUVD y JSON | Obtención de datos sobre vulnerabilidades |
| Git, GitHub y Vercel | Control de versiones, despliegue automático y redirección de consultas |

## Arquitectura

```mermaid
flowchart LR
    A["Buscador"] -->|Consulta| B["Vercel"]
    B -->|/api/search| C["API de EUVD"]
    C -->|JSON| B
    B -->|Resultados| D["Tabla y contadores"]
```

---

**ASIR · La Salle FP Online · 2026-2027**  
Proyecto Endterm de M04 — Lenguajes de marcas y sistemas de gestión de información.

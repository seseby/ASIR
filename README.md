<h1 align="center">ASIR · Portfolio técnico</h1>

<p align="center">Administración de Sistemas Informáticos en Red · La Salle FP Online</p>

<p align="center">
  <img src="https://img.shields.io/badge/Linux-20232A?style=flat-square&logo=linux&logoColor=FCC624" alt="Linux">
  <img src="https://img.shields.io/badge/Bash-293137?style=flat-square&logo=gnubash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL">
  <img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black" alt="JavaScript">
</p>

<p align="center">
  <a href="#proyectos-destacados">Proyectos</a> ·
  <a href="#contenido-por-módulo">Módulos</a> ·
  <a href="https://github.com/seseby/homelab-cybersecurity-portafolio">Homelab de ciberseguridad</a>
</p>

Soy [Ionut Sebastian Cristea](https://github.com/seseby), estudiante de ASIR con interés en la administración de sistemas y la ciberseguridad. Aquí documento los proyectos que desarrollo durante el ciclo, las decisiones técnicas que tomo y las pruebas que utilizo para comprobar los resultados.

## Proyectos destacados

### Vulnera · Buscador de vulnerabilidades

Desarrollé una aplicación web para consultar la base europea de vulnerabilidades de ENISA. Permite buscar por CVE o palabra clave, filtrar por severidad y abrir la ficha oficial de cada registro. Los contadores resumen toda la búsqueda, incluso cuando los resultados ocupan varias páginas.

**[Abrir Vulnera](https://vulnera-ble.vercel.app/)** · [Código fuente](https://github.com/seseby/Vulnera) · [Proyecto de M04](./%F0%9F%93%81%20M04%20-%20Lenguajes%20de%20marcas%20y%20sistemas%20de%20gesti%C3%B3n/ENDTERM%20-%20Vulnera)

### Administración de sistemas Linux

Configuré un cliente y un servidor Ubuntu en VMware. Automaticé el análisis de registros con Bash y cron, configuré el acceso SSH con claves y gestioné el almacenamiento con cuotas de usuario y un RAID 1.

**[Ver el laboratorio de M01](./%F0%9F%93%81%20M01%20-%20Implantaci%C3%B3n%20de%20sistemas%20operativos/ENDTERM%20-%20Administraci%C3%B3n%20Linux)** · [Consultar la automatización de registros](./%F0%9F%93%81%20M01%20-%20Implantaci%C3%B3n%20de%20sistemas%20operativos/ENDTERM%20-%20Administraci%C3%B3n%20Linux/01-Logs)

### SportHub Alliance · Automatización ETL

Automaticé la transferencia de datos de MariaDB a PostgreSQL mediante procedimientos almacenados, archivos CSV y tareas programadas. En el laboratorio comprobé que los recuentos coincidían en las **19 tablas**, con **240 registros** en cada motor.

**[Ver el proyecto de M02](./%F0%9F%93%81%20M02%20-%20Gesti%C3%B3n%20de%20bases%20de%20datos/ENDTERM%20-%20SportHub%20Alliance)** · [Consultar las pruebas de validación](./%F0%9F%93%81%20M02%20-%20Gesti%C3%B3n%20de%20bases%20de%20datos/ENDTERM%20-%20SportHub%20Alliance/Codigo_ETL/Validacion_datos.sql)

### Análisis de reservas hoteleras

Validé un catálogo de 350 reservas con XSD y utilicé XPath para extraer indicadores. Con XSLT transformé las 316 reservas no canceladas en un CSV para analizar la demanda y los ingresos estimados en Tableau.

**[Explorar el panel interactivo](https://public.tableau.com/app/profile/ionut.cristea3511/viz/Analisis_Ingresos_Demanda_Hotelera/Dashboard1)** · [Ver el proyecto de M04](./%F0%9F%93%81%20M04%20-%20Lenguajes%20de%20marcas%20y%20sistemas%20de%20gesti%C3%B3n/MIDTERM%20-%20An%C3%A1lisis%20de%20reservas%20hoteleras)

## Contenido por módulo

| Módulo | Proyectos y apuntes |
| --- | --- |
| [M01 · Implantación de sistemas operativos](./%F0%9F%93%81%20M01%20-%20Implantaci%C3%B3n%20de%20sistemas%20operativos) | [Linux y redes](./%F0%9F%93%81%20M01%20-%20Implantaci%C3%B3n%20de%20sistemas%20operativos/MIDLAB) · [Administración de sistemas Linux](./%F0%9F%93%81%20M01%20-%20Implantaci%C3%B3n%20de%20sistemas%20operativos/ENDTERM%20-%20Administraci%C3%B3n%20Linux) |
| [M02 · Gestión de bases de datos](./%F0%9F%93%81%20M02%20-%20Gesti%C3%B3n%20de%20bases%20de%20datos) | [SportHub Alliance](./%F0%9F%93%81%20M02%20-%20Gesti%C3%B3n%20de%20bases%20de%20datos/ENDTERM%20-%20SportHub%20Alliance) |
| [M04 · Lenguajes de marcas y sistemas de gestión](./%F0%9F%93%81%20M04%20-%20Lenguajes%20de%20marcas%20y%20sistemas%20de%20gesti%C3%B3n) | [Reservas hoteleras](./%F0%9F%93%81%20M04%20-%20Lenguajes%20de%20marcas%20y%20sistemas%20de%20gesti%C3%B3n/MIDTERM%20-%20An%C3%A1lisis%20de%20reservas%20hoteleras) · [Vulnera](./%F0%9F%93%81%20M04%20-%20Lenguajes%20de%20marcas%20y%20sistemas%20de%20gesti%C3%B3n/ENDTERM%20-%20Vulnera) |
| [Inteligencia artificial](./%F0%9F%93%81%20Inteligencia%20Artificial) | [Sesiones y metodología de aprendizaje](./%F0%9F%93%81%20Inteligencia%20Artificial/%F0%9F%93%81%2001%20-%20Sesiones) |

## Herramientas y metodología

<details>
<summary><strong>Tecnologías por área</strong></summary>

| Área | Tecnologías |
| --- | --- |
| Sistemas y redes | Ubuntu, Windows, VMware, TCP/IP, SSH, UFW |
| Automatización | Bash, cron, MariaDB Event Scheduler, Programador de tareas de Windows |
| Bases de datos | MariaDB, PostgreSQL, SQL, PL/pgSQL |
| Desarrollo web | HTML5, CSS3, JavaScript, JSON, Vercel |
| Transformación y análisis de datos | XML, XSD, XPath, XSLT, CSV, Tableau Public |
| Documentación y control de versiones | Git, GitHub, Markdown, Obsidian, Visual Studio Code |

</details>

<details>
<summary><strong>Cómo documento los laboratorios</strong></summary>

Utilizo este repositorio como bóveda de Obsidian. En los apuntes de cada práctica registro el procedimiento, las incidencias y las comprobaciones realizadas. Con Git puedo seguir la evolución de cada solución.

También utilizo la inteligencia artificial como apoyo para estudiar. Le pido que me plantee preguntas sobre las decisiones que tomo y contrasto las respuestas con las pruebas del laboratorio.

</details>

## Fuera del ciclo

En mi **[homelab de ciberseguridad](https://github.com/seseby/homelab-cybersecurity-portafolio)** profundizo en la protección de servidores Linux, la monitorización de eventos y la detección de amenazas.

---

> «Cuando las respuestas se vuelven baratas, el juicio se vuelve valioso».

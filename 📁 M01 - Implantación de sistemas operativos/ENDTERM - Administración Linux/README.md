# 🐧 Administración de sistemas Linux — Endterm M01

Proyecto práctico del módulo M01 — Implantación de sistemas operativos (ASIR, curso 2026-2027).

## 🎯 Objetivo

Automatizar el análisis de registros y administrar un entorno Linux de laboratorio, aplicando controles de acceso, gestión de almacenamiento, autenticación segura y gestión de procesos.

## 🛠️ Tecnologías

- Ubuntu Desktop y Ubuntu Server sobre VMware Workstation.
- Bash, grep, awk, cut, sort, uniq y wc.
- Cron, rsyslog, sudo y gestión de usuarios y grupos.
- ext4, quota, fdisk, mdadm y TAR con bzip2.
- OpenSSH, SCP, UFW y claves RSA de 4096 bits.

## 🏗️ Arquitectura

```mermaid
flowchart LR
    A["Ubuntu Client"] -->|"SSH con clave pública / TCP 22"| B["Ubuntu Server"]
    A -->|"ICMP"| B
    B --> C["Cuota de usuario: 5 GiB"]
    B --> D["RAID 1: md0"]
    D --> E["Disco virtual 1 GiB"]
    D --> F["Disco virtual 1 GiB"]
```

Se reutilizaron dos máquinas virtuales de un laboratorio anterior. Las direcciones IP y otros datos del entorno se omiten en esta versión pública.

## ⚙️ Implementación

### 1. Automatización de logs con Bash

Menú interactivo que permite:

- Filtrar registros del 11 o 12 de noviembre mediante un bucle de lectura, sin grep.
- Realizar el mismo filtrado mediante grep y contabilizar las coincidencias.
- Agrupar y contar registros por servicio, eliminando los identificadores de proceso.
- Concatenar tres ficheros de logs en `logs_todos.log`.
- Gestionar opciones no válidas y salir del menú.

Herramientas utilizadas: `read`, `while`, `if/elif`, `grep`, `awk`, `cut`, `sort`, `uniq -c`, `wc -l` y `cat`.

### 2. Gestión Linux

| Tarea | Implementación |
| --- | --- |
| Usuarios y grupos | Creación de usuarios, pertenencia a grupos secundarios y comprobación con id |
| Permisos | Asignación del grupo propietario mediante chgrp y permisos 770 mediante chmod |
| Automatización | Cron para reinicio semanal y actualización diaria de índices APT |
| Auditoría | Intento de sudo no autorizado registrado en /var/log/auth.log |
| Compresión | TAR con bzip2 y verificación del contenido |

La regla de rsyslog `auth,authpriv.*` selecciona mensajes de autenticación y seguridad de cualquier prioridad y los dirige a `/var/log/auth.log`.

Ejemplo de empaquetado y comprobación:

```bash
tar cvfj ficheros.tar.bz2 fichero.log yourfile.txt
tar tvfj ficheros.tar.bz2
```

### 3. Almacenamiento y acceso seguro

**Cuotas de disco.** Se añadió la opción `usrquota` al montaje de la partición raíz ext4, se inicializaron y activaron las cuotas y se estableció un límite duro de 5 GiB mediante setquota. El resultado se verificó con repquota.

**RAID 1.** Se añadieron dos discos virtuales de 1 GiB, se crearon particiones Linux RAID mediante fdisk y se construyó un espejo por software con mdadm. El dispositivo se formateó en ext4 y se montó en `/mnt/raid1`. Se verificó el estado de ambos miembros y la creación de un fichero de prueba.

**SSH.** Se generó un par de claves RSA de 4096 bits en el cliente, se transfirió la clave pública mediante SCP y se autorizó en el servidor con los permisos adecuados. Se añadió una regla UFW para el cliente y se mantuvo deshabilitada la autenticación por contraseña y mediante teclado interactivo.

**Enlaces e inodos.** Se crearon enlaces simbólicos y duros fuera del directorio personal del usuario y se verificaron los inodos mediante `ls -li`.

```mermaid
flowchart LR
    S["Soft link"] --> I1["Inodo propio: ruta"]
    I1 -.-> O["Fichero original"]
    O --> I2["Inodo compartido"]
    H["Hard link"] --> I2
    I2 --> D["Contenido del fichero"]
```

**Procesos.** Se identificó el PID de un ping con ps y grep y se utilizaron SIGSTOP, SIGCONT y SIGKILL para detenerlo, reanudarlo y finalizarlo. También se estudiaron SIGUSR1 y SIGWINCH y las diferencias entre ps aux y top.

## 📊 Resultados del laboratorio

| Comprobación | Resultado observado |
| --- | --- |
| Filtrado de logs | 2582 y 2417 registros para los dos días en la captura |
| Cuota de disco | Límite duro de 5242880 KiB (5 GiB) |
| RAID 1 | 2/2 miembros activos, estado clean y 0 fallos |
| SSH | Acceso mediante clave pública sin contraseña del usuario |
| Enlaces | Original y hard link con el mismo inodo; soft link con otro |
| Procesos | Transición de estado T a S y desaparición del PID tras SIGKILL |

## 🛡️ Incidencias y resolución

- Error tipográfico en la opción usrquota: corregido antes de volver a montar la raíz.
- SSH bloqueado por reglas UFW de un laboratorio anterior: autorización específica de la IP del cliente.
- Clave pública transcrita incorrectamente: sustitución mediante transferencia del fichero original con SCP y comprobación de la huella.
- Acceso restringido al directorio personal: comprobación de los inodos con sudo, sin relajar los permisos.

## 🧠 Mejoras futuras

Validación adicional del script Bash, montaje persistente del RAID, prueba controlada de recuperación ante fallo de un miembro y uso de cuotas nativas de ext4 en lugar de ficheros externos.

El montaje persistente y la recuperación ante fallo no se probaron en esta práctica. Las cuotas se verificaron mediante repquota, no llenando el disco hasta el límite.

## 🔒 Publicación

Versión pública del proyecto académico. No se incluyen el PDF, los enunciados, los logs originales, las capturas, las claves ni credenciales. El script Bash se ha reconstruido a partir de la memoria, con ajustes menores; los ejemplos de configuración se han adaptado para un laboratorio genérico. Esta versión no se ha ejecutado contra las máquinas originales.

## 📂 Código y configuración

| Apartado | Archivos |
| --- | --- |
| Análisis de logs | [Script Bash](01-Logs/script.sh) · [Uso](01-Logs/README.md) |
| Gestión Linux | [Usuarios](02-Gestion-Linux/usuarios-permisos.md) · [Cron](02-Gestion-Linux/crontab.example) · [Rsyslog](02-Gestion-Linux/rsyslog.example.conf) · [TAR](02-Gestion-Linux/tar.md) |
| Gestión avanzada | [Cuotas](03-Gestion-Linux-Avanzada/cuotas.md) · [RAID](03-Gestion-Linux-Avanzada/raid1.md) · [SSH](03-Gestion-Linux-Avanzada/ssh.md) · [Configuración SSH](03-Gestion-Linux-Avanzada/sshd_config.example) · [Enlaces](03-Gestion-Linux-Avanzada/enlaces.md) · [Procesos](03-Gestion-Linux-Avanzada/procesos.md) |

Los procedimientos administrativos son guías manuales, no scripts de instalación automática. Ejecutarlos únicamente en máquinas virtuales de laboratorio, revisando los dispositivos y rutas reales.

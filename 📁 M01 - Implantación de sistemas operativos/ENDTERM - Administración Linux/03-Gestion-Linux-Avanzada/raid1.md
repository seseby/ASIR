# RAID 1 por software

Añadir dos discos virtuales vacíos de 1 GiB. Identificar con `sudo fdisk -l` y `lsblk`. Los nombres de ejemplo fueron /dev/sdb y /dev/sdc; confirmar que son los discos nuevos antes de escribir. Nunca usar el disco del sistema. Con fdisk, crear una partición primaria en cada disco (tabla DOS, tipo fd Linux RAID autodetect).

**Advertencia:** los comandos de creación y formateo destruyen datos en los dispositivos seleccionados. Ejecutar únicamente en discos nuevos de laboratorio.

```bash
sudo apt install mdadm
sudo mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/sdb1 /dev/sdc1
cat /proc/mdstat
sudo mdadm --detail /dev/md0
sudo mkfs.ext4 /dev/md0
sudo mkdir -p /mnt/raid1
sudo mount /dev/md0 /mnt/raid1
df -h
sudo touch /mnt/raid1/prueba.txt
ls -l /mnt/raid1
```

Se observó [UU], dos miembros activos y estado clean. No se configuró el montaje persistente ni se simuló la pérdida de un disco.

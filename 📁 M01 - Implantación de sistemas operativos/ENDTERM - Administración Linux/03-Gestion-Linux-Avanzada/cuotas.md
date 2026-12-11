# Cuotas de disco

En el servidor de laboratorio con raíz ext4 y cuotas externas compatibles:

```bash
sudo adduser europa01
sudo apt install quota
sudo cp /etc/fstab /etc/fstab.bak
sudo nano /etc/fstab
```

Añadir `usrquota` a las opciones de la entrada existente de `/`, conservando el identificador real. No modificar otras entradas. Validar antes de remontar:

```bash
sudo findmnt --verify
sudo mount -o remount /
findmnt -no OPTIONS /
sudo quotacheck -cum /
sudo quotaon -v /
sudo setquota -u europa01 0 5242880 0 0 /
sudo repquota -u /
```

Solo inicializar cuotas externas si no están configuradas; en sistemas ext4 modernos se recomienda la funcionalidad nativa. El límite duro de 5242880 KiB equivale a 5 GiB y afecta al sistema de archivos raíz. No se probó llenando el disco.

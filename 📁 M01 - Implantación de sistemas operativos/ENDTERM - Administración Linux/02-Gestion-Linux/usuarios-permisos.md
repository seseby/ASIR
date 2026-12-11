# Usuarios y permisos

En una VM de laboratorio:

```bash
sudo groupadd redes
sudo adduser luis
sudo usermod -aG redes luis
id luis
sudo touch /home/fichero.log
sudo chgrp redes /home/fichero.log
sudo chmod 770 /home/fichero.log
ls -l /home/fichero.log
```

El grupo redes dispone de lectura, escritura y ejecución. Para comprobar el rechazo de sudo, iniciar sesión como luis y ejecutar `sudo cat /etc/shadow` sin concederle privilegios adicionales; después revisar `/var/log/auth.log` desde el administrador. No publicar el contenido de shadow.

# SSH con claves públicas

En el cliente, generar una clave de laboratorio con `ssh-keygen -t rsa -b 4096` (no sobrescribir claves existentes). En producción proteger la privada con una frase de paso. Transferir únicamente la pública mediante SCP con una cuenta administrativa ya autorizada. Sustituir SERVER_IP y ADMIN por valores reales:

```bash
scp ~/.ssh/id_rsa.pub ADMIN@SERVER_IP:/tmp/europa01.pub
```

En el servidor, como administrador, si el usuario ya existe:

```bash
sudo install -d -m 700 -o europa01 -g europa01 /home/europa01/.ssh
sudo touch /home/europa01/.ssh/authorized_keys
sudo sh -c 'cat /tmp/europa01.pub >> /home/europa01/.ssh/authorized_keys'
sudo chown europa01:europa01 /home/europa01/.ssh/authorized_keys
sudo chmod 600 /home/europa01/.ssh/authorized_keys
sudo ssh-keygen -lf /home/europa01/.ssh/authorized_keys
sudo rm /tmp/europa01.pub
```

Comparar con `ssh-keygen -lf ~/.ssh/id_rsa.pub` en el cliente. Si UFW está activo, autorizar únicamente la IP del cliente (`sudo ufw allow from CLIENT_IP to any port 22 proto tcp`). Probar `ssh europa01@SERVER_IP` y conservar acceso administrativo antes de cambiar autenticación. La configuración ya estaba aplicada en el laboratorio; verificarla con `sudo sshd -T` y consultar sshd_config.example. Si se modifica, validar con `sudo sshd -t`, recargar con `sudo systemctl reload ssh` y comprobar una segunda conexión antes de cerrar la primera. No publicar claves ni IP reales.

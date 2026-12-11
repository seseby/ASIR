# Enlaces e inodos

```bash
sudo -u europa01 touch /home/europa01/eu24
sudo ln -s /home/europa01/eu24 /home/softlink_eu24
sudo ln /home/europa01/eu24 /home/hardlink_eu24
sudo ls -li /home/europa01/eu24 /home/softlink_eu24 /home/hardlink_eu24
```

El enlace simbólico almacena una ruta y tiene su propio inodo; el duro comparte inodo con el original, dentro del mismo sistema de archivos. Las rutas relativas almacenadas por un enlace simbólico se interpretan desde el directorio del enlace. El enlace duro no almacena la ruta original.

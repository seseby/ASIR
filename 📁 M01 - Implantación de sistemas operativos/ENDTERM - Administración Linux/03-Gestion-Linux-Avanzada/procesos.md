# Gestión de procesos

Consultar `kill -l` y `man 7 signal`. SIGUSR1 permite acciones definidas por el programa (por defecto termina); SIGWINCH notifica cambios de tamaño de terminal (por defecto se ignora); SIGKILL termina forzosamente. `ps aux` ofrece una instantánea y `top` una vista dinámica.

En una terminal ejecutar `ping SERVER_IP`; en otra, con el mismo usuario, identificar su PID mediante `ps aux | grep '[p]ing'`. Sustituir PID únicamente por el proceso de ping creado para la prueba:

```bash
kill -19 PID
ps -o pid,stat,cmd -p PID
kill -18 PID
ps -o pid,stat,cmd -p PID
kill -9 PID
ps -o pid,stat,cmd -p PID
```

SIGSTOP detiene (T), SIGCONT reanuda y SIGKILL finaliza. No reutilizar el PID de una captura antigua.

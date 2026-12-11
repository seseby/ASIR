#!/bin/bash
# Reconstrucción del ejercicio a partir de la memoria académica.
# Ejecutar desde el directorio que contiene los tres archivos de logs.
origen=syslog_logs_5000.log
# Comprobar el fichero principal antes de iniciar.
if [ ! -r "$origen" ]; then
    echo "No se puede leer $origen" >&2
    exit 1
fi
opcion_deseada=0
while [ "$opcion_deseada" != "5" ]; do
    echo "Menu"
    echo "1. Logs por fecha sin grep"
    echo "2. Logs por fecha con grep"
    echo "3. Cantidad de logs por cada servicio"
    echo "4. Juntando logs de otros dias"
    echo "5. Salir"
    read -r -p "Introduce la opcion deseada: " opcion_deseada || break
    if [ "$opcion_deseada" = "1" ] || [ "$opcion_deseada" = "2" ]; then
        echo "Has escogido la opcion $opcion_deseada"
        echo "Quieres filtrar logs de:"
        echo "a) 11 Nov"
        echo "b) 12 Nov"
        read -r opcion1 || break
        if [ "$opcion1" = "a" ]; then
            dia="Nov 11"
        elif [ "$opcion1" = "b" ]; then
            dia="Nov 12"
        else
            echo "Selecciona una opcion valida"
            continue
        fi
        if [ "$opcion_deseada" = "1" ]; then
            > aux.txt
            while IFS= read -r linea || [ -n "$linea" ]; do
                if [[ "$linea" == "$dia"* ]]; then
                    printf '%s\n' "$linea" >> aux.txt
                fi
            done < "$origen"
        else
            grep "^$dia" "$origen" > aux.txt
        fi
        cantidad=$(wc -l < aux.txt)
        echo "Se han guardado los logs de $dia en aux.txt"
        echo "El fichero aux.txt tiene $cantidad lineas"
    elif [ "$opcion_deseada" = "3" ]; then
        echo "Has escogido cantidad de logs que ha generado cada servicio."
        awk '{print $5}' "$origen" | cut -d '[' -f 1 | cut -d ':' -f 1 | sort | uniq -c | awk '{print $2 " ha generado " $1 " logs"}'
    elif [ "$opcion_deseada" = "4" ]; then
        echo "Juntando logs del 11 al 16 de noviembre..."
        if [ -r syslog_logs_5000_2.log ] && [ -r syslog_logs_5000_3.log ]; then
            if cat "$origen" syslog_logs_5000_2.log syslog_logs_5000_3.log > logs_todos.log; then
                echo "El fichero logs_todos.log se ha creado correctamente"
            fi
        else
            echo "Faltan los ficheros adicionales de logs" >&2
        fi
    elif [ "$opcion_deseada" = "5" ]; then
        echo "Has escogido la opcion 5"
    else
        echo "Selecciona una opcion valida"
    fi
done

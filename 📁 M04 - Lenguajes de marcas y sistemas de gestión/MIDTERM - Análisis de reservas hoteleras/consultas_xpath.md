# Consultas XPath del Midterm M04

## 1. Nombres de hoteles (350 nodos, no necesariamente distintos)
```xpath
/central_reservas/reserva/hotel/nombre
```

## 2. Reservas de más de tres noches en hoteles de cuatro o cinco estrellas (263)
```xpath
count(/central_reservas/reserva[estancia/noches > 3 and hotel/categoria_estrellas >= 4 and hotel/categoria_estrellas <= 5])
```

## 3. Suma de precios por noche de reservas de clientes procedentes de España (6.426,19 €)
```xpath
sum(/central_reservas/reserva[cliente/pais_origen = 'España']/habitacion/precio_noche)
```

## 4. Clientes internacionales con Todo Incluido o Pensión Completa (138 nodos)
```xpath
/central_reservas/reserva[cliente/pais_origen != hotel/pais and (habitacion/regimen = 'TI' or habitacion/regimen = 'PC')]/cliente/nombre_completo
```

Los nombres de clientes de la copia pública son seudónimos de prueba.

## 5. Reservas no canceladas con precio superior a 150 €, servicio extra de pago y valoración de al menos 4,5 (11 identificadores)
```xpath
/central_reservas/reserva[@estado != 'cancelada' and habitacion/precio_noche > 150 and servicios_extra/servicio[@de_pago = 'true'] and puntuacion_cliente >= 4.5]/@id
```

Se documentan las cinco expresiones presentes en la entrega original. Los recuentos se han comprobado sobre el XML completo; una consulta que devuelve nodos no implica clientes u hoteles únicos.

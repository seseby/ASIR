SELECT 'actividad' AS tabla, COUNT(*) AS registros FROM actividad
UNION ALL
SELECT 'ciudad', COUNT(*) FROM ciudad
UNION ALL
SELECT 'club', COUNT(*) FROM club
UNION ALL
SELECT 'competicion', COUNT(*) FROM competicion
UNION ALL
SELECT 'compra', COUNT(*) FROM compra
UNION ALL
SELECT 'deporte', COUNT(*) FROM deporte
UNION ALL
SELECT 'equipo', COUNT(*) FROM equipo
UNION ALL
SELECT 'equipo_competicion', COUNT(*) FROM equipo_competicion
UNION ALL
SELECT 'inscripcion_actividad', COUNT(*) FROM inscripcion_actividad
UNION ALL
SELECT 'instalacion', COUNT(*) FROM instalacion
UNION ALL
SELECT 'linea_compra', COUNT(*) FROM linea_compra
UNION ALL
SELECT 'pais', COUNT(*) FROM pais
UNION ALL
SELECT 'personal_deportivo', COUNT(*) FROM personal_deportivo
UNION ALL
SELECT 'producto', COUNT(*) FROM producto
UNION ALL
SELECT 'reserva', COUNT(*) FROM reserva
UNION ALL
SELECT 'resultado', COUNT(*) FROM resultado
UNION ALL
SELECT 'socio', COUNT(*) FROM socio
UNION ALL
SELECT 'socio_club', COUNT(*) FROM socio_club
UNION ALL
SELECT 'socio_equipo', COUNT(*) FROM socio_equipo
ORDER BY tabla;

SELECT COUNT(*) AS valores_nulos
FROM socio_club
WHERE fecha_baja IS NULL;

SELECT pais.nombre AS pais, COUNT(ciudad.id_ciudad) AS ciudades
FROM pais
INNER JOIN ciudad ON pais.id_pais = ciudad.id_pais
GROUP BY pais.nombre
ORDER BY pais.nombre;

SELECT * FROM actividad ORDER BY id_actividad;

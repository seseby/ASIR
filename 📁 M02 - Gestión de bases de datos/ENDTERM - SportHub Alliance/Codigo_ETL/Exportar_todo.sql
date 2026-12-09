USE midterm;
DROP PROCEDURE IF EXISTS exportar_todo;
DELIMITER //
CREATE PROCEDURE exportar_todo()
BEGIN
    SET @fecha = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
    CALL exportar_tabla('pais', @fecha);
    CALL exportar_tabla('ciudad', @fecha);
    CALL exportar_tabla('club', @fecha);
    CALL exportar_tabla('personal_deportivo', @fecha);
    CALL exportar_tabla('deporte', @fecha);
    CALL exportar_tabla('competicion', @fecha);
    CALL exportar_tabla('equipo', @fecha);
    CALL exportar_tabla('actividad', @fecha);
    CALL exportar_tabla('socio', @fecha);
    CALL exportar_tabla('instalacion', @fecha);
    CALL exportar_tabla('reserva', @fecha);
    CALL exportar_tabla('producto', @fecha);
    CALL exportar_tabla('compra', @fecha);
    CALL exportar_tabla('socio_club', @fecha);
    CALL exportar_tabla('inscripcion_actividad', @fecha);
    CALL exportar_tabla('socio_equipo', @fecha);
    CALL exportar_tabla('equipo_competicion', @fecha);
    CALL exportar_tabla('linea_compra', @fecha);
    CALL exportar_tabla('resultado', @fecha);
    SET @ruta_fin = CONCAT('C:/SportHub_Alliance/ETL/Ficheros_CSV/completo_', @fecha, '.txt');
    SET @consulta_fin = CONCAT('SELECT ''OK'' INTO OUTFILE ', QUOTE(@ruta_fin));
    PREPARE stmt FROM @consulta_fin;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END //
DELIMITER ;

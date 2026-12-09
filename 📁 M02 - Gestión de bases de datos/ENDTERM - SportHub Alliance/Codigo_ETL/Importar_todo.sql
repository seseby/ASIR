CREATE OR REPLACE PROCEDURE importar_todo(IN fecha VARCHAR(30))
LANGUAGE plpgsql
AS $$
BEGIN
    TRUNCATE TABLE
        pais, ciudad, club, personal_deportivo, deporte, competicion, equipo, actividad, socio, instalacion, reserva, producto, compra, socio_club, inscripcion_actividad, socio_equipo, equipo_competicion, linea_compra, resultado;
    CALL importar_tabla('pais', fecha);
    CALL importar_tabla('ciudad', fecha);
    CALL importar_tabla('club', fecha);
    CALL importar_tabla('personal_deportivo', fecha);
    CALL importar_tabla('deporte', fecha);
    CALL importar_tabla('competicion', fecha);
    CALL importar_tabla('equipo', fecha);
    CALL importar_tabla('actividad', fecha);
    CALL importar_tabla('socio', fecha);
    CALL importar_tabla('instalacion', fecha);
    CALL importar_tabla('reserva', fecha);
    CALL importar_tabla('producto', fecha);
    CALL importar_tabla('compra', fecha);
    CALL importar_tabla('socio_club', fecha);
    CALL importar_tabla('inscripcion_actividad', fecha);
    CALL importar_tabla('socio_equipo', fecha);
    CALL importar_tabla('equipo_competicion', fecha);
    CALL importar_tabla('linea_compra', fecha);
    CALL importar_tabla('resultado', fecha);
END;
$$;

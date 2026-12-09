CREATE OR REPLACE PROCEDURE importar_tabla(IN tabla VARCHAR(100), IN fecha VARCHAR(30))
LANGUAGE plpgsql
AS $$
DECLARE
    ruta TEXT;
BEGIN
    ruta := CONCAT('C:/SportHub_Alliance/ETL/Ficheros_CSV/export_', tabla, '_', fecha, '.csv');
    EXECUTE FORMAT(
        'COPY %I FROM %L WITH (
            FORMAT CSV,
            DELIMITER '';'',
            NULL ''NULL'',
            ENCODING ''UTF8'',
            HEADER FALSE
        )', tabla, ruta
    );
END;
$$;

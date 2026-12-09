CREATE OR REPLACE PROCEDURE importacion_automatica()
LANGUAGE plpgsql
AS $$
DECLARE
    fecha VARCHAR(30);
BEGIN
    SELECT REPLACE(REPLACE(fichero, 'completo_', ''), '.txt', '') INTO fecha
    FROM pg_ls_dir('C:/SportHub_Alliance/ETL/Ficheros_CSV') AS fichero
    WHERE fichero LIKE 'completo_%.txt'
    ORDER BY fichero DESC
    LIMIT 1;
    IF fecha IS NOT NULL THEN
        CALL importar_todo(fecha);
        RAISE NOTICE 'Importacion completada: %', fecha;
    ELSE
        RAISE NOTICE 'No hay exportaciones completas';
    END IF;
END;
$$;

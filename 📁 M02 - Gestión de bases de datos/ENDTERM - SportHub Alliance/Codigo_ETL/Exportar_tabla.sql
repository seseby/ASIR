USE midterm;
DROP PROCEDURE IF EXISTS exportar_tabla;
DELIMITER //
CREATE PROCEDURE exportar_tabla(IN tabla VARCHAR(100), IN fecha VARCHAR(30))
BEGIN
    SET @ruta = CONCAT('C:/SportHub_Alliance/ETL/Ficheros_CSV/export_', tabla, '_', fecha, '.csv');
    SET @consulta = CONCAT(
        'SELECT * INTO OUTFILE ', QUOTE(@ruta),
        ' CHARACTER SET utf8mb4',
        ' FIELDS TERMINATED BY '';''',
        ' ENCLOSED BY ''"''',
        ' ESCAPED BY ''''',
        ' LINES TERMINATED BY ''\n''',
        ' FROM `midterm`.`', REPLACE(tabla, '`', '``'), '`'
    );
    PREPARE stmt FROM @consulta;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END //
DELIMITER ;

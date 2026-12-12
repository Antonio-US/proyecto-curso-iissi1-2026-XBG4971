##### RN-06: Actualización de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pActualizacionArchivos()
BEGIN

	IF MONTH(CURDATE()) >= 9 AND DAY(CURDATE()) >= 1 THEN
		UPDATE Archivos A, Valoraciones V SET A.numDescargas = 0, V.puntuacion = 0 WHERE A.verificado = 1 AND A.archivosId = V.archivosId;
	
	END IF;
END //
DELIMITER ;


DELIMITER //

CREATE TRIGGER tCambiarPropietariosBorrados
BEFORE DELETE ON Usuarios
FOR EACH ROW
BEGIN
    IF (OLD.numSocio = -1) THEN
    	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede eliminar el usuario genérico (0).';
	END IF;
	UPDATE Archivos
    SET subidor = -1
    WHERE subidor = OLD.numSocio;
END //

DELIMITER ;

##### RN-01: Criterio de verificación de material #####
DELIMITER //
CREATE OR REPLACE TRIGGER tVerificacionArchivos
BEFORE UPDATE ON Archivos
FOR EACH ROW
BEGIN
    IF NEW.verificado <> OLD.verificado THEN
        IF (NEW.verificado <> 0) AND (NEW.verificado <> OLD.verificado + 1) AND (NEW.verificado <> OLD.verificado - 1) THEN
            SIGNAL SQLSTATE '45015' SET MESSAGE_TEXT = 'Cada revisión solo puede sumar una verificación. ';
        END IF;

        IF NEW.verificado > (SELECT COUNT(*) FROM UsuariosArchivos WHERE revisado = NEW.archivosId) THEN
            SIGNAL SQLSTATE '45016' SET MESSAGE_TEXT = 'Cada verificación debe corresponder a la revisión de un administrador distinto. ';
        END IF;
    END IF;
END //
DELIMITER ;

DELIMITER //

CREATE OR REPLACE TRIGGER tCambiarPropietariosBorrados
BEFORE DELETE ON Usuarios
FOR EACH ROW
BEGIN
    IF (OLD.numSocio = -1) THEN
    	SIGNAL SQLSTATE '45012' SET MESSAGE_TEXT = 'No se puede eliminar el usuario genérico (0).';
	END IF;
	UPDATE Archivos
    SET subidor = -1
    WHERE subidor = OLD.numSocio;
END //

DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER cambioEstadoMentoria
BEFORE UPDATE ON Mentorias FOR EACH ROW
BEGIN
	IF(NEW.fechaFin IS NOT NULL AND NEW.fechaFin<=CURDATE()) THEN
		SET NEW.estado='finalizada';
	END IF;
END //
DELIMITER ;

#DELIMITER //
#CREATE OR REPLACE TRIGGER fechasConsecuentes
#BEFORE UPDATE ON Mentorias FOR EACH ROW
#BEGIN 
#	IF(NEW.fechaFin IS NOT NULL AND NEW.fechaInicio>NEW.fechaFin) THEN
#		SIGNAL SQLSTATE '45003' SET MESSAGE_TEXT=
#			'Fecha no valida';
#	END IF;
#END //
#DELIMITER ;

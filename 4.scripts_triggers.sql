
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

##### RN-01: Criterio de verificación de material #####
DELIMITER //
CREATE OR REPLACE TRIGGER tVerificacionArchivos
BEFORE UPDATE ON Archivos
FOR EACH ROW
BEGIN

    IF NEW.verificado > OLD.verificado THEN

        IF OLD.revisor IS NOT NULL AND OLD.revisor = NEW.revisor THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un mismo administrador no puede verificar el mismo archivo 2 veces. ';
        END IF;

        IF NEW.verificado <> OLD.verificado + 1 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un archivo debe ser verificado por 2 administradores. ';
        END IF;

    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER cambioEstadoMentoría
BEFORE UPDATE ON Mentorias FOR EACH ROW
BEGIN
	IF(NEW.fechaFin IS NOT NULL) THEN
		SET NEW.estado='finalizada';
	END IF;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE TRIGGER fechasConsecuentes
BEFORE UPDATE ON Mentorias FOR EACH ROW
BEGIN 
	IF(NEW.fechaFin IS NOT NULL AND NEW.fechaFin<=NEW.fechaInicio) THEN
		SIGNAL SQLSTATE '45003' SET MESSAGE_TEXT=
			'Fecha no válida';
	END IF;
END //
DELIMITER ;

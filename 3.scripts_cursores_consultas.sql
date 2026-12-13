#### Ver usuarios como socio #####
CREATE OR REPLACE VIEW verUsuariosComoSocio AS
SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo
FROM Usuarios;


##### Ver archivos como socio #####
CREATE OR REPLACE VIEW verArchivosComoSocio AS
SELECT
		a.archivosId,
		a.direccionArchivo AS nombre,
		a.formato AS extension,
		a.tamaño AS peso,
		a.tipo AS archivo,
		a.fechaSubida AS fecha,
		getNombreUsuario(subidor) AS propietario,
		asig.nombreAsignatura AS asignat,
		asig.titulacion AS grado,
		asig.anoCarrera AS año,
		a.numDescargas AS descargas
FROM 
		Archivos a
JOIN  Asignaturas asig ON a.asignaturasId=asig.asignaturasId
WHERE a.verificado>=1;
##### Ver archivos como administrador #####
CREATE OR REPLACE VIEW verArchivosComoAdmin AS
SELECT
		a.archivosId,
		a.direccionArchivo AS nombre,
		a.formato AS extension,
		a.tamaño AS peso,
		a.tipo AS archivo,
		a.fechaSubida AS fecha,
		getNombreUsuario(subidor) AS propietario,
		asig.nombreAsignatura AS asignat,
		asig.titulacion AS grado,
		asig.anoCarrera AS año,
		a.numDescargas AS descargas,
		a.verificado AS comprobaciones
FROM 
		Archivos a
JOIN  Asignaturas asig ON a.asignaturasId=asig.asignaturasId;


DELIMITER //

CREATE TRIGGER tCambiarPropietariosBorrados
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

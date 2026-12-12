##### RF-02: Consulta datos de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pConsultarDatosSocios(pAdminId INT, pNombre VARCHAR(255), pApellidos VARCHAR(255))
BEGIN
	IF 'Administrador' = (SELECT rol FROM Usuarios U WHERE pAdminId = U.numSocio) THEN
		IF pNombre IS NULL AND pApellidos IS NULL THEN
			SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios;
			
		ELSEIF pNombre IS NULL AND pApellidos IS NOT NULL THEN
			SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.apellidos = pApellidos;
			
		ELSEIF pNombre IS NOT NULL AND pApellidos IS NULL THEN
			SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.nombre = pNombre;
		
		ELSE
			SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.nombre = pNombre AND U.apellidos = pApellidos;
		
		END IF;
	
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		
	END IF;
END //
DELIMITER ;




##### RF-12: Listado de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pListadoDeArchivos(pNombreAsignatura VARCHAR(255), pAnoCarrera INT, pTitulacion VARCHAR(255), pTipo ENUM('Apuntes', 'Examenes', 'Ejercicios'))
BEGIN
	
	SELECT Arch.* FROM Asignaturas Asig, Archivos Arch WHERE Arch.asignaturasId = Asig.asignaturasId AND
			(pNombreAsignatura IS NULL OR Asig.nombreAsignatura = pNombreAsignatura) AND
			(pAnoCarrera IS NULL OR Asig.anoCarrera = pAnoCarrera) AND
			(pTitulacion IS NULL OR Asig.titulacion = pTitulacion) AND
			(pTipo IS NULL OR Arch.tipo = pTipo);
	
END //
DELIMITER ;



##### RF-30: Consulta de peticiones #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pConsultarPeticiones(pNumsocio INT, pPeticionesId INT)
	BEGIN
		
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio' OR pNumSocio = (SELECT peticionador FROM Peticiones WHERE peticionesId = pPeticionesId)) THEN 
			SELECT *
			FROM Peticiones
			WHERE peticionesId = pPeticionesId;
			
			IF (((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio)) <> 'Socio' ) THEN 
				
				UPDATE Peticiones
				SET leido = TRUE
				WHERE peticionesId = pPeticionesId;
				
			END IF;	
		
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación no permitida';
			
		END IF;
				
END//
DELIMITER ;

##### RF-24: Consulta de asignatura #####

DELIMITER //

CREATE OR REPLACE PROCEDURE
	pConsultarAsignatura(pNombreAsignaturas VARCHAR(255))
	BEGIN
		SELECT *
		FROM Asignaturas
		WHERE asignaturasId = fAsignaturasId(pNombreAsignaturas);
			
END//
DELIMITER ;


##### RF-21 y 20: Consulta de permisos de Socios #####


DELIMITER //

CREATE OR REPLACE PROCEDURE
	pConsultarPermisos(pNumSocio INT, pNumConsultor INT )
	BEGIN
		IF (pNumSocio <> pNumConsultor AND (SELECT rol FROM Usuarios WHERE numSocio = pNumConsultor) <> 'Socio' AND ((SELECT rol FROM Usuarios WHERE numSocio = pNumConsultor) = 'Presidente' OR 'Socio' = (SELECT rol FROM Usuarios WHERE numSocio = pNumSocio))) THEN
			SELECT *
			FROM ListaPermisos
			WHERE usuario = pNumSocio;
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación no permitida';
			
		END IF;

			
END//
DELIMITER ;

##### RF-33: Consulta de rechazos #####


DELIMITER //

CREATE OR REPLACE PROCEDURE
	pConsultarRechazo(pNumSocio INT, pRechazosId INT)
	BEGIN
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio' OR pNumSocio = (SELECT subidor FROM Rechazos r INNER JOIN Archivos a ON a.archivosId = r.archivosId WHERE r.rechazoId = pRechazosId)) THEN
			SELECT *
			FROM Rechazos
			WHERE rechazoId = pRechazosId;
		
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación no permitida';
			
		END IF;
			
END//
DELIMITER ;

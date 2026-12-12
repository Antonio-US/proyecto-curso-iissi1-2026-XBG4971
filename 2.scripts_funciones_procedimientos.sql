##### RF-01: Registro de Usuarios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pRegistrarSocio(pAdminId INT, pNombreUsuario VARCHAR(255), pContraseña VARCHAR(255), pNombre VARCHAR(255), pApellidos VARCHAR(255), pTeléfono INT, pDirección VARCHAR(255), pCorreo VARCHAR(255))
BEGIN
	IF 'Administrador' = (SELECT rol FROM Usuarios U WHERE pAdminId = U.numSocio) THEN
		INSERT INTO Usuarios(nombreUsuario, contraseña, fechaAntigüedad, rol, nombre, apellidos, teléfono, dirección, correo)
		VALUES (pNombreUsuario, pContraseña, CURDATE(), 'Socio', pNombre, pApellidos, pTeléfono, pDirección, pCorreo);
		
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		
	END IF;
END //
DELIMITER ;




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





##### RF-04: Borrado de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoDeSocios(pPresidenteId INT, pUsuarioId INT)
BEGIN
	
	IF (SELECT rol FROM Usuarios WHERE numSocio = pPresidenteId) = 'Presidente' THEN 
		DELETE FROM Usuarios WHERE numSocio = pUsuarioId;
	
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para el presidente';
	
	END IF;

END //
DELIMITER ;






##### RF-05: Edición de usuarios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pEditarUsuario(pAdminId INT, pUsuarioId INT, pNombreUsuario VARCHAR(255), pContraseña VARCHAR(255), pRol ENUM('Socio', 'Administrador', 'Presidente'),
pNombre VARCHAR(255), pApellidos VARCHAR(255), pTelefono INT, pDireccion VARCHAR(255), pCorreo VARCHAR(255))
BEGIN
	IF (SELECT rol FROM Usuarios WHERE numSocio = pAdminId) = 'Administrador' THEN
		UPDATE Usuarios
			SET nombreUsuario = pNombreUsuario,
			    contraseña = pContraseña,
			    rol = pRol,
			    nombre = pNombre,
			    apellidos = pApellidos,
			    teléfono = pTelefono,
			    dirección = pDireccion,
			    correo = pCorreo
			WHERE numSocio = pUsuarioId;
			
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para administradores';
		
	END IF;
END //
DELIMITER ;




##### RF-08 Retirada de Archivos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
 retirarArchivo (id INT, archId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT calcularPermisos(id) INTO p;
 		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 		SELECT administración INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w='Administrador' OR w='Presidente') AND v=1) THEN
 			UPDATE Archivos SET verificado=0 WHERE archivosId=archId;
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




##### RF-14: Creación de Metorías #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pCreacionMentorias(pAdminId INT, pMentorId INT, pMentoradoId INT, pFechaInicio DATE, pFechaFin DATE, pAsignaturaId INT)
BEGIN

	DECLARE vEstado ENUM('programada','enCurso', 'finalizada');

	IF (SELECT rol FROM Usuarios WHERE numSocio = pAdminId) = 'Administrador' THEN
	
		IF CURDATE() < pFechaInicio THEN
			SET vEstado = 'programada';
			
		ELSEIF CURDATE() > pFechaFin AND pFechaFin IS NOT NULL THEN
			SET vEstado = 'finalizada';
			
		ELSE
			SET vEstado = 'enCurso';

		END IF;
		
		INSERT INTO Mentorias(fechaFin, fechaInicio, asignaturasId, usuarioMentor, usuarioMentorado, estado)
		VALUES(pFechaFin, pFechaInicio, pAsignaturaId, pMentorId, pMentoradoId, vEstado);
		
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para administradores';
		
	END IF;
END //
DELIMITER ;





##### RF-31: Edición de peticiones #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pEditarPeticiones(pNumSocio INT, pPeticionesId INT, pArchivosId INT, pCumplida BOOL, pRespuestaAdministrador VARCHAR(255))
	BEGIN
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio') THEN 
			
			IF (pCumplida IS NULL) THEN
				SET pCumplida = FALSE;
			END IF;
		
			UPDATE Peticiones
			SET archivosId = pArchivosId, cumplida = pCumplida, respuestaAdministrador = pRespuestaAdministrador
			WHERE peticionesId = pPeticionesId;
		
			UPDATE UsuariosPeticiones 
			SET numSocio = pNumSocio
			WHERE peticionesId = pPeticionesId;
			
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
				
			
		END IF;
				
END//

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

##### RF-29: Petición de archivos #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pPeticion(pNumSocio INT, pAsunto VARCHAR(255),pMensajeUsuario VARCHAR(255), pFormato VARCHAR(255), pNombreAsignatura VARCHAR(255))
	BEGIN
		INSERT INTO Peticiones (asunto, mensajeUsuario, formato, peticionador,asignaturasId)
		VALUES (pAsunto, pMensajeUsuario, pFormato,pNumSocio,fAsignaturasId(pNombreAsignatura));
				
END//
DELIMITER ;

##### RF-22: Creación de asignaturas #####

DELIMITER //

CREATE OR REPLACE PROCEDURE
	pCrearAsignatura(pNumSocio INT, pNombreAsignatura VARCHAR(255), pTitulacion VARCHAR(255), pAnoCarrera INT)
	BEGIN
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio') THEN 
			INSERT INTO Asignaturas (nombreAsignatura, titulacion, anoCarrera)
			VALUES (pNombreAsignatura, pTitulacion, pAnoCarrera);
		
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
			
		END IF;
END//
DELIMITER ;

##### RF-23: Edición de asignaturas #####

DELIMITER //

CREATE OR REPLACE PROCEDURE
	pEditarAsignatura(pNumSocio INT, pAsignaturasId INT, pNombreAsignatura VARCHAR(255), pTitulacion VARCHAR(255), pAnoCarrera INT)
	BEGIN
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio') THEN 
			IF (pNombreAsignatura IS NULL) THEN
				SET pNombreAsignatura = (SELECT nombreAsignatura FROM Asignaturas WHERE asignaturasId = pAsignaturasId) ;
			END IF;
			
			IF (pTitulacion IS NULL) THEN
				SET pTitulacion = (SELECT titulacion FROM Asignaturas WHERE asignaturasId = pAsignaturasId) ;
			END IF;
			
			IF (pAnoCarrera IS NULL) THEN
				SET pAnoCarrera = (SELECT anoCarrera FROM Asignaturas WHERE asignaturasId = pAsignaturasId) ;
			END IF;

			UPDATE Asignaturas 
			SET NombreAsignatura = pNombreAsignatura, Titulacion = pTitulacion, AnoCarrera = pAnoCarrera
			WHERE asignaturasId = pAsignaturasId;
			
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
			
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

##### RF-06: Login de Usuarios. #####
DELIMITER // 
CREATE OR REPLACE PROCEDURE pLoginUsuario(
	pNombreUsuario VARCHAR(255), 
	pContraseña VARCHAR(255)
)
BEGIN 
	DECLARE vNumSocio INT;
	DECLARE vPermisoId INT; 
	DECLARE vAcceso BOOL; 

	SELECT numSocio INTO vNumSocio 
	FROM usuarios
	WHERE nombreUsuario=pNombreUsuario AND contraseña=pContraseña; 

	IF vNumSocio IS NULL THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "Credenciales incorretas. "
	ELSE 

		SET vPermisoId = calcularPermisos(vNumSocio); 
		SELECT acceso INTO vAcceso 
		FROM listapermisos 
		WHERE ListaPermisosId = vPermisoId; 
		
		IF vAcceso = 1 THEN 
			SELECT vNumSocio AS numSocio, pNombreUsuario AS usuario, 'Sesión iniciada. ' AS mensaje; 
		ELSE 
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No tiene permiso de acceso al sistema. '; 
		END IF; 
	END IF; 
END // 
DELIMITER ; 

##### RF-32: Rechazo de archivos subidos. #####

DELIMITER // 
CREATE OR REPLACE PROCEDURE pRechazoArchivosSubidos(
	pArchivoId INT, 
	pNumSocio INT, 
	pRazon VARCHAR(255)
)
BEGIN 
	DECLARE vArchivoRechazado INT; 
	DECLARE vEsAdmin BOOL; 
	

	SELECT archivosId INTO vArchivoRechazado 
	FROM Archivos 
	WHERE archivosId=pArchivoId; 
	

	SELECT COUNT(*) INTO vEsAdmin
	FROM Usuarios 
	WHERE numSocio = pNumSocio AND (rol = 'Administrador' OR rol = 'Presidente'); 
	

	IF vArchivoRechazado IS NOT NULL THEN 
		IF vEsAdmin = TRUE THEN 
			INSERT INTO rechazos(razon, numSocio, archivosId) 
				VALUES (pRazon, pNumSocio, pArchivoId); 
				
				UPDATE archivos 
				SET verificado = -1, revisor = pNumSocio 
				WHERE archivosId = pArchivoId; 
		ELSE 
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No tiene permiso para redactar un rechazo. '; 
		END IF; 
	ELSE 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El archivo no existe. '; 
	END IF; 
END // 
DELIMITER ; 


##### Funcion fAsignaturasId te devuelve el id de Asignatuas con el nombre fNombreAsignatura  #####

DELIMITER //
CREATE OR REPLACE FUNCTION
	fAsignaturasId(fNombreAsignatura VARCHAR(255)) RETURNS INT
	BEGIN
		RETURN (
			SELECT asignaturasId
			FROM Asignaturas
			WHERE nombreAsignatura = fNombreAsignatura
		);
	END //
DELIMITER ;
##### Función calcularPermisos te devuelve el id de listaPermisos más reciente dado un numSocio #####
DELIMITER //
CREATE OR REPLACE FUNCTION
	calcularPermisos(id INT) RETURNS INT
	BEGIN
		RETURN (SELECT MAX(listaPermisosId) FROM ListaPermisos WHERE usuario=id);
	END //
	DELIMITER ;
		

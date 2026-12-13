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

##### Procedimiento auxiliar, asignar permisos por rol #####
DELIMITER //
CREATE OR REPLACE PROCEDURE 
 pCambiarPermisos (i INT,n INT, r ENUM('Socio', 'Administrador', 'Presidente'))
 BEGIN
 DECLARE w VARCHAR(20);
 DECLARE v BOOL;
 DECLARE p INT;
 	SELECT calcularPermisos(i) INTO p ;
 	SELECT rol INTO w FROM Usuarios WHERE numSocio=n ;
	SELECT administración INTO v FROM ListaPermisos WHERE usuario=p;
 	IF(w!=r AND v=1) THEN # hay que poner insert, y meter listaPermisosId
 		IF r='Socio' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES(CURDATE(), 1,1,0,0,0,0,1,n) ;
 				UPDATE Usuarios SET rol='Socio' WHERE numSocio=n;
 		ELSEIF r='Administrador' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES(CURDATE(),1,1,0,1,1,1,1,n) ;
 				UPDATE Usuarios SET rol='Administrador' WHERE numSocio=n;
		ELSEIF r='Presidente' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES(CURDATE(),1,1,1,1,1,1,1,n) ;
				UPDATE Usuarios SET rol='Presidente' WHERE numSocio=n;
		END IF;
		INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES (n, LAST_INSERT_ID());
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		
	END IF;
END//
DELIMITER ;
##### Función de calcular antigüedad de usuario#####

DELIMITER //
CREATE OR REPLACE FUNCTION 
calcularAntiguedad(id INT) RETURNS INT
BEGIN
	DECLARE w INT;
	DECLARE P DATE;
	SELECT MIN(listaPermisosId) INTO w FROM ListaPermisos WHERE usuario=id;
	SELECT fechaCambio INTO p FROM ListaPermisos WHERE listaPermisosId=w;
	RETURN DATEDIFF(CURDATE(), p);
END //
DELIMITER ;

##### RF-04: Borrado de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoDeSocios(pPresidenteId INT, pUsuarioId INT)
BEGIN
	
	IF fRolUsuario(pPresidenteId) = 'Presidente' THEN 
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
	IF fRolUsuario(pAdminId) = 'Administrador' THEN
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
##### RF-07 Subida de Archivos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
subirArchivo (id INT, forma ENUM('.pdf', '.doc', '.zip', 'png', '.jpg', '.md', '.txt', '.py', '.java'),peso VARCHAR(255), asignatura INT, enlace VARCHAR(255), clase ENUM('Boletín', 'Teoría', 'Examen'))
BEGIN
	DECLARE w BOOL;
	DECLARE P INT;
	SELECT calcularPermisos(id) INTO p;
	SELECT subida INTO w FROM ListaPermisos WHERE listaPermisosId=p;
	IF(w=1) THEN
		INSERT INTO Archivos ( fechaSubida, formato, direccionArchivo, tamaño, numDescargas, verificado, tipo, asignaturasId, subidor, editor) VALUES(CURDATE(), forma, enlace, peso, 0, 0, clase, asignatura, id, NULL);
	ELSE
		SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Operación no válida';
	END IF;
END //
DELIMITER ;

##### RF-08 Revisión de Archivos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
revisarArchivo(id INT, archId INT)
	BEGIN DECLARE w VARCHAR(20);
		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
		IF(w="Administrador" OR w="Presidente") THEN
			SELECT * FROM verArchivosComoAdmin WHERE  archivosId=archId;
		ELSE
			SELECT * FROM verArchivosComoSocio WHERE  archivosId=archId;
		END IF;
	END //
DELIMITER ;
	
##### RF-09 Verificación de Archivos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
verificarArchivo(id INT, archId INT )
BEGIN
	DECLARE w VARCHAR(20);
	DECLARE v BOOL;
	DECLARE p INT;
		SELECT calcularPermisos(id) INTO p;
		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
		SELECT verificación INTO v FROM ListaPermisos WHERE listaPermisosId=p;
		IF(v=1 AND (w='Presidente' OR w='Administrador'))THEN 
			INSERT INTO UsuariosArchivos (revisor, revisado) VALUES (id, archId);
			UPDATE Archivos SET verificado=verificado+1 WHERE archivosId=archId ;
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
END //
DELIMITER ;


##### RF-10 Borrado de archivo #####

	DELIMITER //
CREATE OR REPLACE PROCEDURE
 borrarArchivo (id INT, archId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT calcularPermisos(id) INTO p;
 		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 		SELECT administración INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w='Administrador' OR w='Presidente') AND v=1) THEN
 			DELETE FROM Archivos WHERE archivosId=archId;
 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
	END //
DELIMITER ;


##### RF-11 Retirada de Archivos #####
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
			DELETE FROM Rechazos WHERE archivosId = archId;
 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
	END //
	DELIMITER ;

##### RF-12: Listado de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pListadoDeArchivos(pNombreAsignatura VARCHAR(255), pAnoCarrera INT, pTitulacion VARCHAR(255), pTipo ENUM('Boletín', 'Teoría', 'Examen'))
BEGIN

	CALL pActualizacionArchivos();
	
	SELECT Arch.* FROM Asignaturas Asig, Archivos Arch WHERE Arch.asignaturasId = Asig.asignaturasId AND
			(pNombreAsignatura IS NULL OR Asig.nombreAsignatura = pNombreAsignatura) AND
			(pAnoCarrera IS NULL OR Asig.anoCarrera = pAnoCarrera) AND
			(pTitulacion IS NULL OR Asig.titulacion = pTitulacion) AND
			(pTipo IS NULL OR Arch.tipo = pTipo);
	
END //
DELIMITER ;


#####RF-13 Descarga de Archivos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
descargarArchivo(id INT, archId INT, valorar BOOL, reseña VARCHAR(255), puntos INT)
BEGIN
 	DECLARE v BOOL;
 	DECLARE p INT;
 	SELECT calcularPermisos(id) INTO p;
	SELECT descarga INTO v FROM ListaPermisos WHERE listaPermisosId=p;
	IF(v=1) THEN
		IF(valorar=1) THEN
			IF(reseña IS NULL)THEN
				
				UPDATE archivos SET numDescargas=numDescargas+1 WHERE archivosId=archId;
				#CALL crearValoración(id, archId, ".", puntos);
			ELSE
				UPDATE archivos SET numDescargas=numDescargas+1 WHERE archivosId=archId;
				#CALL crearValoración(id, archId, reseña, puntos);
			END IF;
		ELSE
			UPDATE archivos SET numDescargas=numDescargas+1 WHERE archivosId=archId;
		END IF;
	ELSE
	SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Operación no Válida';
	END IF;
END //
DELIMITER ;



##### RF-14: Creación de Metorías #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pCreacionMentorias(pAdminId INT, pMentorId INT, pMentoradoId INT, pFechaInicio DATE, pFechaFin DATE, pAsignaturaId INT)
BEGIN

	DECLARE vEstado ENUM('programada','enCurso', 'finalizada');

	IF fNumSocio(pAdminId) = 'Administrador' THEN
	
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
##### RF-16 Edición de Mentorías #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
editarMentorias(id INT, mentId INT, fecha DATE)
BEGIN
DECLARE w VARCHAR(20);
DECLARE v BOOL;
DECLARE p INT;
SELECT calcularPermisos(id) INTO p;		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
SELECT administración INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF(v=1 AND (w='Presidente' OR w='Administrador')) THEN 
 			UPDATE Mentorias SET fechaFin=fecha WHERE MentoriasId=mentId;
 		 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
	END IF;
END //
DELIMITER ;

##### RF-17 Gestión de Roles y Permisos #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
gestionarPermisos(id INT, idCastigado INT, des BOOL, sub BOOL, eli BOOL, adm BOOL, ver BOOL, reg BOOL, acc BOOL)
BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 	DECLARE l VARCHAR(20);
 	SELECT calcularPermisos(id) INTO p;
 	SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 	SELECT rol INTO l FROM Usuarios WHERE numSocio=idCastigado;
 	SELECT administración INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 	IF(v=1 AND w='Administrador' AND l='Socio') THEN
 		INSERT INTO ListaPermisos(fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES(CURDATE(), des, sub, 0, 0, ver, reg, acc, idCastigado);
 		INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES(idCastigado, calcularPermisos(idCastigado));
 	ELSEIF(v=1 AND w='Presidente') THEN
 	 	INSERT INTO ListaPermisos(fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES(CURDATE(), des, sub, eli, adm, ver, reg, acc, idCastigado);
 	 	INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES(idCastigado, calcularPermisos(idCastigado));
 	ELSE
 	SIGNAL SQLSTATE '45002' SET MESSAGE_TEXT = 'Operación no soportada';
	END IF;
END //
DELIMITER ;






##### RF-31: Edición de peticiones #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pEditarPeticiones(pNumSocio INT, pPeticionesId INT, pArchivosId INT, pCumplida BOOL, pRespuestaAdministrador VARCHAR(255))
	BEGIN
		IF (fNumSocio(pNumSocio) <> 'Socio') THEN 
			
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
		IF (fNumSocio(pNumSocio) <> 'Socio') THEN 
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
		IF (fNumSocio(pNumSocio) <> 'Socio') THEN 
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
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = "Credenciales incorretas. "; 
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

##### RF-25: Visualización de valoraciones ##### 
DELIMITER // 
CREATE OR REPLACE PROCEDURE pVisualizacionValoraciones(
	pNumSocio INT, 
	pArchivosId INT
)
BEGIN 
	DECLARE vExisteNumSocio BOOL; 
	DECLARE vExisteArchivosId BOOL; 
	
	SELECT COUNT(*) INTO vExisteNumSocio 
	FROM usuarios 
	WHERE numSocio = pNumSocio; 
	
	SELECT COUNT(*) INTO vExisteArchivosId 
	FROM archivos 
	WHERE archivosId = pArchivosId; 
	
	IF vExisteNumSocio = FALSE THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No existe el usuario. '; 
	END IF; 
	
	IF vExisteArchivosId = FALSE THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No existe el archivo que se intenta visualizar. '; 
	
	ELSE
		SELECT reseña, puntuacion 
		FROM valoraciones 
		WHERE archivosId = pArchivosId; 
	END IF; 
END // 
DELIMITER ;

##### RF-24: Valoración de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pValorarArchivo(
    pNumSocio INT,
    pArchivosId INT,
    pPuntuacion INT,
    pReseña VARCHAR(255)
)
BEGIN
    DECLARE vExisteUsuario BOOL;
    DECLARE vExisteArchivo BOOL;

    SELECT COUNT(*) INTO vExisteUsuario
    FROM Usuarios
    WHERE numSocio = pNumSocio;

    SELECT COUNT(*) INTO vExisteArchivo
    FROM Archivos
    WHERE archivosId = pArchivosId AND verificado >= 2;

    IF vExisteUsuario = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario indicado no existe. ';
    ELSEIF vExisteArchivo = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El archivo no existe o aún no está verificado. ';
    ELSEIF pPuntuacion < 0 OR pPuntuacion > 5 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La puntuación debe estar entre 0 y 5. ';
    ELSE
        INSERT INTO Valoraciones (puntuacion, reseña, respuestaAdministrador, fechaValoracion, numSocio, descargador, respondedor, archivosId)
        VALUES (pPuntuacion, pReseña, NULL, CURDATE(), pNumSocio, pNumSocio, 1, pArchivosId);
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
    DECLARE vTienePermisoVerificación BOOL; 
	

	SELECT archivosId INTO vArchivoRechazado 
	FROM Archivos 
	WHERE archivosId=pArchivoId; 

	SELECT COUNT(*) INTO vEsAdmin
	FROM Usuarios 
	WHERE numSocio = pNumSocio AND (rol = 'Administrador' OR rol = 'Presidente'); 

	SELECT verificación INTO vTienePermisoVerificación
	FROM listapermisos 
	WHERE listaPermisosId = calcularPermisos(pNumSocio); 

	IF vArchivoRechazado IS NOT NULL THEN 
		IF vEsAdmin = TRUE AND vTienePermisoVerificación = TRUE THEN 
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

##### RF-26: Edición de valoraciones #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pEditarValoracion(
    pValoracionesId INT,
    pNumSocio INT,
    pRespuestaAdministrador VARCHAR(255),
    pEliminar BOOL
)
BEGIN
    DECLARE vExisteValoracion BOOL;
    DECLARE vEsAdmin BOOL;

    SELECT COUNT(*) INTO vExisteValoracion
    FROM Valoraciones
    WHERE valoracionesId = pValoracionesId;

    SELECT COUNT(*) INTO vEsAdmin
    FROM Usuarios
    WHERE numSocio = pNumSocio AND (rol = 'Administrador' OR rol = 'Presidente');

    IF vExisteValoracion = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La valoración indicada no existe. ';
    ELSEIF vEsAdmin = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores o Presidente. ';
    ELSE

        IF pEliminar = TRUE THEN
            DELETE 
			FROM Valoraciones
            WHERE valoracionesId = pValoracionesId;
        ELSE
            UPDATE Valoraciones
            SET respuestaAdministrador = pRespuestaAdministrador, respondedor = pNumSocio
            WHERE valoracionesId = pValoracionesId;
        END IF;
    END IF;
END //
DELIMITER ;

##### RF-15: Listado de Mentorías #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pListadoMentorias(
    pNumSocio INT,
    pEstado ENUM('programada', 'enCurso', 'finalizada')
)
BEGIN
    DECLARE vEsAdmin BOOL;

    SELECT COUNT(*) INTO vEsAdmin
    FROM Usuarios
    WHERE numSocio = pNumSocio AND (rol = 'Administrador' OR rol = 'Presidente');

    IF vEsAdmin = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores o Presidente.';
    ELSE
        SELECT * 
        FROM Mentorias 
        WHERE (pEstado IS NULL OR estado = pEstado);
    END IF;
END //
DELIMITER ;


##### RF-18: Gestión de roles y permisos de administradores #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pGestionarPermisosAdmin(
    pPresidenteId INT,
    pAdminId INT,
    pDescarga BOOL,
    pSubida BOOL,
    pEliminacion BOOL,
    pAdministracion BOOL,
    pVerificacion BOOL,
    pRegistro BOOL,
    pAcceso BOOL
)
BEGIN
    DECLARE vEsPresidente BOOL;
    DECLARE vEsAdmin BOOL;

    SELECT COUNT(*) INTO vEsPresidente
    FROM Usuarios
    WHERE numSocio = pPresidenteId AND rol = 'Presidente';

    SELECT COUNT(*) INTO vEsAdmin
    FROM Usuarios
    WHERE numSocio = pAdminId AND rol = 'Administrador';

    IF vEsPresidente = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación exclusiva del Presidente. ';
    ELSEIF vEsAdmin = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario indicado no existe o no tiene rol de Administrador. ';
    ELSE

        INSERT INTO ListaPermisos (fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario)
        VALUES (CURDATE(), pDescarga, pSubida, pEliminacion, pAdministracion, pVerificacion, pRegistro, pAcceso, pAdminId);

        INSERT INTO ListaPermisosUsuarios (numSocio, listaPermisosId)
        VALUES (pAdminId, calcularPermisos(pAdminId));
    END IF;
END //
DELIMITER ;

##### RF-03: Consulta de datos de Administrador #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pConsultarDatosAdministrador(
    pPresidenteId INT,
    pNumSocioAdmin INT
)
BEGIN
    DECLARE vEsPresidente BOOL;

    SELECT COUNT(*) INTO vEsPresidente
    FROM Usuarios
    WHERE numSocio = pPresidenteId AND rol = 'Presidente';

    IF vEsPresidente = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para el Presidente. ';
    ELSE
        SELECT numSocio, nombreUsuario, rol, nombre, apellidos, teléfono, dirección, correo
        FROM Usuarios
        WHERE (pNumSocioAdmin IS NULL OR numSocio = pNumSocioAdmin);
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
	fCalcularPermisos(id INT) RETURNS INT
	BEGIN
		RETURN (SELECT MAX(listaPermisosId) FROM ListaPermisos WHERE usuario=id);
	END //
	DELIMITER ;

##### Función fRolUsuario devuelve el rol de un determinado numSocio#####
DELIMITER //
CREATE OR REPLACE FUNCTION
	fRolUsuario(fNumSocio INT) RETURNS ENUM('Socio', 'Administrador', 'Presidente')
	BEGIN
		RETURN (SELECT rol FROM Usuarios WHERE numSocio=fNumSocio);
	END //
	DELIMITER ;

##### RN-04 Renovación de Socios #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
suspensionCuentasSocio()
BEGIN
	IF (MONTH(CURDATE())=9 AND DAY(CURDATE())=1) THEN
		
		INSERT INTO listapermisos (fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario)
		SELECT CURDATE(), lp.descarga, lp.subida, lp.eliminación, lp.administración, lp.verificación, lp.registro, 0, u.numSocio
		FROM usuarios u
		JOIN listapermisos lp ON lp.listaPermisosId=calcularPermisos(u.numSocio) WHERE u.rol='Socio';
	END IF;
END //
DELIMITER ;

##### RN-05 Limpieza de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
limpiezaDeArchivosAntiguos(des INT, umbral DOUBLE)
BEGIN
	IF (MONTH(CURDATE())=9 AND DAY(CURDATE())=1) THEN
		DELETE FROM Archivos WHERE (numDescargas<des OR calcularValorMedio(archivosId)<umbral) AND DATEDIFF(CURDATE(), fechaSubida)>732 ;
	END IF;
END //
DELIMITER ;

##### RN-06: Actualización de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pActualizacionArchivos()
BEGIN

	IF MONTH(CURDATE()) >= 9 AND DAY(CURDATE()) >= 1 THEN
		UPDATE Archivos A, Valoraciones V SET A.numDescargas = 0, V.puntuacion = 0 WHERE A.verificado = 1 AND A.archivosId = V.archivosId;
	
	END IF;
END //
DELIMITER ;


##### RN-08: Borrado de peticiones leídas #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoPeticionesLeidas()
BEGIN 

	DELETE FROM Peticiones WHERE leido = TRUE AND fechaCreacion <= CURDATE() - INTERVAL 2 MONTH;	
END //
DELIMITER ;

##### RN-09: Borrado de peticiones cumplidas #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoPeticionesCumplidad()
BEGIN 

	DELETE FROM peticiones WHERE cumplida = TRUE AND fechaCreacion <= CURDATE() - INTERVAL 1 MONTH;
	
END //
DELIMITER ;





##### Actualización de "estado" de Mentorías #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pActualizacionEstadoMentorias()
BEGIN

	UPDATE Mentorias SET estado = 'programada' WHERE CURDATE() < fechaInicio;
	UPDATE Mentorias SET estado = 'finalizada' WHERE (fechaFin < CURDATE()) AND (fechaFin IS NOT NULL);
	UPDATE Mentorias SET estado = 'enCurso' WHERE ((fechaInicio < CURDATE()) AND (CURDATE() < fechaFin)) OR ((fechaInicio < CURDATE()) AND (fechaFin IS NULL));
	
END //
DELIMITER ;

##### RF-02: Consulta datos de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pConsultarDatosSocios(pAdminId INT, pNombre VARCHAR(255), pApellidos VARCHAR(255))
BEGIN
	
	IF pNombre IS NULL AND pApellidos IS NULL THEN
		SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios;
			
	ELSEIF pNombre IS NULL AND pApellidos IS NOT NULL THEN
		SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.apellidos = pApellidos;
			
	ELSEIF pNombre IS NOT NULL AND pApellidos IS NULL THEN
		SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.nombre = pNombre;
		
	ELSE
		SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo FROM Usuarios U WHERE U.nombre = pNombre AND U.apellidos = pApellidos;
		
	END IF;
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
##### RF-28: Borrado de Valoraciones #####
	DELIMITER //
CREATE OR REPLACE PROCEDURE
 borrarValoracion (id INT, valId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT calcularPermisos(id) INTO p;
 		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 		SELECT administración INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w='Administrador' OR w='Presidente') AND v=1) THEN
 			DELETE FROM Valoraciones WHERE valoracionesId=valId;
 		ELSE
 			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
	END //
DELIMITER ;

			
END//
DELIMITER ;

#####Función que calcula la puntuación media de un archivo#####
DELIMITER //
CREATE OR REPLACE FUNCTION
calcularValorMedio(archId INT) RETURNS DOUBLE
BEGIN
	RETURN (SELECT AVG(puntuacion) FROM Valoraciones WHERE archivosId=archId );
END //
DELIMITER ;
##### getnombreusuario #####
DELIMITER //
CREATE OR REPLACE FUNCTION
	getNombreUsuario(id INT) RETURNS VARCHAR(255)
	BEGIN
		RETURN (SELECT nombreUsuario FROM usuarios 	WHERE numSocio=id);
	END //
DELIMITER ;

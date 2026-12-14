##### Función de calcular antigüedad de usuario#####

DELIMITER //
CREATE OR REPLACE FUNCTION 
fCalcularAntiguedad(id INT) RETURNS INT
BEGIN
	DECLARE w INT;
	DECLARE P DATE;
	SELECT MIN(listaPermisosId) INTO w FROM ListaPermisos WHERE usuario=id;
	SELECT fechaCambio INTO p FROM ListaPermisos WHERE listaPermisosId=w;
	RETURN DATEDIFF(CURDATE(), p);
END //
DELIMITER ;

#### funcion fCalcularPesoNumero
DELIMITER //
CREATE OR REPLACE FUNCTION fCalcularPesoNumero(peso VARCHAR(255)) RETURNS DOUBLE
	BEGIN 
		DECLARE tamano INT;
		DECLARE numeroPeso DOUBLE;
		IF(SUBSTRING(peso,-2)='MB') THEN
			SET numeroPeso = CAST(LEFT(peso, CHAR_LENGTH(peso) - 2) AS DOUBLE);
			IF(numeroPeso>50 OR numeroPeso<=0) THEN 
				SIGNAL SQLSTATE '45048' SET MESSAGE_TEXT = 'Tamaño no permitido';
			END IF;
			
			SET tamano=1000000;
		ELSEIF(SUBSTRING(peso,-2)='KB') THEN
			SET numeroPeso = CAST(LEFT(peso, CHAR_LENGTH(peso) - 2) AS DOUBLE);
			IF(numeroPeso<=0 OR numeroPeso>=1000) THEN 
				SIGNAL SQLSTATE '45048' SET MESSAGE_TEXT = 'Tamaño no permitido';
			END IF;
			SET tamano=1000;
		ELSEIF(SUBSTRING(peso,-1)='B' AND SUBSTRING(peso, -2, 1) >= '0' AND SUBSTRING(peso, -2, 1) <= '9') THEN
			SET numeroPeso = CAST(LEFT(peso, CHAR_LENGTH(peso) - 1) AS DOUBLE);
			IF(numeroPeso<=0 OR numeroPeso>=1000) THEN 
				SIGNAL SQLSTATE '45048' SET MESSAGE_TEXT = 'Tamaño no permitido';
			END IF;
			SET tamano=1;
		ELSE 
			SIGNAL SQLSTATE '45048' SET MESSAGE_TEXT = 'Tamaño no permitido';
		END IF;
		
		RETURN numeroPeso*tamano;
		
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

##### Función fCalcularPermisos te devuelve el id de listaPermisos mas reciente dado un numSocio #####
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
	fGetNombreUsuario(id INT) RETURNS VARCHAR(255)
	BEGIN
		RETURN (SELECT nombreUsuario FROM Usuarios 	WHERE numSocio=id);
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
 	SELECT fCalcularPermisos(i) INTO p ;
	SET w = fRolUsuario(n);
	SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId =p;
 	IF(w!=r AND v=1 AND w <> 'Presidente') THEN # hay que poner insert, y meter listaPermisosId
 		IF r='Socio' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(), 1,1,0,0,0,0,1,n) ;
 				UPDATE Usuarios SET rol='Socio' WHERE numSocio=n;
 		ELSEIF r='Administrador' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(),1,1,0,1,1,1,1,n) ;
 				UPDATE Usuarios SET rol='Administrador' WHERE numSocio=n;
		ELSEIF r='Presidente' THEN INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(),1,1,1,1,1,1,1,n) ;
				UPDATE Usuarios SET rol='Presidente' WHERE numSocio=n;
		END IF;
		INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES (n, LAST_INSERT_ID());
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		
	END IF;
END//
DELIMITER ;

##### RF-01: Registro de Usuarios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pRegistrarSocio(pAdminId INT, pNombreUsuario VARCHAR(255), pContrasena VARCHAR(255), pNombre VARCHAR(255), pApellidos VARCHAR(255), pTelefono INT, pDireccion VARCHAR(255), pCorreo VARCHAR(255))
BEGIN
	DECLARE idNuevoUsuario INT;
	IF 'Socio' <> fRolUsuario(pAdminId) THEN
		INSERT INTO Usuarios(nombreUsuario, contrasena, rol, nombre, apellidos, telefono, direccion, correo)
		VALUES (pNombreUsuario, pContrasena, 'Socio', pNombre, pApellidos, pTelefono, pDireccion, pCorreo);
		SET idNuevoUsuario = LAST_INSERT_ID();
 		INSERT INTO ListaPermisos( fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(), 1,1,0,0,0,0,1,idNuevoUsuario) ;
		INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES (idNuevoUsuario , LAST_INSERT_ID());

 		
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		
	END IF;
END //
DELIMITER ;

##### RF-02: Consulta datos de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pConsultarDatosSocios(pNumSocio INT, pNombre VARCHAR(255), pApellidos VARCHAR(255))
BEGIN
	IF (pNombre = (SELECT nombre FROM Usuarios WHERE pNumSocio = numSocio) AND pApellidos = (SELECT apellidos FROM Usuarios WHERE pNumSocio = numSocio)) THEN

		SELECT * FROM Usuarios WHERE pNumSocio = numSocio;
	ELSEIF (fRolUsuario(pNumSocio) <> 'Socio') THEN
		IF pNombre IS NULL AND pApellidos IS NULL THEN
			SELECT * FROM verUsuariosComoSocio;
			
		ELSEIF pNombre IS NULL AND pApellidos IS NOT NULL THEN
			SELECT * FROM verUsuariosComoSocio U WHERE U.apellidos = pApellidos;
			
		ELSEIF pNombre IS NOT NULL AND pApellidos IS NULL THEN
			SELECT * FROM verUsuariosComoSocio U WHERE U.nombre = pNombre;
		
		ELSE
			SELECT * FROM verUsuariosComoSocio U WHERE U.nombre = pNombre AND U.apellidos = pApellidos;
		
		END IF;
	ELSE 
		SIGNAL SQLSTATE '45050' SET MESSAGE_TEXT = 'No tiene permiso para consultar los datos de otros usuarios';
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
    IF fRolUsuario(pPresidenteId) = 'Presidente' THEN
        IF(pNumSocioAdmin IS NULL) THEN
        	SELECT *
        	FROM verUsuariosComoAdmin;
		ELSE
			SELECT *
        	FROM verUsuariosComoAdmin
        	WHERE numSocio = pNumSocioAdmin;
		END IF;
    ELSE
    	SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Operación reservada para el Presidente. ';
    	
    END IF;
END //
DELIMITER ;

##### RF-04: Borrado de socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoDeSocios(pPresidenteId INT, pUsuarioId INT)
BEGIN
	
	IF fRolUsuario(pPresidenteId) = 'Presidente' THEN 
		DELETE FROM Usuarios WHERE numSocio = pUsuarioId;
	
	ELSE
		SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Operación reservada para el presidente';
	
	END IF;

END //
DELIMITER ;

##### RF-05: Edición de usuarios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pEditarUsuario(pAdminId INT, pUsuarioId INT, pNombreUsuario VARCHAR(255), pContrasena VARCHAR(255),
pNombre VARCHAR(255), pApellidos VARCHAR(255), pTelefono INT, pDireccion VARCHAR(255), pCorreo VARCHAR(255))
BEGIN
	IF (fRolUsuario(pAdminId) <> 'Socio' AND (fRolUsuario(pUsuarioId)='Socio')) THEN
		UPDATE Usuarios
			SET nombreUsuario = pNombreUsuario,
			    contrasena = pContrasena,
			    rol = 'Socio',
			    nombre = pNombre,
			    apellidos = pApellidos,
			    telefono = pTelefono,
			    direccion = pDireccion,
			    correo = pCorreo
			WHERE numSocio = pUsuarioId;
			
	ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para administradores';
		
	END IF;
END //
DELIMITER ;

##### RF-06: Login de Usuarios. #####
DELIMITER // 
CREATE OR REPLACE PROCEDURE pLoginUsuario(
	pNombreUsuario VARCHAR(255), 
	pContrasena VARCHAR(255)
)
BEGIN 
	DECLARE vNumSocio INT;
	DECLARE vPermisoId INT; 
	DECLARE vAcceso BOOL; 

	SELECT numSocio INTO vNumSocio 
	FROM Usuarios
	WHERE nombreUsuario=pNombreUsuario AND contrasena=pContrasena; 

	IF vNumSocio IS NULL THEN 
		SIGNAL SQLSTATE '45004' SET MESSAGE_TEXT = 'Credenciales incorrectas'; 
	ELSE 

		SET vPermisoId = fCalcularPermisos(vNumSocio); 
		SELECT acceso INTO vAcceso 
		FROM ListaPermisos 
		WHERE ListaPermisosId = vPermisoId; 
		
		IF vAcceso = 1 THEN 
			SELECT vNumSocio AS numSocio, pNombreUsuario AS usuario, 'Sesión iniciada. ' AS mensaje; 
		ELSE 
			SIGNAL SQLSTATE '45005' SET MESSAGE_TEXT = 'No tiene permiso de acceso al sistema. '; 
		END IF; 
	END IF; 
END // 
DELIMITER ; 

##### RF-07 Subida de Archivos #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
pSubirArchivo (id INT, forma ENUM('.pdf', '.doc', '.zip', '.png', '.jpg', '.md', '.txt', '.py', '.java'),peso VARCHAR(255), asignatura INT, enlace VARCHAR(255), clase ENUM('Boletín', 'Teoría', 'Examen'))
BEGIN
	DECLARE v BOOL;
	DECLARE w BOOL;
	DECLARE p INT;
	SELECT fCalcularPermisos(id) INTO p;
	SELECT subida INTO v FROM ListaPermisos WHERE listaPermisosId=p;
	SELECT acceso INTO w FROM ListaPermisos WHERE listaPermisosId=p;
	IF(v=1 AND w=1) AND (fCalcularAntiguedad(id)>7 OR fRolUsuario(id)<>'Socio') THEN
		DO fCalcularPesoNumero(peso);
		INSERT INTO Archivos (fechaSubida, formato, direccionArchivo, tamano, numDescargas, verificado, tipo, asignaturasId, subidor, editor) VALUES(CURDATE(), forma, enlace, peso, 0, 0, clase, asignatura, id, NULL);
	ELSE
		SIGNAL SQLSTATE '45002' SET MESSAGE_TEXT = 'Operación no válida';
	END IF;
END //
DELIMITER ;

##### RF-08 Revisión de Archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
pRevisarArchivo(id INT, archId INT)
	BEGIN DECLARE w VARCHAR(20);
		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
		IF(w='Administrador' OR w='Presidente') THEN
			SELECT * FROM verArchivosComoAdmin WHERE  archivosId=archId;
		ELSE
			SELECT * FROM verArchivosComoSocio WHERE  archivosId=archId;
		END IF;
	END //
DELIMITER ;

##### RF-09 Verificación de Archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
pVerificarArchivo(id INT, archId INT )
BEGIN
	DECLARE w VARCHAR(20);
	DECLARE v BOOL;
	DECLARE p INT;
		SELECT fCalcularPermisos(id) INTO p;
		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
		SELECT verificacion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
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
 pBorrarArchivo (id INT, archId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT fCalcularPermisos(id) INTO p;
 		SET w = fRolUsuario(id);
 		SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w = 'Administrador' OR w = 'Presidente') AND v=1) THEN
 			DELETE FROM Archivos WHERE archivosId=archId;
 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
	END //
DELIMITER ;

##### RF-11 Retirada de Archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
 pRetirarArchivo (id INT, archId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT fCalcularPermisos(id) INTO p;
 		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 		SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w='Administrador' OR w='Presidente') AND v=1) THEN
 			DELETE FROM UsuariosArchivos WHERE revisado = archId;
 			UPDATE Archivos SET verificado=0 WHERE archivosId=archId;
			DELETE FROM Rechazos WHERE archivosId = archId;
 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
	END //
DELIMITER ;

#####RF-13 Descarga de Archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
pDescargarArchivo(id INT, archId INT, valorar BOOL, resena VARCHAR(255), puntos INT)
BEGIN
 	DECLARE v BOOL;
 	DECLARE p INT;
 	SELECT fCalcularPermisos(id) INTO p;
	SELECT descarga INTO v FROM ListaPermisos WHERE listaPermisosId=p;
	IF(v=1) THEN
		UPDATE Archivos SET numDescargas=numDescargas+1 WHERE archivosId=archId;
		IF(valorar=1) THEN
			CALL pValorarArchivo(id, archId, puntos, resena);
		END IF;
	ELSE
	SIGNAL SQLSTATE '45002' SET MESSAGE_TEXT = 'Operación no Válida';
	END IF;
END //
DELIMITER ;

##### RF-14: Creación de Metorias #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pCreacionMentorias(pAdminId INT, pMentorId INT, pMentoradoId INT, pFechaInicio DATE, pFechaFin DATE, pAsignaturaId INT)
BEGIN

	DECLARE vEstado ENUM('programada','enCurso', 'finalizada');

	IF fRolUsuario(pAdminId) <> 'Socio' THEN
	
		IF CURDATE() < pFechaInicio THEN
			SET vEstado = 'programada';
			
		ELSEIF CURDATE() >= pFechaFin AND pFechaFin IS NOT NULL THEN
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

##### RF-15: Listado de Mentorias #####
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

##### RF-16 Edición de Mentorias #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
pEditarMentorias(id INT, mentId INT, fecha DATE)
BEGIN
DECLARE w VARCHAR(20);
DECLARE v BOOL;
DECLARE p INT;
SELECT fCalcularPermisos(id) INTO p;		
SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF(v=1 AND (w='Presidente' OR w='Administrador') AND 'finalizada' <> (SELECT estado FROM Mentorias WHERE MentoriasId = mentId )) THEN 
 			UPDATE Mentorias SET fechaFin=fecha WHERE MentoriasId=mentId;
 		 		ELSE
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
	END IF;
END //
DELIMITER ;

##### RF-17 Gestión de Roles y Permisos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
pGestionarPermisos(id INT, idCastigado INT, des BOOL, sub BOOL, eli BOOL, adm BOOL, ver BOOL, reg BOOL, acc BOOL)
BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 	DECLARE l VARCHAR(20);
 	SELECT fCalcularPermisos(id) INTO p;
 	SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 	SELECT rol INTO l FROM Usuarios WHERE numSocio=idCastigado;
 	SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 	IF(v=1 AND w='Administrador' AND l='Socio') THEN
 		INSERT INTO ListaPermisos(fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(), des, sub, 0, 0, ver, reg, acc, idCastigado);
 		INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES(idCastigado, fCalcularPermisos(idCastigado));
 	ELSEIF(v=1 AND w='Presidente') THEN
 	 	INSERT INTO ListaPermisos(fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario) VALUES(CURDATE(), des, sub, eli, adm, ver, reg, acc, idCastigado);
 	 	INSERT INTO ListaPermisosUsuarios(numSocio, listaPermisosId) VALUES(idCastigado, fCalcularPermisos(idCastigado));
 	ELSE
 	SIGNAL SQLSTATE '45002' SET MESSAGE_TEXT = 'Operación no Válida';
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
        SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Operación exclusiva del Presidente. ';
    ELSEIF vEsAdmin = FALSE THEN
        SIGNAL SQLSTATE '45067' SET MESSAGE_TEXT = 'El usuario indicado no existe o no tiene rol de Administrador. ';
    ELSE

        INSERT INTO ListaPermisos (fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario)
        VALUES (CURDATE(), pDescarga, pSubida, pEliminacion, pAdministracion, pVerificacion, pRegistro, pAcceso, pAdminId);

        INSERT INTO ListaPermisosUsuarios (numSocio, listaPermisosId)
        VALUES (pAdminId, fCalcularPermisos(pAdminId));
    END IF;
END //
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

##### RF-22: Creación de asignaturas #####

DELIMITER //

CREATE OR REPLACE PROCEDURE
	pCrearAsignatura(pNumSocio INT, pNombreAsignatura VARCHAR(255), pTitulacion VARCHAR(255), pAnoCarrera INT)
	BEGIN
		IF (fRolUsuario(pNumSocio) <> 'Socio') THEN 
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
		IF (fRolUsuario(pNumSocio) <> 'Socio') THEN 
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

##### RF-24: Valoración de archivos #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pValorarArchivo(
    pNumSocio INT,
    pArchivosId INT,
    pPuntuacion INT,
    pResena VARCHAR(255)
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
        SIGNAL SQLSTATE '45006' SET MESSAGE_TEXT = 'El usuario indicado no existe. ';
    ELSEIF vExisteArchivo = FALSE THEN
        SIGNAL SQLSTATE '45007' SET MESSAGE_TEXT = 'El archivo no existe o aún no esta verificado. ';
    ELSEIF pPuntuacion < 0 OR pPuntuacion > 5 THEN
        SIGNAL SQLSTATE '45008' SET MESSAGE_TEXT = 'La puntuación debe estar entre 0 y 5. ';
    ELSE
        INSERT INTO Valoraciones (puntuacion, resena, respuestaAdministrador, fechaValoracion, descargador, respondedor, archivosId)
        VALUES (pPuntuacion, pResena, NULL, CURDATE(), pNumSocio, NULL, pArchivosId);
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
	FROM Usuarios 
	WHERE numSocio = pNumSocio; 
	
	SELECT COUNT(*) INTO vExisteArchivosId 
	FROM Archivos 
	WHERE archivosId = pArchivosId; 
	
	IF vExisteNumSocio = FALSE THEN 
		SIGNAL SQLSTATE '45006' SET MESSAGE_TEXT = 'No existe el usuario. '; 
	END IF; 
	
	IF vExisteArchivosId = FALSE THEN 
		SIGNAL SQLSTATE '45007' SET MESSAGE_TEXT = 'No existe el archivo que se intenta visualizar. '; 
	
	ELSE
		SELECT resena, puntuacion 
		FROM Valoraciones 
		WHERE archivosId = pArchivosId; 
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
        SIGNAL SQLSTATE '45011' SET MESSAGE_TEXT = 'La valoración indicada no existe. ';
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

##### RF-28: Borrado de Valoraciones #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
 pBorrarValoracion (id INT, valId INT)
 BEGIN
 	DECLARE w VARCHAR(20);
 	DECLARE v BOOL;
 	DECLARE p INT;
 		SELECT fCalcularPermisos(id) INTO p;
 		SELECT rol INTO w FROM Usuarios WHERE numSocio=id;
 		SELECT administracion INTO v FROM ListaPermisos WHERE listaPermisosId=p;
 		IF((w='Administrador' OR w='Presidente') AND v=1) THEN
 			DELETE FROM Valoraciones WHERE valoracionesId=valId;
 		ELSE
 			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
		END IF;
END //
DELIMITER ;

##### RF-29: Petición de archivos #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pPeticion(pNumSocio INT, pAsunto VARCHAR(255),pMensajeUsuario VARCHAR(255), pFormato VARCHAR(255), pNombreAsignatura VARCHAR(255))
	BEGIN
		INSERT INTO Peticiones (asunto, mensajeUsuario, formato, peticionador,asignaturasId)
		VALUES (pAsunto, pMensajeUsuario, pFormato,pNumSocio,fAsignaturasId(pNombreAsignatura));
		INSERT INTO UsuariosPeticiones (numSocio,peticionesId)
		VALUES (pNumSocio,LAST_INSERT_ID());
				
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

##### RF-31: Edición de peticiones #####
DELIMITER //

CREATE OR REPLACE PROCEDURE
	pEditarPeticiones(pNumSocio INT, pPeticionesId INT, pArchivosId INT, pCumplida BOOL, pRespuestaAdministrador VARCHAR(255))
	BEGIN
		IF (fRolUsuario(pNumSocio) <> 'Socio') THEN 
			
			IF (pCumplida IS NULL) THEN
				SET pCumplida = FALSE;
			END IF;
		
			UPDATE Peticiones
			SET archivosId = pArchivosId, cumplida = pCumplida, respuestaAdministrador = pRespuestaAdministrador
			WHERE peticionesId = pPeticionesId;
		
			IF NOT EXISTS ( SELECT usuariosPeticionesId FROM UsuariosPeticiones WHERE numSocio = pNumSocio AND peticionesId = pPeticionesId) THEN
				INSERT INTO UsuariosPeticiones (numSocio, peticionesId)
				VALUES (pNumSocio, pPeticionesId);
			END IF;
			
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación reservada para Administradores';
				
			
		END IF;
				
END//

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
    DECLARE vTienePermisoVerificacion BOOL; 
	

	SELECT archivosId INTO vArchivoRechazado 
	FROM Archivos 
	WHERE archivosId=pArchivoId; 

	SELECT COUNT(*) INTO vEsAdmin
	FROM Usuarios 
	WHERE numSocio = pNumSocio AND (rol = 'Administrador' OR rol = 'Presidente'); 

	SELECT verificacion INTO vTienePermisoVerificacion
	FROM ListaPermisos 
	WHERE listaPermisosId = fCalcularPermisos(pNumSocio); 

	IF vArchivoRechazado IS NOT NULL THEN 
		IF vEsAdmin = TRUE AND vTienePermisoVerificacion = TRUE THEN 
			INSERT INTO Rechazos(razon, numSocio, archivosId) 
				VALUES (pRazon, pNumSocio, pArchivoId); 
				
				UPDATE Archivos 
				SET verificado = verificado -1
				WHERE archivosId = pArchivoId; 
		ELSE 
			SIGNAL SQLSTATE '45009' SET MESSAGE_TEXT = 'No tiene permiso para redactar un rechazo. '; 
		END IF; 
	ELSE 
		SIGNAL SQLSTATE '45010' SET MESSAGE_TEXT = 'El archivo no existe. '; 
	END IF; 
END // 
DELIMITER ; 

##### RF-33: Consulta de rechazos #####

DELIMITER //

CREATE OR REPLACE PROCEDURE
	pConsultarRechazo(pNumSocio INT, pRechazosId INT)
	BEGIN
		IF ((SELECT rol FROM Usuarios WHERE numSocio = pNumSocio) <> 'Socio' OR pNumSocio = (SELECT subidor FROM Rechazos r INNER JOIN Archivos a ON a.archivosId = r.archivosId WHERE r.rechazosId = pRechazosId)) THEN
			SELECT *
			FROM Rechazos
			WHERE rechazosId = pRechazosId;
		
		ELSE
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Operación no permitida';
			
		END IF;
END //
DELIMITER ;

##### RN-04 Renovación de Socios #####
DELIMITER //
CREATE OR REPLACE PROCEDURE
suspensionCuentasSocio()
BEGIN
	IF (MONTH(CURDATE())=9 AND DAY(CURDATE())=1) THEN
		
		INSERT INTO ListaPermisos (fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario)
		SELECT CURDATE(), lp.descarga, lp.subida, lp.eliminacion, lp.administracion, lp.verificacion, lp.registro, 0, u.numSocio
		FROM Usuarios u
		JOIN ListaPermisos lp ON lp.listaPermisosId=fCalcularPermisos(u.numSocio)
		WHERE u.rol='Socio';
		
		INSERT INTO ListaPermisosUsuarios (numSocio, listaPermisosId)
		SELECT u.numSocio, fCalcularPermisos(u.numSocio)
		FROM Usuarios u
		WHERE u.rol = 'Socio' AND fCalcularPermisos(u.numSocio) IS NOT NULL;
		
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
CREATE OR REPLACE PROCEDURE pActualizacionArchivos(pNumSocio INT)
BEGIN

	IF (MONTH(CURDATE()) = 9 AND DAY(CURDATE()) >= 1) AND (fRolUsuario(pNumSocio) = 'Presidente') THEN
		UPDATE Archivos A, Valoraciones V SET V.puntuacion = 0 WHERE A.archivosId = V.archivosId AND verificado >= 2;
		UPDATE Archivos A SET A.numDescargas = 0 WHERE verificado >= 2;
	END IF;
END //
DELIMITER ;

##### RN-08: Borrado de peticiones leidas #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoPeticionesLeidas()
BEGIN 

	DELETE FROM Peticiones WHERE leido = TRUE AND fechaCreacion <= CURDATE() - INTERVAL 2 MONTH;	
END //
DELIMITER ;

##### RN-09: Borrado de peticiones cumplidas #####
DELIMITER //
CREATE OR REPLACE PROCEDURE pBorradoPeticionesCumplidas()
BEGIN 

	DELETE FROM Peticiones WHERE cumplida = TRUE AND fechaCreacion <= CURDATE() - INTERVAL 1 MONTH;
	
END //
DELIMITER ;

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

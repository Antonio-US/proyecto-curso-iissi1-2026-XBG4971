#### Ver usuarios como socio #####

CREATE OR REPLACE VIEW verUsuariosComoSocio AS
SELECT numSocio, nombreUsuario, nombre, apellidos, telefono, direccion, correo
FROM Usuarios;

CREATE OR REPLACE VIEW verUsuariosComoAdmin AS
SELECT numSocio, nombreUsuario, rol, nombre, apellidos, telefono, direccion, correo
FROM Usuarios;


##### Ver archivos como administrador (rf12)#####
CREATE OR REPLACE VIEW verArchivosComoAdmin AS
SELECT
		a.archivosId,
		a.direccionArchivo AS nombre,
		a.formato AS extension,
		a.tamano AS peso,
		a.tipo AS archivo,
		a.fechaSubida AS fecha,
		fGetNombreUsuario(subidor) AS propietario,
		asig.nombreAsignatura AS asignat,
		asig.titulacion AS grado,
		asig.anoCarrera AS ano,
		a.numDescargas AS descargas,
		a.verificado AS comprobaciones
FROM 
		Archivos a
JOIN  Asignaturas asig ON a.asignaturasId=asig.asignaturasId;



##### Ver archivos como socio (rf12)#####
CREATE OR REPLACE VIEW verArchivosComoSocio AS
SELECT
		archivosId,
		nombre,
		extension,
		peso,
		archivo,
		fecha,
		propietario,
		asignat,
		grado,
		ano,
		descargas
FROM 
		verArchivosComoAdmin
WHERE comprobaciones>=2;

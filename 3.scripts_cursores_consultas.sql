##### Ver archivos como socio #####
CREATE OR REPLACE VIEW verArchivosComoSocio AS
SELECT
		a.archivosId,
		a.direccionArchivo AS nombre,
		a.formato AS extensión,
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
		a.formato AS extensión,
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

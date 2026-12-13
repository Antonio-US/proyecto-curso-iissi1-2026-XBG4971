DROP TABLE IF EXISTS UsuariosArchivos;
DROP TABLE IF EXISTS UsuariosPeticiones;
DROP TABLE IF EXISTS Peticiones;
DROP TABLE IF EXISTS ListaPermisosUsuarios;
DROP TABLE IF EXISTS UsuariosUsuarios;
DROP TABLE IF EXISTS Valoraciones;
DROP TABLE IF EXISTS ArchivosMentorias;
DROP TABLE IF EXISTS Mentorias;
DROP TABLE IF EXISTS Rechazos;
DROP TABLE IF EXISTS Archivos;
DROP TABLE IF EXISTS Asignaturas;
DROP TABLE IF EXISTS ListaPermisos;
DROP TABLE IF EXISTS Usuarios;


CREATE TABLE Usuarios(
  numSocio INT NOT NULL AUTO_INCREMENT,
  nombreUsuario VARCHAR(255) NOT NULL,
  contraseña VARCHAR(255) NOT NULL,
  rol ENUM('Socio', 'Administrador', 'Presidente') NOT NULL DEFAULT 'Socio',
  nombre VARCHAR(255) NOT NULL,
  apellidos VARCHAR(255) NOT NULL,
  telefono INT NOT NULL,
  direccion VARCHAR(255) NOT NULL,
  correo VARCHAR(255) NOT NULL,
  CHECK(correo LIKE '%_@_%._%'),
  CONSTRAINT telefonosValidos CHECK(telefono >= 600000000 AND telefono <= 999999999),
  CONSTRAINT contraseñaValida CHECK(CHAR_LENGTH(contraseña) >= 8),
  PRIMARY KEY(numSocio),
  UNIQUE(correo),
  UNIQUE(telefono)
);


CREATE TABLE ListaPermisos(
  listaPermisosId INT NOT NULL AUTO_INCREMENT,
  fechaCambio DATE NOT NULL DEFAULT CURDATE(),
  descarga BOOL NOT NULL DEFAULT 1,
  subida BOOL NOT NULL DEFAULT 0,
  eliminacion BOOL NOT NULL DEFAULT 0, 
  administracion BOOL NOT NULL DEFAULT 0,
  verificacion BOOL NOT NULL DEFAULT 0,
  registro BOOL NOT NULL DEFAULT 0,
  acceso BOOL NOT NULL DEFAULT 1,
  usuario INT NOT NULL,

  PRIMARY KEY(ListaPermisosId),
  FOREIGN KEY(usuario) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE
);


CREATE TABLE Asignaturas(
  asignaturasId INT NOT NULL AUTO_INCREMENT,
  nombreAsignatura VARCHAR(255) NOT NULL,
  titulacion VARCHAR(255) NOT NULL,
  anoCarrera INT NOT NULL,
  CHECK (anoCarrera>=1 AND anoCarrera<=4),
  PRIMARY KEY(asignaturasId)
);


CREATE TABLE Archivos(
  archivosId INT NOT NULL AUTO_INCREMENT,
  fechaSubida DATE NOT NULL, 
  formato ENUM('.pdf', '.doc', '.zip', 'png', '.jpg', '.md', '.txt', '.py', '.java') NOT NULL,
  direccionArchivo VARCHAR(255) NOT NULL,
  tamaño VARCHAR(255) NOT NULL, 
  numDescargas INT NOT NULL DEFAULT 0,
  verificado INT NOT NULL DEFAULT 0,
  tipo ENUM('Boletín', 'Teoría', 'Examen') NOT NULL,
  asignaturasId INT NOT NULL,
  subidor INT NOT NULL,
  editor INT,

  CHECK(numDescargas >= 0),
  PRIMARY KEY(archivosId),
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId),
  FOREIGN KEY(subidor) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(editor) REFERENCES Usuarios(numSocio)
		ON DELETE SET NULL
);


CREATE TABLE Rechazos(
  rechazosId INT NOT NULL AUTO_INCREMENT,
  razon VARCHAR(255) NOT NULL,
  numSocio INT NOT NULL,
  archivosId INT NOT NULL,

  PRIMARY KEY(rechazosId),
  FOREIGN KEY(numSocio) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE CASCADE,
  UNIQUE(numSocio, archivosId),
  CHECK(razon <> '')
);


CREATE TABLE Mentorias(
  mentoriasId INT NOT NULL AUTO_INCREMENT,
  fechaFin DATE ,
  fechaInicio DATE NOT NULL,
  asignaturasId INT NOT NULL,
  usuarioMentor INT NOT NULL,
  usuarioMentorado INT NOT NULL,
  estado ENUM ('programada','enCurso', 'finalizada'),
  CONSTRAINT fecha CHECK(fechaInicio <= fechaFin),
  CHECK(usuarioMentor <> usuarioMentorado),
  PRIMARY KEY(mentoriasId),
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId),
  FOREIGN KEY(usuarioMentor) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(usuarioMentorado) REFERENCES Usuarios(numSocio)
);


CREATE TABLE ArchivosMentorias(
  archivosMentoriasId INT NOT NULL AUTO_INCREMENT,
  archivosId INT NOT NULL,
  mentoriasId INT NOT NULL,
  PRIMARY KEY(archivosMentoriasId),
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE CASCADE,
  FOREIGN KEY(mentoriasId) REFERENCES Mentorias(mentoriasId)
		ON DELETE CASCADE,
  UNIQUE(archivosId, mentoriasId)
);


CREATE TABLE Valoraciones(
  valoracionesId INT NOT NULL AUTO_INCREMENT,
  puntuacion INT NOT NULL,
  reseña VARCHAR(255) ,
  respuestaAdministrador VARCHAR(255),
  fechaValoracion DATE NOT NULL,
  numSocio INT NOT NULL,
  descargador INT NOT NULL,
  respondedor INT,
  archivosId INT NOT NULL,
  CHECK(puntuacion<6 AND puntuacion>=0),
  CONSTRAINT camposNoVacios CHECK(reseña <> '' AND respuestaAdministrador <> ''),
  PRIMARY KEY(valoracionesId),
  FOREIGN KEY(descargador) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(respondedor) REFERENCES Usuarios(numSocio)
ON DELETE SET NULL,
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE CASCADE,
  UNIQUE(descargador, respondedor, archivosId)
);



CREATE TABLE Peticiones(
  peticionesId INT NOT NULL AUTO_INCREMENT,
  asunto VARCHAR(255) NOT NULL,
  mensajeUsuario VARCHAR(255) NOT NULL,
  formato ENUM('.pdf', '.doc', '.zip', 'png', '.jpg', '.md', '.txt', '.py', '.java') NOT NULL,
  leido BOOL DEFAULT 0 NOT NULL,
  respuestaAdministrador VARCHAR(255),
  fechaCreacion DATE NOT NULL DEFAULT CURDATE(),
  cumplida BOOL DEFAULT 0 NOT NULL,
  peticionador INT NOT NULL,
  archivosId INT,
  asignaturasId INT NOT NULL,

  PRIMARY KEY(peticionesId),
  FOREIGN KEY(peticionador) REFERENCES Usuarios(numSocio)
ON DELETE CASCADE,
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE SET NULL,
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId),
  CONSTRAINT camposNoVacios CHECK(asunto <> '' AND mensajeUsuario <> '' AND formato <> '' AND respuestaAdministrador <> '')
);


CREATE TABLE UsuariosPeticiones(
  usuariosPeticionesId INT NOT NULL AUTO_INCREMENT,
  numSocio INT NOT NULL,
  peticionesId INT NOT NULL,

  PRIMARY KEY(usuariosPeticionesId),
  FOREIGN KEY(numSocio) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(peticionesId) REFERENCES Peticiones(peticionesId)
		ON DELETE CASCADE,
  UNIQUE(numSocio, peticionesId)
);



CREATE TABLE ListaPermisosUsuarios(
  listaPermisosUsuariosId INT NOT NULL AUTO_INCREMENT,
  numSocio INT NOT NULL,
  listaPermisosId INT NOT NULL,

 PRIMARY KEY(listaPermisosUsuariosId),
  FOREIGN KEY(numSocio) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(listaPermisosId) REFERENCES ListaPermisos(listaPermisosId)
		ON DELETE CASCADE,
  UNIQUE(numSocio, listaPermisosId)
);



CREATE TABLE UsuariosUsuarios(
  usuariosUsuariosId INT NOT NULL AUTO_INCREMENT,
  editor INT NOT NULL,
  editado INT NOT NULL,
 
  PRIMARY KEY(usuariosUsuariosId),
  FOREIGN KEY(editor) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(editado) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  UNIQUE(editor, editado),
   CONSTRAINT distintos CHECK(editor <> editado)
);

CREATE TABLE UsuariosArchivos(
	usuariosArchivosId INT NOT NULL AUTO_INCREMENT,
	revisor INT NOT NULL,
	revisado INT NOT NULL,
	PRIMARY KEY(usuariosArchivosId),
	FOREIGN KEY(revisor) REFERENCES Usuarios(numSocio)
	ON DELETE CASCADE,
	FOREIGN KEY(revisado) REFERENCES Archivos(archivosId)
	ON DELETE CASCADE,
	UNIQUE(revisor, revisado)
);

INSERT INTO Usuarios (numSocio, nombreUsuario, contraseña, rol, nombre, apellidos, telefono, direccion, correo)
VALUES (-1, '[borrado]', '[borrado]', 'Socio', '[borrado]', '[borrado]', 600000000, '[borrado]', '[borrado]@[borrado].[borrado]');

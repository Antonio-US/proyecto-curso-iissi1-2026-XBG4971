DROP TABLE IF EXISTS Peticiones;
DROP TABLE IF EXISTS ListaPermisosUsuarios;
DROP TABLE IF EXISTS UsuariosUsuarios;
DROP TABLE IF EXISTS UsuariosPeticiones;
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
  fechaAntigüedad DATE NOT NULL,
  rol ENUM('Socio', 'Administrador', 'Presidente', 'Técnico') NOT NULL,
  nombre VARCHAR(255) NOT NULL,
  apellidos VARCHAR(255) NOT NULL,
  teléfono INT NOT NULL,
  dirección VARCHAR(255) NOT NULL,
  correo VARCHAR(255) NOT NULL,
  PRIMARY KEY(numSocio),
  UNIQUE(correo),
  UNIQUE(teléfono)
  CHECK(correo LIKE '%_@_%._%')
  CONSTRAINT telefonosValidos CHECK(teléfono >= 600000000 AND teléfono <= 999999999)
  CONSTRAINT contraseñaValida CHECK(CHAR_LENGTH(contraseña) <= 8)
);






CREATE TABLE ListaPermisos(
  listaPermisosId INT NOT NULL AUTO_INCREMENT,
  fechaCambio DATE NOT NULL,
  descarga BOOL NOT NULL,
  subida BOOL NOT NULL,
  eliminación BOOL NOT NULL,
  administración BOOL NOT NULL,
  verificación BOOL NOT NULL,
  registro BOOL NOT NULL,
  acceso BOOL NOT NULL,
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
  PRIMARY KEY(asignaturasId)
  CHECK(anoCarrera BETWEEN 1 AND 4)
);





CREATE TABLE Archivos(
  archivosId INT NOT NULL AUTO_INCREMENT,
  fechaSubida DATE NOT NULL,
  formato VARCHAR(255) NOT NULL,
  direccionArchivo VARCHAR(255) NOT NULL,
  tamaño VARCHAR(255) NOT NULL,
  numDescargas INT NOT NULL,
  verificado BOOL NOT NULL,
  asignaturasId INT NOT NULL,
  subidor INT NOT NULL,
  editor INT,
  revisor INT,
  PRIMARY KEY(archivosId),
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId),
  FOREIGN KEY(subidor) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(editor) REFERENCES Usuarios(numSocio)
		ON DELETE SET NULL,
  FOREIGN KEY(revisor) REFERENCES Usuarios(numSocio)
		ON DELETE SET NULL
  CHECK(numDescargas >= 0)
  CHECK(formato IN ('.pdf', '.doc', '.pptx', '.zip')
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
  UNIQUE(numSocio, archivosId)
  CHECK(razon <> '')
);






CREATE TABLE Mentorias(
  mentoriasId INT NOT NULL AUTO_INCREMENT,
  fechaFin DATE NOT NULL,
  fechaInicio DATE NOT NULL,
  asignaturasId INT NOT NULL,
  usuarioMentor INT NOT NULL,
  usuarioMentorado INT NOT NULL,
PRIMARY KEY(mentoriasId),
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId),
  FOREIGN KEY(usuarioMentor) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(usuarioMentorado) REFERENCES Usuarios(numSocio)
  CONSTRAINT fecha CHECK(fechaInicio <= fechaFin)
  CHECK(usuarioMentor <> usuarioMentorado)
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
  reseña VARCHAR(255) NOT NULL,
  respuestaAdministrador VARCHAR(255),
  numSocio INT NOT NULL,
  descargador INT NOT NULL,
  respondedor INT NOT NULL,
  archivosId INT NOT NULL,
  PRIMARY KEY(valoracionesId),
  FOREIGN KEY(descargador) REFERENCES Usuarios(numSocio)
		ON DELETE CASCADE,
  FOREIGN KEY(respondedor) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE CASCADE,
  UNIQUE(descargador, respondedor, archivosId)
  CONSTRAINT puntuacionValida CHECK(puntuacion BETWEEN 1 AND 5)
  CONSTRAINT camposNoVacios CHECK(reseña <> '' AND respuestaAdministrador <> '')
);







CREATE TABLE Peticiones(
  peticionesId INT NOT NULL AUTO_INCREMENT,
  asunto VARCHAR(255) NOT NULL,
  mensajeUsuario VARCHAR(255) NOT NULL,
  formato VARCHAR(255) NOT NULL,
  leido BOOL NOT NULL DEFAULT FALSE,
  respuestaAdministrador VARCHAR(255),
  cumplida BOOL NOT NULL DEFAULT FALSE,
  peticionador INT NOT NULL,
  archivosId INT,
  asignaturasId INT NOT NULL,
  PRIMARY KEY(peticionesId),
  FOREIGN KEY(peticionador) REFERENCES Usuarios(numSocio),
  FOREIGN KEY(archivosId) REFERENCES Archivos(archivosId)
		ON DELETE SET NULL,
  FOREIGN KEY(asignaturasId) REFERENCES Asignaturas(asignaturasId)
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
  UNIQUE(editor, editado)
  CONSTRAINT distintos CHECK(editor <> editado)
);






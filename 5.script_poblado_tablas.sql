
INSERT INTO Usuarios (nombreUsuario, contraseña, rol, nombre, apellidos, teléfono, dirección, correo) VALUES
('carlos_presi', 'PresiETSII26', 'Presidente', 'Carlos', 'Mendoza Ruiz', 611222333, 'Av. Reina Mercedes 12, Sevilla', 'carlos.mendoza@etsii.us.es'),
('laura_admin', 'AdminETSII26', 'Administrador', 'Laura', 'Gómez Navarro', 622333444, 'C/ Tarfia 8, Sevilla', 'laura.gomez@etsii.us.es'),
('javi_socio', 'SocioJavi26', 'Socio', 'Javier', 'Domínguez Pérez', 633444555, 'Av. de la Palmera 45, Sevilla', 'javier.dominguez@alum.us.es'),
('maria_socio', 'SocioMaria26', 'Socio', 'María', 'Sánchez López', 644555666, 'C/ San Jacinto 22, Sevilla', 'maria.sanchez@alum.us.es'),
('alex_socio', 'SocioAlex26', 'Socio', 'Alejandro', 'Torres Vega', 655666777, 'Av. Ramón y Cajal 19, Sevilla', 'alejandro.torres@alum.us.es');


INSERT INTO ListaPermisos (fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario) VALUES
('2026-09-15', 1, 1, 1, 1, 1, 1, 1, 1), 
('2026-09-15', 1, 1, 0, 1, 1, 1, 1, 2), 
('2026-09-20', 1, 1, 0, 0, 0, 0, 1, 3), 
('2026-09-20', 1, 1, 0, 0, 0, 0, 1, 4),
('2026-09-22', 1, 1, 0, 0, 0, 0, 1, 5); 


INSERT INTO Asignaturas (nombreAsignatura, titulacion, anoCarrera) VALUES
('Fundamentos de Programación', 'Grado en Ingeniería Informática - Ingeniería del Software', 1),
('Análisis y Diseño de Datos y Algoritmos (ADDA)', 'Grado en Ingeniería Informática - Ingeniería del Software', 2),
('Introducción a la Ingeniería del Software y Sistemas de Información (IISSI-1)', 'Grado en Ingeniería Informática - Ingeniería del Software', 2),
('Arquitectura de Computadores', 'Grado en Ingeniería Informática - Ingeniería de Computadores', 2),
('Sistemas Operativos', 'Grado en Ingeniería Informática - Tecnologías Informáticas', 2),
('Inteligencia Artificial', 'Grado en Ingeniería Informática - Tecnologías Informáticas', 3),
('Bioinformática', 'Grado en Ingeniería de la Salud', 3);


INSERT INTO Archivos (fechaSubida, formato, direccionArchivo, tamaño, numDescargas, verificado, tipo, asignaturasId, subidor, editor) VALUES
('2026-10-10', '.pdf', '/repositorio/teoria_tema1_fp.pdf', '4.2MB', 18, 3, 'Teoría', 1, 3, NULL),
('2026-11-04', '.pdf', '/repositorio/ejercicios_tema2_so.pdf', '2.6MB', 25, 2, 'Boletín', 5, 4, 2),
('2026-11-18', '.pdf', '/repositorio/examen_2425_p1_adda.pdf', '1.8MB', 42, 4, 'Examen', 2, 5, NULL),
('2026-12-02', '.pdf', '/repositorio/vivaerbeti.pdf', '0.9MB', 0, -1, 'Boletín', 3, 3, NULL);


INSERT INTO UsuariosArchivos (revisor, revisado) VALUES
(1, 1),
(2, 1),
(2, 2),
(1, 3),
(2, 3),
(2, 4);


INSERT INTO Rechazos (razon, numSocio, archivosId) VALUES
('El nombre del archivo es inapropiado', 2, 4);


INSERT INTO Mentorias (fechaInicio, fechaFin, asignaturasId, usuarioMentor, usuarioMentorado, estado) VALUES
('2026-09-25', '2026-11-10', 2, 3, 4, 'finalizada'),
('2026-11-20', NULL, 3, 2, 5, 'enCurso');


INSERT INTO ArchivosMentorias (archivosId, mentoriasId) VALUES
(3, 1),
(1, 2);


INSERT INTO Valoraciones (puntuacion, reseña, respuestaAdministrador, fechaValoracion, numSocio, descargador, respondedor, archivosId) VALUES
(4, 'Muy útil', '¡Gracias por tu valoración!', '2026-11-25', 4, 4, 2, 3);


INSERT INTO Peticiones (asunto, mensajeUsuario, formato, fechaCreacion, leido, respuestaAdministrador, cumplida, peticionador, archivosId, asignaturasId) VALUES
('Exámenes parciales de ADDA', '¿Podríais subir exámenes de parciales de ADDA de otros cursos?', '.pdf','2026-09-12', 1, 'hecho', 1, 4, 3, 2),
('Apuntes de Inteligencia Artificial', 'Necesitaría los apuntes del tema 3 de Inteligencia Artificial.', '.pdf','2026-11-23', 1, NULL, 0, 5, NULL, 6);


INSERT INTO UsuariosPeticiones (numSocio, peticionesId) VALUES
(2, 1),
(2, 2);


INSERT INTO ListaPermisosUsuarios (numSocio, listaPermisosId) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);


INSERT INTO UsuariosUsuarios (editor, editado) VALUES
(2, 3),
(1, 2);


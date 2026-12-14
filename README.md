# Nox

## Miembros del grupo L4-FJO-1

1. Bolaños Sevillano, Alfredo
2. Jimenez de la Fuente, Alvaro
3. Padilla Copado, Antonio
4. Salazar Alonso, Antonio

## 1. Introducción al problema

Nuestro equipo se pone a disposición de la clienta Nadia Coronel Correa presidenta de la asociación estudiantil ASTRA. Nuestra aplicación se centra en proveer de un servicio para compartir, pedir y acceder a archivos  y gestionar mentorías entre estudiantes.

Versión extendida de la introducción al problema: [Acta de primera entrevista](Acta%20de%20primera%20entrevista.md)

## 2. Glosario de términos

#### NOX:
Nombre propio del proyecto/servicio solicitado por la clienta.
#### Archivos:
Documento de carácter didáctico elaborado por personas basado en los conocimientos de ciertas áreas del ámbito que se desea estudiar.
#### Propietario:
Persona que ha subido un archivo a la aplicación, concretamente su nombre de usuario.
#### Información personal:
Se entiende por información personal datos tales como el nombre, apellido, número de teléfono, correo electrónico y dirección entre otros, pero se excluyen nombre de usuario y contraseña.

#### Mentorado:
Consiste en el asesoramiento a alguien de forma didáctica en alguna materia o ámbito.
#### Verificado:
Estado de un archivo que muestra que un administrador ha revisado el documento antes de mostrarlo como público.
#### Aceptado:
Indica cuando un archivo ha sido revisado por un administrador y bajo su criterio este es apto para ser verificado.
#### Rechazado:
Indica, incluyendo la razón, cuando un archivo ha sido revisado por un administrador y bajo su criterio este no es apto para ser verificado.
#### Permisos:
##### de Administración:
Permiso que habilita a un usuario para realizar las funciones de un administrador.
##### de Subida:
Permiso que habilita a un usuario subir archivos a la plataforma.
##### de Descarga:
Permite o no descargar archivos de la aplicación.
##### de Verificación:
Permite marcar los archivos dándoles el distintivo de verificado por un administrador.
##### de Registro:
Permite crear cuentas de usuario a partir de información personal.
##### de Uso de cuentas:
Concede el permiso de habilitar o deshabilitar el uso de una cuenta por completo, pero sin eliminarla.
##### de Eliminación:
Da la capacidad de eliminar cuentas de usuario.

## 3. Visión general del sistema

### 3.1. Requisitos generales
#### R.G.01. Registro de material de estudio
- Como presidente de la asociación de estudio Astra, quiero centralizar los archivos para proveer un buen servicio de aprendizaje a los socios de la asociación.
#### R.G.02. Repositorios y contenidos
- Como Equipo directivo de Astra, queremos una búsqueda eficiente e intuitiva de los repositorios para facilitar el uso y gestión de la aplicación.
#### R.G.03. Control de material
- Como Encargados principales de la asociación queremos un sistema de  verificación del material privado para controlar los archivos puestos a disposición de nuestros miembros.
#### R.G.04. Gestión del material
- Como Junta Directiva de la asociación queremos manejar con libertad los documentos publicados y archivados para poder ofrecer un servicio completo y actualizado.
#### R.G.05. Inicio de sesión
- Como presidente quiero un sistema de inicio de sesión para asegurar la integridad de la aplicación y sus beneficiarios.
#### R.G.06. Calificación de archivos
- Como proveedores queremos una forma de saber el nivel de satisfacción con el material de aprendizaje que compartimos


### 3.2. Usuarios del sistema
#### Usuario socio
- El usuario socio o base es aquel que sube archivos y puede visualizarlos, valorarlos y descargarlos. Tienen libertad para editar su perfil, información de usuario y datos personales.
#### Usuario Administrador
- Usuario encargado de moderar archivos dentro de la aplicación y crear cuentas de socio. Este cuenta con los permisos de una cuenta de socio y además puede publicar archivos, verificarlos, ocultarlos, y restringir los permisos referentes a archivos y uso de cuentas.
#### Usuario Presidente
- Un usuario presidente es un superadministrador tiene permisos de control total sobre los archivos, permisos de uso de los perfiles y permisos de administración. Es el rango de máxima autoridad dentro de la gestión de permisos e información. 


## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F 01. Registro de usuarios: 
Como administrador, quiero crear una cuenta de socio entregando los datos personales que la aplicación les pida, para que Nox pueda identificar los usuarios que accedan al sistema. 

#### R.F 02. Consulta datos de socios: 
Como administrador, quiero consultar las cuentas de los socios mediante un listado de los usuarios del sistema, para mantener el control de acceso a Nox.

#### R.F 03. Consulta de datos de Administrador
Como presidente quiero poder consultar el perfil de un administrador o socio viendo su información personal, número de socio y nombre de usuario para mantener un registro actualizado y correcto de los administradores del sistema.

#### R.F 04. Borrado de socios: 
Como presidente, quiero eliminar un administrador o socio del sistema si no se cumplen los requisitos para el uso de la aplicación para actualizar el registro de usuarios.

#### R.F 05. Edición de usuarios:
Como administrador quiero editar la información personal de un usuario además de su nombre de usuario y numero de socio para actualizar la información de los usuarios.

#### R.F 06. Login de usuarios: 
Como presidente, quiero que Nox permita realizar inicio y cierre de sesión aplicando un método de autenticación para que los usuarios puedan identificarse usando su nombre de usuario y contraseña. 

#### R.F 07. Subida de archivos: 
Como usuario, quiero tener la capacidad de subir mis archivos, para quedar a disposicion de los administradores antes de que sean revisados. 

#### R.F 08. Revision de archivos: 
Como administrador, quiero poder revisar los archivos subidos, para que estén disponibles para el resto de usuarios. 

#### R.F 09. Verificación de archivos: 
Como administrador, quiero gestionar los archivos subidos verificando que cumplen la normativa vigente de ASTRA,rechazando justificadamente la verificación de un archivo, para mejorar la gestión de los archivos.

#### R.F 10. Borrado de un archivo: 
Como usuario, quiero poder borrar un archivo que haya subido antes de que este sea verificado, para poder subsanar errores que se hayan llegado a cometer.

#### R.F 11. Retirada de archivo: 
Como administrador, quiero retirar archivos que hayan sido subidos cuando se detecte el incumplimiento de la normativa o cualquier otra razón que justifique su retirada, para no tener archivos dentro de Nox que dañen la plataforma, en cualquier sentido. 

#### R.F 12. Listado de archivos: 
Como usuario, quiero poder listar los archivos que desee, filtrandolos por asignatura, carrera, curso, o tipo para poder encontrar mis archivos más rápidamente. 

#### R.F 13. Descarga de archivos: 
Como usuario, quiero que los archivos puedan descargarse a mi elección contabilizando el número de descargas para cada archivo, para recabar datos de utilidad o fiabilidad entre otros.

#### R.F 14. Creación de Mentorías
Como administrador quiero crear una mentoría entre dos usuarios del sistema registrando la fecha en la que comienza, la asignatura sobre la que trata para mantener constancia de las mentorías realizadas.

#### R.F 15. Listado de Mentorías
Como administrador quiero consultar el registro de mentorías, filtrando una búsqueda por el estado de una mentoría, para acceder fácilmente a su información.

#### R.F 16 Edición de Mentorías
Como administrador quiero poder editar la información de una mentoría para poder actualizar datos del registro fácilmente.

#### R.F 17 Gestión de roles y permisos de socios: 
Como administrador, quiero establecer permisos distintos sustituyéndolos por los permisos anteriores a estos para gestionar y controlar las funciones que cada socio pueda desempeñar.

#### R.F 18.Gestión de roles y permisos de administradores: 
Como presidente quiero establecer permisos distintos a los administradores sustituyéndolos por los permisos anteriores a estos para controlar las acciones que pueden realizar los administradores.

#### R.F 19. Consulta de Permisos de socios: 
Como administrador quiero consultar las acciones permitidas por un socio para tener constancia de los derechos de los socios.

#### R.F 20. Consulta de Permisos de socios: 
Como presidente quiero consultar las acciones permitidas por un administrador para tener constancia de los derechos de los administradores.

#### R.F 21. Creación de Asignaturas
Como administrador quiero crear asignaturas en el sistema para facilitar la búsqueda de archivos relacionados con éstas.

#### R.F 22. Edición de Asignaturas
Como administrador quiero editar las características de una asignatura o borrarla para mantener unos datos actualizados que no comprometan el servicio de la aplicación.

#### R.F 23. Consulta de Asignaturas
Como Usuario quiero consultar las asignaturas que hay en el sistema para poder usar la información en la búsqueda de archivos.

#### R.F 24. Valoración de archivos: 
Como usuario, quiero poder calificar la utilidad de cada archivo mediante un sistema de calificación basado en una puntuación y una reseña, para informar u opinar sobre un archivo. 

#### R.F 25. Visualización de Valoraciones
Como Usuario quiero poder ver la opinión de otros usuarios respecto a los archivos para tener conocimiento de la utilidad o calidad de un archivo.

#### R.F 26. Edición de Valoraciones
Como administrador quiero poder borrar o editar las valoraciones pudiendo responder a los usuarios que las realicen para dejar constancia de las opiniones de los usuarios.

#### R.F 27. Borrado de Valoraciones
Como administrador quiero poder eliminar valoraciones que no cumplan las normas de convivencia de la aplicación para mantener una asistencia a los usuarios correcta.

#### R.F 28. Petición de archivos: 
Como usuario quiero poder realizar peticiones sobre un archivos concreto demandado siendo los administradores los responsables de satisfacer las peticiones para complementar los servicios ofrecidos por la aplicación.

#### R.F 29. Consulta de Peticiones
Como administrador quiero poder ver las peticiones hechas por usuarios para valorar las necesidades de los mismos.

#### R.F 30. Edición de Peticiones
Como administrador quiero editar los datos de una petición referentes a el cumplimiento de la misma para aclarar al usuario cuando una petición ha sido leída o cumplida.

#### R.F 31. Rechazo de archivos subidos
Como administrador quiero redactar un rechazo justificado sobre un archivo que no deba publicarse para mantener la calidad de los archivos.

#### R.F 32. Consulta de rechazos
Como socio quiero poder ver los rechazos sobre mis archivos subidos a la aplicación para conocer fallos sobre mi archivo.

#### 4.1.1. Requisitos de información

##### R.I.01. Información de los archivos

- Como socio quiero poder acceder a la siguiente información de cada archivo:
    - Autor
    - Fecha de subida
    - Formato
    - Dirección del archivo (enlace)
    - Nº de descargas
    - Tipo
    - Valoración, que consta de:
	    - Puntuación 
	    - Reseña
	    - Respuesta de administrador
        - fecha valoración
    - Verificación
    - Asignatura, que debe poseer la información:
        - Nombre de la asignatura
        - Titulación
        - Año de la carrera
    - Rechazo, que debe constar de:
        - Razón

##### R.I.02. Información de las cuentas de los usuarios

- Como usuario quiero poder acceder a la siguiente información de las cuentas:
    - Nombre de usuario
    - Contraseña
    - Rol
    - Nombre
	- Apellidos
	- Nº de socio
	- Teléfono
	- Dirección
	- Correo
    - ListaPermisos, que a su vez consta de:
		- fechaCambio
        - descarga
        - subida
        - eliminación
        - administración
        - verificación
        - registro
        - acceso
##### R.I.03. Información de las mentorías

- Como socio quiero poder acceder a la siguiente información de las mentorías:
    - Fecha de inicio
    - Fecha de fin
    - Estado
    - Mentor
    - Mentorado
    - Asignatura
    - Archivo


##### R.I.04. Información de las peticiones

- Como socio quiero poder acceder a la siguiente información de las peticiones:
    - Asunto
    - Mensaje del usuario
	- Formato
	- Leído
    - RespuestaAdministrador 
	- Cumplida
    - fechaEdición


#### 4.1.2. Reglas de negocio

##### R.N 01. Criterio de verificación de material

- Como presidente quiero que los archivos verificados solo reciban este criterio tras haber sido revisados y aceptados por una mayoría de al menos 2 administradores distintos para asegurar la diversidad de opinion en los archivos.

**Prueba de aceptación**

- Cuando un archivo es revisado por cuatro administradores, aceptado por tres, rechazado por uno, aparece como verificado.

  
##### R.N 02. Control sobre socios

- Como presidente quiero que solo puedan subir archivos los socios con antigüedad superior a una semana para asegurar el completo conocimiento de la normativa de la asociación por parte de los socios

**Prueba de aceptación**

- Si soy un socio con una antigüedad menor a una semana e intento subir un archivo me da error
- Si soy un socio con una antigüedad superior a una semana e intento subir un archivo no me da error

##### R.N 03. Referencias a usuarios borrados
- Como presidente quiero que el nombre de un usuario que ha sido eliminado en el sistema aparezca como \[borrado\] en todos los campos correspondientes excepto en las mentorías para poder mantener un ambiente activo dentro de la aplicación sin eliminar archivos, valoraciones y otros elementos ya presentes

**Prueba de aceptación**
- La cuenta de un usuario es eliminada
- El archivo subido por esa cuenta sigue disponible
- El autor del archivo subido por este usuario aparece como \[borrado\]
- Las valoraciones publicadas por esa cuenta son visibles
- Las valoraciones escritas muestran un usuario \[borrado\]
- Las peticiones publicadas por ese usuario siguen vigentes
- Esas publicaciones muestren \[borrado\]


##### R.N 04. Renovación de usuarios

- Como administrador quiero que todas las cuentas de socios sean automáticamente suspendidas en septiembre de cada año y los administradores tengan que reactivarlas, para mantener la aplicación acorde a la renovación de miembros de la asociación ASTRA.

**Prueba de aceptación**

- Llegado septiembre todas las cuentas de socios son suspendidas
- Como socio si intento subir o descargar archivos me da error
- Como administrador o presidente no me veo afectado

##### R.N 05. Control de calidad y utilidad

- Como presidente quiero que los archivos de cursos anteriores sean eliminados si no superan 10 descargas o presentan más de cierta puntuación, para mantener solo los archivos realmente útiles

**Prueba de aceptación**

- Si el archivo supera cierto numero de descargas no es eliminado al comienzo del próximo curso
- Si el archivo supera cierta puntuación no es eliminado al comienzo del próximo curso
- Si el archivo no supera cierto numero de descargas es eliminado al comienzo del próximo curso
- Si el archivo no supera cierta puntuación  es eliminado al comienzo del próximo curso

##### R.N 06. Actualización de Archivos
- Como presidente quiero que todos los registros de numero de descargas de los archivos verificados vuelvan a 0 y la valoración media (media de las puntuaciones de la valoraciones) vuelva a 0 al comienzo de cada curso (mes de septiembre)

**Prueba de aceptación**
- un archivo tiene 12 descargas
- al curso siguiente el numero de descargas de el archivo pasa a 0


##### R.N 07. Actualización de Archivos
- Como presidente quiero que todas las valoraciones con antigüedad superior a dos años se eliminen a la llegada del siguiente curso académico para mantener opciones actualizadas sobre los archivos.

**Prueba de aceptación**
- Una valoración se escribió hace un mes, sigue en el sistema
- Una valoración se escribió hace 2 años, al llegar septiembre del siguiente curso, se elimina del sistema.


##### R.N 08. Control sobre el formato de los archivos
- Como administrador quiero que los archivos que se suban a la aplicación tengan un tamaño límite de 50 MB y sean del tipo .pdf, .png, .jpg, .zip, .md, .txt, .py, .java, .doc y extensiones propias de lenguajes de programación, para mantener el correcto funcionamiento e interacción con los usuarios.

**Prueba de aceptación**

- Intento subir un archivo de más de 50 MB, me da error.
- Intento subir un archivo que no sea de las extensiones mencionadas, me da error.
- En caso contrario puedo subir el archivo.

##### R.N 09. Borrado de peticiones cumplidas
- Como administrador, quiero que al cumplir una petición ésta sea eliminada pasado un mes del cumplimiento para mantener un registro limpio de las peticiones de los usuarios.
  
**Prueba de aceptación**
  
- Tras cumplir una petición la petición continúa en el sistema al día siguiente.
- Al cumplir una petición al mes siguiente la petición no está en el sistema.
  
##### R.N 10. Borrado de peticiones leídas
- Como administrador, quiero que tras leer una petición se borre al pasar dos meses de la lectura para regular aquellas peticiones que no deban atenderse.
  
**Prueba de aceptación**

- Tras leer una petición la petición continúa en el sistema al día siguiente.
- Al leer una petición y no cumplirla en un plazo de dos meses la petición no está en el sistema.


## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![](VistaBaseModeladoConceptual.png)

- con restricciones.

#### Vista 1

![](ModeladoConceptualVista1.png)

#### Vista 2

![](ModeladoConceptualVista2.png)

### 5.2. Escenarios de prueba

- con descripción textual y diagrama de objetos UML.

#### Vista 1

![](DiagramaObjetosVista1.png)

En la vista 1 tenemos dos usuarios, uno socio y otro administrador, ambos teniendo un perfil con datos completos y coherentes. Vemos que el socio cuenta con datos personales privados, y además descarga un archivo que está con visibilidad público ya que su atributo verificado ha sido incrementado por dos administradores, por tanto es apto para el uso. El socio realiza una valoración positiva sobre el archivo y hace una petición que el administrador lee, cumple y notifica al socio, todo esto ocurre antes de la llegada del nuevo curso académico, que se considera el 1 de septiembre. Como podemos observar, los archivos cuentan con uno de algunos formatos que soporta la aplicación.

#### Vista 2
![](DiagramaObjetosVista2.png)

En la vista 2 tenemos los mismos usuarios, ahora en la situación de después de la llegada del siguiente curso académico que para este ejemplo es el curso 2027/28, las peticiones se eliminan del sistema pasado un mes de su cumplimiento (o dos de su lectura), el archivo descargado por el socio en un primer lugar resetea tanto el numero de descargas como las valoraciones asignadas, y continúa en el sistema por haber superado un cierto umbral de descargas aunque el otro archivo subido por el administrador para satisfacer una petición no ha cumplido con los mínimos y ha sido borrado del sistema. El acceso a la aplicación de los socios ha sido negado automáticamente, y se recuperará tras darse de nuevo de alta.
## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

|  | Archivo | Usuario | ListaPermisos | Mentoría | Valoración | Rechazo | Petición | Asignatura | RolUsuario | TipoArchivo | FormatoArchivo | EstadoMentoría | cuentaCon | crea | edita | revisa | descarga | responde | sube | edita | realiza | cambia | recibe | imparte | satisfaceCon | solicitaSobre | utiliza | perteneceA | trataSobre | Restricción 1 | Restricción 2 | Restricción 3 | Restricción 4 | Restricción 5 | Restricción 6 | Restricción 7 | Restricción 8 | Restricción 9 | Restricción 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| RI1 | x | x |  |  | x | x |  | x |  | x | x |  |  |  |  | x | x |  | x |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |
| RI2 |  | x | x |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI3 | x | x |  | x |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  | x | x |  |  | x |  | x |  |  |  |  |  |  |  |  |  |  |
| RI4 |  |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN1 | x | x |  |  |  | x |  |  | x |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |
| RN2 | x | x | x |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |
| RN3 | x | x |  | x | x | x | x |  |  |  |  |  |  |  |  | x | x |  | x |  | x |  | x | x |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |
| RN4 |  | x | x |  |  |  |  |  | x |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |
| RN5 | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |
| RN6 | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |
| RN7 | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |
| RN8 | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |
| RN9 |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |
| RN10 |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |
| RF1 |  | x | x |  |  |  |  |  | x |  |  |  | x | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF2 |  | x |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF3 |  | x |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF4 |  | x |  |  |  |  |  |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |
| RF5 |  | x |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF6 |  | x | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |
| RF7 | x | x | x |  |  |  |  | x |  | x | x |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  | x |  |  | x |  | x |  |  |  | x |  |  |
| RF8 | x | x | x |  |  |  |  |  |  |  |  |  | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |
| RF9 | x | x | x |  |  | x |  |  |  |  |  |  | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |
| RF10 | x | x | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF11 | x | x | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF12 | x | x |  |  |  |  |  | x |  | x |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |
| RF13 | x | x | x |  |  |  |  |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |
| RF14 | x | x |  | x |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  | x | x |  |  | x |  | x |  |  |  |  |  |  |  |  |  |  |
| RF15 |  | x |  | x |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF16 | x | x |  | x |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  | x | x |  |  | x |  | x |  |  |  |  |  |  |  |  |  |  |
| RF17 |  | x | x |  |  |  |  |  | x |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |
| RF18 |  | x | x |  |  |  |  |  | x |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF19 |  | x | x |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF20 |  | x | x |  |  |  |  |  | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF21 |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF22 |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF23 |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF24 | x | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF25 | x | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |
| RF26 | x | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF27 | x | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF28 |  | x |  |  |  |  | x | x |  |  | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF29 |  | x |  |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |
| RF30 | x | x |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  | x | x |
| RF31 | x | x | x |  |  | x |  |  |  |  |  |  | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF32 | x | x |  |  |  | x |  |  |  |  |  |  |  |  |  | x |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

Usuarios(numSocio, nombreUsuario, contrasena, rol:rolUsuario, nombre, apellidos, telefono, direccion, correo)\
PK(numSocio)\
AK(correo)\
AK(teléfono)

ListaPermisos(listaPermisosId, fechaCambio, descarga, subida, eliminacion, administracion, verificacion, registro, acceso, usuario)\
PK(listaPermisosId)\
FK(usuario)/Usuarios

Asignaturas(asignaturasId, nombreAsignatura, titulacion, anoCarrera)\
PK(asignaturasId)

Archivos(archivosId, fechaSubida, formato:FormatoArchivo, direccionArchivo, tamano, numDescargas, verificado, tipo, asignaturasId, subidor, editor)\
PK(archivosId)\
FK(asignaturasId)/Asignaturas\
FK(subidor)/Usuarios\
FK(editor)/Usuarios\


Rechazos(rechazosId, razon, numSocio, archivosId)\
PK(rechazosId)\
FK (numSocio)/Usuarios\
FK(archivosId)/Archivos\
AK(numSocio, archivosId)

Mentorias(mentoriasId, fechaFin, fechaInicio, asignaturasId, usuarioMentor, usuarioMentorado, estado:EstadoMentoria)\
PK(mentoríasId)\
FK(asignaturasId)/Asignaturas\
FK(usuarioMentor)/Usuarios\
FK(usuarioMentorado)/Usuarios


ArchivosMentorias(archivosMentoriasId, archivosId, mentoriasId)\
PK(archivosMentoriasId)\
FK(archivosId)/Archivos\
FK(mentoriasId)/Mentorias\
AK(archivosId, mentoriasId)



Valoraciones(valoracionesId, puntuacion, resena, respuestaAdministrador, fechaValoracion, descargador, respondedor, archivosId)\
PK(valoracionesId)\
FK(descargador)/Usuarios\
FK(respondedor)/Usuarios\
FK(archivosId)/Archivos\
AK(descargador, archivosId)

UsuariosUsuarios(usuariosUsuariosId, editor, editado)\
PK(usuariosUsuariosId)\
FK(editor)/Usuarios\
FK(editado)/Usuarios\
AK(editor, editado)

ListaPermisosUsuarios(listaPermisosUsuariosId, numSocio, listaPermisosId)\
PK(listaPermisosUsuariosId)\
FK(numSocio)/Usuarios\
FK(listaPermisosId)/ListaPermisos\
AK(numSocio, listaPermisosId)


Peticiones(peticionesId, asunto, mensajeUsuario, formato:FormatoArchivo, fechaCreacion, leido, respuestaAdministrador, fechaCreacion, cumplida, peticionador, archivosId, asignaturasId)\
PK(peticionesId)\
FK(peticionador)/Usuarios\
FK(archivosId)/Archivos\
FK(asignaturasId)/Asignaturas

UsuariosPeticiones(usuariosPeticionesId, numSocio, peticionesId)\
PK(usuariosPeticionesId)\
FK(numSocio)/Usuarios\
FK(peticionesId)/Peticiones\
AK(numSocio, peticionesId)

UsuariosArchivos(usuariosArchivosId, revisor, revisado)\
PK(usuariosArchivosId)\
FK(revisor)/Usuarios\
FK(revisado)/Archivos\
AK(revisor, revisado)


### 7.1.  Justificación de la estrategia de transformación de jerarquías

- si se identificaron jerarquías en el MC.


### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   | 
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias



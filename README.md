# Nox

## Miembros del grupo L4-FJO-1

1. Bolaños Sevillano, Alfredo
2. Jimenez de la Fuente, Alvaro
3. Padilla Copado, Antonio
4. Salazar Alonso, Antonio

## 1. Introducción al problema

Nuestro equipo se pone a disposición de la clienta Nadia Coronel Correa, quien preside una asociación estudiantil centrada en ámbitos académicos, por
lo que nuestro proyecto consistirá en proveer de un servicio de acceso a material de
estudio, archivos realizados por estudiantes etc… .
En términos generales, la clienta solicita una aplicación que recoja archivos y material de
estudio organizados en distintos repositorios para ponerlos al servicio de unos usuarios, que
a su vez son socios de la asociación a la que se presta este proyecto. La aplicación
distingue entre usuario corriente y usuario administrador. Un usuario corriente tiene que
tener la posibilidad tanto de donar sus documentos de cualquier ámbito estudiantil
pudiendo clasificarlo por sus características (grado universitario, curso… ) como de acceder
y descargar otros archivos de la aplicación.
Por otro lado se distingue un usuario
administrador perteneciente a la junta directiva de la asociación, un perfil con la capacidad
de realizar todas las acciones de un usuario común y de aprobar o denegar documentos
subidos por los estudiantes con el fin de verificar la validez de los mismos.

Versión extendida de la introducción al problema: [Acta de primera entrevista](Acta%20de%20primera%20entrevista.md)

## 2. Glosario de términos

#### NOX:
Nombre propio del proyecto/servicio solicitado por la clienta.
#### Archivos:
Documento de carácter didáctico elaborado por personas basado en los conocimientos de ciertas áreas del ámbito que se desea estudiar.
#### Usuario:
Persona autorizada a participar dentro de la actividad que se realiza en la aplicación/servicio solicitado por la clienta. Se considera persona “autorizada” a aquella que sea miembro de la asociación.
#### Propietario:
Persona que ha subido un archivo a la aplicación, concretamente su nombre de usuario.
#### Información personal:
Se entiende por información personal datos tales como el nombre, apellido, número de teléfono, correo electrónico y dirección entre otros, pero se excluyen nombre de usuario y contraseña.
#### Asociación:
Organización presidida actualmente por nuestra clienta y sobre la que se va a aplicar nuestro servicio.
#### Socio / Miembro:
Persona afiliada a la asociación a la que se presta servicio.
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
- Un usuario presidente tiene permisos de control total sobre los archivos, permisos de uso de los perfiles y permisos de administración. Es el rango de máxima autoridad dentro de la gestión de permisos e información. 
#### Usuario Técnico
- Es un usuario superadministrador con control total sobre las cuentas y la estructura del programa de la aplicación pudiendo proveer de un servicio de mantenimiento y gestión de errores una vez puesta en marcha la aplicación. La manipulación de datos ajenos no debe darse en ningún caso salvo un motivo de fallo justificado relacionado exclusivamente con el software funcional de la aplicación.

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
Como presidente, quiero que Nox permita realizar inicio y cierre de sesión aplicando un método de autenticación para que los usuarios puedan identificarse. 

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

#### R.F 18 Gestión de roles y permisos de socios: 
Como administrador, quiero establecer permisos distintos para gestionar y controlar las funciones que cada socio pueda desempeñar.

#### R.F 19.Gestión de roles y permisos de administradores: 
Como presidente quiero establecer permisos distintos a los administradores para controlar las acciones que pueden realizar los administradores.

#### R.F 20. Consulta de Permisos de socios: 
Como administrador quiero consultar las acciones permitidas por un socio para tener constancia de los derechos de los socios.

#### R.F 21. Consulta de Permisos de socios: 
Como presidente quiero consultar las acciones permitidas por un administrador para tener constancia de los derechos de los administradores.

#### R.F 22. Creación de Asignaturas
Como administrador quiero crear asignaturas en el sistema para facilitar la búsqueda de archivos relacionados con éstas.

#### R.F 23. Edición de Asignaturas
Como administrador quiero editar las características de una asignatura o borrarla para mantener unos datos actualizados que no comprometan el servicio de la aplicación.

#### R.F 24. Consulta de Asignaturas
Como Usuario quiero consultar las asignaturas que hay en el sistema para poder usar la información en la búsqueda de archivos.

#### R.F 25. Valoración de archivos: 
Como usuario, quiero poder calificar la utilidad de cada archivo mediante un sistema de calificación basado en una puntuación y una reseña, para informar u opinar sobre un archivo. 

#### R.F 26. Visualización de Valoraciones
Como Usuario quiero poder ver la opinión de otros usuarios respecto a los archivos para tener conocimiento de la utilidad o calidad de un archivo.

#### R.F 27. Edición de Valoraciones
Como administrador quiero poder borrar o editar las valoraciones pudiendo responder a los usuarios que las realicen para dejar constancia de las opiniones de los usuarios.
#### R.F 28. Borrado de Valoraciones
Como administrador quiero poder eliminar valoraciones que no cumplan las normas de convivencia de la aplicación para mantener una asistencia a los usuarios correcta.

#### R.F 29. Petición de archivos: 
Como usuario quiero poder realizar peticiones sobre un archivos concreto demandado siendo los administradores los responsables de satisfacer las peticiones para complementar los servicios ofrecidos por la aplicación.

#### R.F 30. Consulta de Peticiones
Como administrador quiero poder ver las peticiones hechas por usuarios para valorar las necesidades de los mismos.

#### R.F 31. Edición de Peticiones
Como administrador quiero editar los datos de una petición referentes a el cumplimiento de la misma para aclarar al usuario cuando una petición ha sido leída o cumplida.

#### R.F 32. Rechazo de archivos subidos
Como administrador quiero redactar un rechazo justificado sobre un archivo que no deba publicarse para mantener la calidad de los archivos.

#### R.F 33. Consulta de rechazos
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
##### R.N.01. Criterio de verificación de material

- Como presidente quiero que los archivos verificados solo reciban este criterio tras haber sido revisados y aceptados por una mayoría de al menos administradores distintos para asegurar la diversidad de opinion en los archivos.

**Prueba de aceptación**

- Cuando un archivo es revisado por cuatro administradores, aceptado por tres, rechazado por uno, aparece como verificado


##### R.N.04. Inicio de sesión

- Como presidente quiero que los usuarios deban iniciar sesión a la aplicación mediante la información de su perfil (nombre de usuario y contraseña) para facilitar su acceso a la aplicación.

**Prueba de aceptación**

- Al intentar iniciar sesión debo introducir mi nombrede usuario y contraseña
- Si no introduzco mi nombre de usuario y contraseña correctamente no puedo iniciar sesión
  
##### R.N.05. Control sobre socios

- Como presidente quiero que solo puedan subir archivos los socios con antigüedad superior a una semana para asegurar el completo conocimiento de la normativa de la asociación por parte de los socios

**Prueba de aceptación**

- Si soy un socio con una antigüedad menor a una semana e intento subir un archivo me da error
- Si soy un socio con una antigüedad superior a una semana e intento subir un archivo no me da error
  
##### R.N.06. Moderación de usuarios

- Como administrador quiero que los socios suspendidos no puedan subir ni descargar archivos para mantener la calidad de los archivos de la aplicación, sin impedir el estudio de los usuarios y como aliciente al uso correcto de la aplicación

**Prueba de aceptación**

- Como administrador puedo suspender a usuarios
- Si estoy en una cuenta suspendida he intento subir o descargar archivos me da error
  
##### R.N.07. Preservación de material

- Como presidente quiero que las cuentas de los usuarios puedan ser eliminadas permanentamente, para mantener datos actualizados sobre los usuarios activos.
**Prueba de aceptación**
  
- La cuenta de un usuario es eliminada
- Intento iniciar sesión a esa cuenta y me da error

##### R.N.08. Archivos sin propietario
- Como usuario quiero que al consultar un archivo cuyo propietario ha sido borrado del sistema aparezca dicho propietario como [borrado para poder mantener un ambiente activo dentro de la aplicación sin eliminar archivos ya presentes

**Prueba de aceptación**
- La cuenta de un usuario es eliminada
- El archivo subido por esa cuenta sigue disponible
- El autor del archivo subido por este usuario aparece como [borrado]
##### R.N.08. Protección sobre permisos propios

- Como técnico quiero que los usuarios no tengan acceso o permiso de manipulación de ningunos de sus permisos propios, para mantener la estabilidad de la jerarquía de permisos

**Prueba de aceptación**

- Si soy socio no puedo ver o editar mis propios permisos
- Si soy administrador no puedo ver o editar mis propios permisos pero si ver y editar los de los socios
- Si soy presidente o técnico no puedo ver o editar mis propios permisos pero si ver y editar los de los administradores y socios
##### R.N.09. Gestión de roles y privilegios

- Como presidente quiero tener la capacidad de poder eliminar los permisos de los administradores en caso de mala conducta y rebajarlos al rol de socio, para poder mantener la correcta administración de la aplicación

**Prueba de aceptación**

- Como presidente puedo modificar el permiso de administración de los administradores 
- Como administrador mis permisos pueden ser rebajados a los de socio
##### R.N.10. Renovación de usuarios

- Como administrador quiero que todas las cuentas de socios sean automáticamente suspendidas en septiembre de cada año y los administradores tengan que reactivarlas, para mantener la aplicación acorde a la renovación de miembros de la asociación ASTRA.

**Prueba de aceptación**

- Llegado septiembre todas las cuentas de socios son suspendidas
- Como socio si intento subir o descargar archivos me da error
- Como administrador, presidente o técnico no me veo afectado
##### R.N.11. Control de calidad y utilidad

- Como presidente quiero que los archivos de cursos anteriores sean eliminados si no superan 10 descargas o presentan más de cierta puntuación, para mantener solo los archivos realmente útiles

**Prueba de aceptación**

- Si el archivo supera cierto numero de descargas no es eliminado al comienzo del próximo curso
- Si el archivo supera cierta puntuación no es eliminado al comienzo del próximo curso
- Si el archivo no supera cierto numero de descargas es eliminado al comienzo del próximo curso
- Si el archivo no supera cierta puntuación  es eliminado al comienzo del próximo curso

##### R.N.09. Gestión de roles y privilegios
- Como presidente quiero que todos los registros de numero de descargas de los archivos verificados vuelvan a 0 al comienzo de cada curso (mes de septiembre)

**Prueba de aceptación**
- un archivo tiene 12 descargas
- al curso siguiente el numero de descargas de el archivo pasa a 0


##### R.N.12. Control sobre el formato de los archivos
- Como administrador quiero que los archivos que se suban a la aplicación tengan un tamaño límite de 50 MB y sean del tipo .pdf, .png, .jpg, .zip y extensiones propias de lenguajes de programación, para mantener el correcto funcionamiento e interacción con los usuarios.

**Prueba de aceptación**

- Intento subir un archivo de más de 50 MB, me da error.
- Intento subir un archivo que no sea de las extensiones mencionadas, me da error.
- En caso contrario puedo subir el archivo.
- 
##### R.N.13. Permisos de edición de los socios

- Como socio debo poder editar toda la información sobre mi cuenta salvo los permisos, la asignatura y formato de mis archivos y de mis peticiones junto con el mensaje de usuario en esa última. También debo poder editar la valoración de los archivos ajenos, todo esto para poder hacer correcto uso de la aplicación 
(esto es una rf de usuarios edita info, rn usuarios no edita sus archivos, rf usuario crea valoraciones  ) MEH
**Prueba de aceptación**

- Cuando soy socio e intento editar la información sobre mi cuenta, asignatura y formato de mis archivos y valoración de los ajenos, mis peticiones o el mensaje de usuario de estas, no me da error
- Si soy socio e intento editar cualquier otra cosa me da error
- 
##### R.N.14. Permisos de lectura de los socios

- Como socio debo poder leer toda la información de un archivo y el nombre de usuario y archivos de otros usuarios. También debo poder ver toda la información que puedo editar para hacer correcto uso de la aplicación 

**Prueba de aceptación**

- Cuando soy socio e intento leer la información sobre todos los archivos, el nombre y archivos de otros usuarios o cualquier otra información que puedo editar no me da error 
- Si soy socio e intento leer cualquier otra cosa me da error
##### R.N.15. Permisos de edición y lectura de los administradores

- Como administrador debo poder editar y leer toda la información sobre archivos, peticiones, mentorías y mi cuenta salvo los permisos. También debo poder editar y leer el nombre y permisos de todos los socios, salvo permiso de administración y eliminación, todo esto para cumplir correctamente mi función de administrador. 

**Prueba de aceptación**

- Cuando soy administrador e intento editar o leer la información sobre mi cuenta, todos los archivos, peticiones, mentorías o el nombre, información personal y permisos de todos los socios, salvo permiso de administración y eliminación no me da error 
- Si soy administrador e intento editar o leer cualquier otra cosa me da error
  
##### R.N.16. Permisos de edición del presidente/técnicos

-  Como presidente/técnico debo poder editar y leer toda la información sobre archivos, peticiones, mentorías y mi cuenta salvo los permisos. También debo poder editar y leer el nombre, información personal y permisos de todos los socios y administradores, todo esto para cumplir correctamente mi función de presidente/técnico   

**Prueba de aceptación**

- Cuando soy presidente/técnico e intento editar o leer la información sobre mi cuenta, todos los archivos, peticiones, mentorías o el nombre, información personal y permisos de todos los socios y administradores no me da error 
- Si soy presidente/técnico e intento editar o leer cualquier otra cosa me da error
##### R.N.17. Edición de archivos no verificados
- Como usuario quiero poder editar/eliminar mis archivos subidos antes de que sean verificados.

**Prueba de aceptación**
- Yo he subido un archivo que no está verificado y lo edito a posteriori.
- Yo soy autor de un archivo subido y verificado, intento cambiarlo y me da error.
##### R.N. Archivos de asignaturas borradas
- Como usuario quiero que al acceder a un archivo cuya asignatura no existe en el sistema, la asignatura salga como [borrado] en el archivo.
**Prueba de aceptación**
- Consulto un archivo perteneciente a una asignatura del sistema, y la información del archivo me dice a qué asignatura pertenece
- Consulto un archivo cuya asignatura ha sido borrada del sistema por tanto no pertenece a una asignatura y la información de esta me dice [borrado]
##### R.N. Borrado de peticiones cumplidas
- Como administrador, quiero que al cumplir una petición ésta sea eliminada pasado un mes del cumplimiento.
**Prueba de aceptación**
- Tras cumplir una petición la petición continúa en el sistema al día siguiente.
- Al cumplir una petición al mes siguiente la petición no está en el sistema.
##### R.N. Borrado de peticiones leídas
- Como administrador, quiero que tras leer una petición se borre al pasar dos mes de la lectura para regular aquellas peticiones que no deban atenderse.
**Prueba de aceptación**
- Tras leer una petición la petición continúa en el sistema al día siguiente.
- Al leer una petición y no cumplirla en un plazo de dos meses la petición no está en el sistema.


## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![](VistaModeladoConceptual.png)

- con restricciones.

#### Vista 1

![](Vista1.png)

#### Vista 2

![](Vista2.png)

#### Vista 3

![](Vista3.png)

#### Vista 4

![](Vista4.png)

#### Vista 5

![](Vista5.png)

### 5.2. Escenarios de prueba

- con descripción textual y diagrama de objetos UML.

#### Vista 1

![](Vista1Objetos.png)

En la vista 1 tenemos dos usuarios, uno socio y otro administrador, ambos teniendo un perfil con datos completos y coherentes. Vemos que el socio cuenta con datos personales privados, y además descarga un archivo que está con visibilidad público ya que su atributo verificado ha sido incrementado por dos administradores, por tanto es apto para el uso. Sin embargo, el socio sube un archivo que incumple la normativa, por lo que es justificadamente rechazado por un administrador, y se niegan al usuario socio los permisos de subida y descarga, que se ponen a 0.

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

|  | Archivo | Usuario | Permisos | Mentoria | Valoración | Rechazo | Petición | Asignatura | cuentaCon | modifica | sube | revisa | descarga | perteneceA | realiza | solicitaSobre | satisfaceCon | imparte | recibe | trataSobre | utiliza | edita | Restricción 1 | Restricción 2 | Restricción 3 | Restricción 4 | Restricción 5 | Restricción 6 | Restricción 7 | Restricción 8 | Restricción 9 | Restricción 10 | Restricción 11 | Restricción 12 | Restricción 13 | Restricción 14 | Restricción 15 | Restricción 16 | Restricción 17 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| RI1 | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI2 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI3 |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RI4 |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN1 | x |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN2 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN3 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN4 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RN5 |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |
| RN6 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |
| RN7 | x |  | x |  |  |  |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |
| RN8 |  |  | x |  |  |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |
| RN9 |  | x | x |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |
| RN10 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |
| RN11 | x |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |
| RN12 | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |
| RN13 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |
| RN14 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |
| RN15 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |
| RN16 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |
| RN17 |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |
| RF1 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF2 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF3 |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF4 |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF5 | x | x |  |  |  |  |  |  |  |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF6 | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF7 |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF8 |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF9 | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF10 | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF11 | x |  |  |  |  |  |  | x |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF12 | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF13 | x |  | x |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF14 |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF15 |  |  | x |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF16 |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF17 |  | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF18 |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF19 | x |  |  |  |  |  |  |  |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF20 |  |  |  | x |  |  |  |  |  |  |  |  |  |  |  |  |  | x | x | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| RF21 |  |  |  |  |  |  | x |  |  |  |  |  |  |  | x | x | x |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

Usuarios(numSocio, nombreUsuario, contraseña, fechaAntigüedad, rol:rolUsuario, nombre, apellidos, teléfono, dirección, correo)\
PK(numSocio)\
AK(correo)\
AK(teléfono)

ListaPermisos(listaPermisosId, fechaCambio, descarga, subida, eliminación, administración, verificación, registro, acceso, usuario)\
PK(listaPermisosId)\
FK(usuario)/Usuarios

Asignaturas(asignaturasId, nombreAsignatura, titulacion, anoCarrera)\
PK(asignaturasId)

Archivos(archivosId, fechaSubida, formato, direccionArchivo, tamaño, numDescargas, verificado, asignaturasId, subidor, editor, revisor)\
PK(archivosId)\
FK(asignaturasId)/Asignaturas\
FK(subidor)/Usuarios\
FK(editor)/Usuarios\
FK(revisor)/Usuarios

Rechazos(razón, rechazosId, numSocio, archivosId)\
PK(rechazosId)\
FK (numSocio)/Usuarios\
FK(archivosId)/Archivos\
AK(numSocio, archivosId)

Mentorías(mentoríasId, fechaFin, fechaInicio, asignaturasId, usuarioMentor, usuarioMentorado, )\
PK(mentoríasId)\
FK(asignaturasId)/Asignaturas\
FK(usuarioMentor)/Usuarios\
FK(usuarioMentorado)/Usuarios


ArchivosMentorias(archivosMentoriasId, archivosId, mentoriasId)\
PK(archivosMentoriasId)\
FK(archivosId)/Archivos\
FK(mentoriasId)/Mentorias\
AK(archivosId, mentoriasId)



Valoraciones(valoracionesId, puntuacion, reseña, respuestaAdministrador, numSocio, descargador, respondedor, archivosId)\
PK(valoracionesId)\
Fk(descargador)/Usuarios\
FK(respondedor)/Usuarios\
FK(archivosId)/Archivos\
AK(descargador, respondedor, archivosId)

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


Peticiones(peticionesId, asunto, mensajeUsuario, formato, leido, respuestaAdministrador, cumplida, peticionador, archivosId)\
PK(peticionesId)\
FK(peticionador)/Usuarios\
FK(archivosId)/Archivos\
FK(asignaturasId)/Asignaturas

UsuariosPeticiones(usuariosPeticionesId, numSocio, peticionesId)\
PK(usuariosPeticionesId)\
FK(numSocio)/Usuarios\
FK(peticionesId)/Peticiones\
AK(numSocio, peticionesId)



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



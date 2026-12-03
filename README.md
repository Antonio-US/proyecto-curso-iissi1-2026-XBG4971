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
#### Autor:
Persona que ha subido un archivo a la aplicación, concretamente su nombre de usuario.
#### Información personal:
Se entiende por información personal datos tales como el nombre, apellido, número de teléfono, correo electrónico y dirección entre otros, pero se excluyen nombre de usuario y contraseña.
#### Asociación:
Organización presidida actualmente por nuestra clienta y sobre la que se va a aplicar nuestro servicio.
#### Socio / Miembro:
Persona afiliada a la asociación a la que se presta servicio.
#### Mentorado:
Consiste en el asesoramiento a alguien de forma didáctica en alguna materia o ámbito.
#### Verificacion:
Distintivo de un archivo que muestra que un usuario ha revisado el documento antes de mostrarlo como público.
#### Publicado:
Indica si un archivo subido es visible para usuarios socios o no.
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
Concede el derecho de habilitar o deshabilitar el uso de una cuenta por completo, pero sin eliminarla.
##### de Eliminación:
Da la capacidad de eliminar cuentas de usuario.

## 3. Visión general del sistema

### 3.1. Requisitos generales
#### R.G.01. Registro de material de estudio
- Como presidente de la asociación de estudio Astra, quiero centralizar el material de estudio digital para proveer un buen servicio de aprendizaje a los socios de la asociación.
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
- Usuario encargado de moderar contenidos dentro de la aplicación y crear cuentas de socio. Este cuenta con los derechos de una cuenta de socio y además puede publicar apuntes, verificarlos, ocultarlos, y restringir los permisos referentes a archivos y uso de cuentas.
#### Usuario Presidente
- Un usuario presidente tiene derechos de control total sobre los apuntes, permisos de uso de los perfiles y permisos de administración. Es el rango de máxima autoridad dentro de la gestión de permisos e información. 
#### Usuario Técnico
- Es un usuario con control total sobre las cuentas y la estructura del programa de la aplicación pudiendo proveer de un servicio de mantenimiento y gestión de errores una vez puesta en marcha la aplicación. La manipulación de datos ajenos no debe darse en ningún caso salvo un motivo de fallo justificado relacionado exclusivamente con el software funcional de la aplicación.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales
- A continuación se redactan los requisitos funcionales que describen las principales funcionalidades que NOX debe proveer. Gestionar el repositorio académico de ASTRA, permitiendo a los estudiantes compartir, consultar y utilizar recursos académicos bajo un sistema de control de acceso y moderación. Así, los requisitos funcionales son los siguientes:

#### R.F.01. Registro de usuarios: 
Como presidente, quiero permitir a los administradores crear una cuenta de usuario entregando los datos personales que la aplicación les pida, para que Nox pueda identificar los usuarios que accedan al sistema. 

#### R.F.02. Autenticación de usuarios: 
Como presidente, quiero que Nox permita realizar inicio y cierre de sesión aplicando un método de autenticación para que los usuarios puedan identificarse. 

#### R.F.03. Gestión de roles y permisos: 
Como presidente, quiero diferenciar entre usuarios ordinarios y autorizados, permitiendo establecer roles y permisos distintos para gestionar y controlar las funciones que cada usuario pueda desempeñar. 

#### R.F.04. Control de acceso al repositorio: 
Como presidente, quiero limitar el acceso al repositorio de recursos académicos según se sea usuario o no, para tener un control del acceso a Nox. 

#### R.F.05. Liberación de recursos académicos: 
Como presidente, quiero permitir que los usuarios suban sus recursos y que estén disponibles para el resto de usuarios una vez revisados, para quedar al libre uso del resto de miembros. 

#### R.F.06. Gestión de información de los recursos: 
Como  administrador, quiero gestionar y clasificar correctamente la información de cada recurso académico liberado, para mejorar la gestión de los archivos. Asimismo, también debe garantizar al usuario la posibilidad de eliminar dicho recurso antes de ser verificado por un administrador.  

#### R.F.07. Revisión de recursos: 
Como administrador, quiero asegurar que los recursos publicados cumplen la normativa vigente de ASTRA, posibilitando a los usuarios autorizados visualizar el material que esté pendiente de revisión y tomar la decisión de si cumplen los criterios correspondientes para ser lanzados, para evitar la existencia dentro de Nox de archivos que no sean válidos. 

#### R.F.08. Aprobación y rechazo de recursos: 
Como administrador, quiero redactar el porqué de la eliminación o rechazo de un recurso académico liberado, para dejar constancia de una justificación válida para dicha decisión. 

#### R.F.09. Retirada de recursos: 
Como administrador, quiero retirar recursos académicos que hayan sido subidos cuando se detecte el incumplimiento de la normativa o cualquier otra razón que justifique su retirada, para no tener archivos dentro de Nox que dañen la plataforma, en cualquier sentido. 

#### R.F.10. Búsqueda de recursos: 
Como usuario, quiero poder buscar los recursos académicos que desee mediante el medio correspondiente para poder encontrar mis archivos más rápidamente. 

#### R.F.11. Filtrado de recursos. 
Como presidente, quiero permitir que a la hora de buscar dichos recursos pueda aplicarse un filtrado por parámetros como la asignatura, carrera o curso, para alcanzar más rápido al resultado deseado. 

#### R.F.12. Consulta de recursos: 
Como usuario, quiero realizar una búsqueda de recursos académicos en un rango de archivos a elegir, para tener conocimiento de las opciones acordes a mis necesidades.

#### R.F.13. Descarga de recursos: 
Como administrador, quiero que los archivos puedan descargarse a elección del usuario contabilizando el número de descargas para cada archivo, para recabar datos de utilidad o fiabilidad entre otros.

#### R.F.14. Reporte de recursos: 
Como usuario, quiero poder detectar materiales que infrinjan normas de ASTRA, teniendo la posibilidad de comunicar incidencias relacionadas con el recurso académico para poder calificar la utilidad de los archivos mediante un sistema de calificación. 

#### R.F.15. Gestión de incidencias y moderación: 
Como presidente, quiero gestionar las incidencias comunicadas por los usuarios para emprender las acciones correspondientes sobre los usuarios que hayan subido el recurso académico infractor. 

#### R.F.16. Gestión de usuarios: 
Como administrador, quiero gestionar las cuentas de los usuarios, para mantener el control de acceso a Nox mediante un panel de administrador donde se pueda añadir, editar y eliminar cuentas de ususario así como nivel de permisos, derechos de descargas de archivos... etc. 

#### R.F.17. Suspensión y restauración del acceso: 
Como administrador, quiero poder suspender las cuentas a los usuarios en caso de incumplir la normativa así como la posibilidad de restaurarlas posteriormente, para poder permitir de nuevo la visualización de archivos y recursos de Nox. 

#### R.F.18. Gestión del estado de los recursos: 
Como administrador, quiero actualizar el estado de cada recurso (pendiente de revisión, aprobado, rechazado, retirado) para determinar si el archivo puede ser descargado por los estudiantes. 

#### R.F.19. Registro de mentorías
Como presidente quiero que queden registradas todas las mentorías en realización junto con la asigatura sobre la que trata y el material que utiliza para gestionar la información referente a las actividades de mentoría.

#### R.F.20. Petición de recursos: 
Como presidente quiero 	que los usuarios puedan realizar peticiones sobre el material concreto demandado siendo los administradores los responsables de satisfacer las peticiones para complementar los servicios ofrecidos por la aplicación.

#### 4.1.1. Requisitos de información

##### R.I.01. Información visible de los archivos

- Como socio quiero poder acceder a la siguiente información de cada archivo:
    - Autor
    - Fecha de subida
    - Formato
    - Dirección del archivo (enlace)
    - Nº de descargas
    - Valoración, que consta de:
	    - Puntuación 
	    - Reseña
	    - Respuesta de administrador
    - Verificación
    - Asignatura, que debe poseer la información:
        - Nombre de la asignatura
        - Titulación
        - Año de la carrera

##### R.I.02. Información visible de las cuentas de los usuarios

- Como usuario quiero poder acceder a la siguiente información de las cuentas:
    - Nombre de usuario
    - Contraseña
    - Rol
    - Archivos, que debe de contar con:
        - Archivo
    - Información personal, que debe constar de:
        - Nombre
        - Apellidos
        - Nº de socio
        - Teléfono
        - Dirección
        - Correo
    - Permisos, que a su vez consta de:
	    - Permiso de descarga
        - Permiso de subida
        - Permiso eliminación
        - Permiso administrador
        - Permiso de verificación
        - Permiso de registro
        - Permiso de uso de cuenta

##### R.I.03. Información visible de las mentorías

- Como socio quiero poder acceder a la siguiente información de las mentorías:
	- Mentor
	- Mentorado
	- Asignatura
	- Archivos
    - Fecha de inicio


##### R.I.04. Información visible de las peticiones

- Como socio quiero poder acceder a la siguiente información de las peticiones:
	- Usuario
	- Asignatura
	- Formato
	- Mensaje del usuario
	- Leído
	- Cumplida
	- Archivo

#### 4.1.2. Reglas de negocio
##### R.N.01. Criterio de validación de material

- Como presidente de la asociación quiero que los archivos verificados solo reciban este criterio tras haber sido revisados por al menos dos administradores distintos para asegurar la diversidad de opinion en los archivos

**Prueba de aceptación**

- Cuando un archivo es revisado por un administrador no aparece como verificado
- Cuando un archivo es revisado por un segundo administrador aparece como verificado
- Cualquier revision posterior no modifica su estado de verificado

##### R.N.02. Organización de acceso a aplicación

- Como presidente quiero que todos lo usuarios posean un perfil completo (Nombre, contraseña, etc) dentro de la aplicación para poder ser fácilmente reconocibles

**Prueba de aceptación**

- Todos los usuarios cuentan con un perfil
- El perfil de todos los usuarios está completo (Cuentan con nombre, contraseña, etc)
##### R.N.03. Mantenimiento eficiente

- Como presidente quiero tener la posibilidad de delegar el mantenimiento de la aplicación mediante un usuario técnico que tenga la exclusividad de acceso al código.

**Prueba de aceptación**

- Como técnico tengo acceso al código
- Como usuario distinto a técnico no tengo acceso al código
##### R.N.04. Inicio de sesión

- Como presidente quiero que los usuarios deban iniciar sesión a la aplicación mediante la información de su perfil (nombre/número de socio y contraseña) para facilitar su acceso a la aplicación

**Prueba de aceptación**

- Al intentar iniciar sesión debo introducir mi nombre/número de socio y contraseña
- Si no introduzco mi nombre/número de socio y contraseña correctamente no puedo iniciar sesión
##### R.N.05. Control sobre socios

- Como presidente quiero que solo puedan subir archivos los socios con antigüedad superior a una semana para asegurar el completo conocimiento de la normativa de la asociación por parte de los socios

**Prueba de aceptación**

- Si soy un socio con una antigüedad menor a una semana e intento subir un archivo me da error
- Si soy un socio con una antigüedad superior a una semana e intento subir un archivo no me da error
##### R.N.06. Medidas para la moderación

- Como administrador quiero que los usuarios suspendidos no puedan subir ni descargar archivos para mantener la calidad del contenido de la aplicación, sin impedir el estudio de los usuarios y como aliciente al uso correcto de la aplicación

**Prueba de aceptación**

- Como administrador puedo suspender a usuarios
- Si estoy en una cuenta suspendida he intento subir o descargar archivos me da error
##### R.N.07. Preservación de material

- Como presidente quiero que las cuentas de los usuarios puedan ser eliminadas permanentamente sin afectar a los archivos que hayan subido previamente, apareciendo en estos el autor como [borrado] para poder mantener un ambiente activo dentro de la aplicación sin eliminar contenido ya presente

**Prueba de aceptación**

- La cuenta de un usuario es eliminada
- Intento iniciar sesión a esa cuenta y me da error
- El contenido subido por esa cuenta sigue disponible
- El autor del contenido subido por este usuario aparece como [borrado]
##### R.N.08. Protección sobre derechos propios

- Como técnico quiero que los usuarios no tengan acceso o derecho de manipulación de ningunos de sus permisos propios, para mantener la estabilidad de la jerarquía de permisos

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

- Como administrador quiero que todas las cuentas de los socios sean automáticamente suspendidas en septiembre de cada año y los administradores tengamos que reactivarlas, para mantener la aplicación acorde a la renovación de miembros de la asociación ASTRA

**Prueba de aceptación**

- Llegado septiembre todas las cuentas de los socios son suspendida
- Como socio si intento subir o descargar archivos me da error
- Como administrador, presidente o técnico no me veo afectado
##### R.N.11. Control de calidad y utilidad

- Como presidente quiero que los archivos de cursos anteriores sean eliminados si no supera cierto numero de descargas o presentan más de cierta puntuación, para mantener solo los archivos realmente útiles

**Prueba de aceptación**

- Si el archivo supera cierto numero de descargas no es eliminado al comienzo del próximo curso
- Si el archivo supera cierta puntuación no es eliminado al comienzo del próximo curso
- Si el archivo no supera cierto numero de descargas es eliminado al comienzo del próximo curso
- Si el archivo no supera cierta puntuación  es eliminado al comienzo del próximo curso

##### R.N.12. Control sobre el formato de los archivos
- Como administrador quiero que los archivos que se suban a la aplicación tengan un tamaño límite de 50 MB y sean del tipo .pdf, .png, .jpg, .zip y extensiones propias de lenguajes de programación, para mantener el correcto funcionamiento e interacción con los usuarios.

**Prueba de aceptación**

- Intento subir un archivo de más de 50 MB, me da error.
- Intento subir un archivo que no sea de las extensiones mencionadas, me da error.
- En caso contrario puedo subir el archivo.
##### R.N.13. Permisos de edición de los socios

- Como socio debo poder editar toda la información sobre mi cuenta salvo los permisos, la asignatura y formato de mis archivos y de mis peticiones junto con el mensaje de usuario en esa última. También debo poder editar la valoración de los archivos ajenos, todo esto para poder hacer correcto uso de la aplicación 

**Prueba de aceptación**

- Cuando soy socio e intento editar la información sobre mi cuenta, asignatura y formato de mis archivos y valoración de los ajenos, mis peticiones o el mensaje de usuario de estas, no me da error
- Si soy socio e intento editar cualquier otra cosa me da error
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



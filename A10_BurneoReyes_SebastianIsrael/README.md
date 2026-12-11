# A10 - Prueba de conexión

El conector (en este caso MySQL Connector/J) es el driver JDBC que hace de intermediario entre la aplicación Java y el 
servidor MySQL: implementa la API estándar de JDBC (`DriverManager`, `Connection`...) y se encarga por debajo de abrir
la conexión, autenticarse y traducir cada llamada al protocolo propio de MySQL. La aplicación usa uno en lugar de
comunicarse directamente con MySQL porque implementar ese protocolo a mano (sockets, paquetes, autenticación, tipos de 
datos) sería muy costoso y propenso a errores, y así el programador solo trabaja con una interfaz común y le basta con 
una URL, un usuario y una contraseña. Como ventaja, el código queda desacoplado del motor de base de datos, de modo que 
cambiar de MySQL a otro SGBD solo exige cambiar el driver y la URL, sin reescribir el acceso a datos. Como 
inconveniente, se añade una dependencia externa que hay que mantener en el `pom.xml` con su versión, y si no está en el 
classpath la aplicación ni siquiera conecta (`No suitable driver found`).
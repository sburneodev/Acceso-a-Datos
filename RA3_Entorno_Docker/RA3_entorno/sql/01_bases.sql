-- Bases de datos del RA3. Se ejecuta solo la PRIMERA vez que arranca el
-- contenedor, porque docker-compose monta esta carpeta en
-- /docker-entrypoint-initdb.d. Si ya lo levantaste antes y quieres volver a
-- ejecutarlo: docker compose down -v && docker compose up -d
--
-- Aqui solo se crean las bases VACIAS. Las tablas y los datos los genera cada
-- proyecto al arrancar, con Hibernate: por eso todos los alumnos acaban con
-- exactamente lo mismo sin tener que cargar nada a mano.
--
-- La excepcion son las dos soluciones de la actividad evaluable, que usan
-- ddl-auto=validate: esas NO crean su esquema y traen su propio .sql dentro
-- del zip, en su carpeta sql/.

CREATE DATABASE IF NOT EXISTS biblioteca            CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS academia_jpa          CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS biblioteca_jpa        CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS tienda_criteria       CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS banco_transacciones   CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS inventario_avanzado   CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS gestion_usuarios      CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS gestion_usuarios_web  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

SELECT schema_name AS 'Bases creadas para el RA3'
FROM information_schema.schemata
WHERE schema_name NOT IN ('information_schema','performance_schema','mysql','sys')
ORDER BY schema_name;

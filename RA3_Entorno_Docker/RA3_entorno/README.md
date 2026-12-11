# RA3 · Entorno de bases de datos

Un solo MySQL con las ocho bases que necesitan los proyectos del RA3. Se levanta
una vez al empezar y sirve para todos los bloques: no hay que arrancar y parar
nada entre actividades.

---

## 1. Qué necesitas

| | Cómo se comprueba |
|---|---|
| **Docker Desktop** arrancado | `docker --version` responde |

Nada más. MySQL va dentro del contenedor: **no hay que instalarlo en Windows**.

## 2. Levantarlo

Descomprime el `.zip` en una ruta **sin espacios ni tildes** y, desde esa
carpeta:

```bash
docker compose up -d
```

La primera vez tarda un poco: descarga MySQL y crea las bases. Para ver que está
listo:

```bash
docker compose ps
```

Tiene que poner `healthy`. Si pone `starting`, espera unos segundos más.

## 3. Comprobar que las bases están

```bash
docker exec mysql-ra3 mysql -uroot -proot -e "SHOW DATABASES;"
```

Deben aparecer estas ocho:

| Base de datos | Para qué bloque |
|---|---|
| `biblioteca` | Bloque 1 · Hibernate |
| `academia_jpa` | Bloque 2 · JPA |
| `biblioteca_jpa` | Bloque 3 · Ciclo de vida |
| `tienda_criteria` | Bloque 4 · Criteria API |
| `banco_transacciones` | Bloque 5 · Transacciones |
| `inventario_avanzado` | Bloque 6 · Inventario |
| `gestion_usuarios` | Actividad evaluable |
| `gestion_usuarios_web` | Actividad evaluable (versión web) |

## 4. Los datos: ¿por qué no hay que cargar nada?

Las tablas y los datos **los crea cada proyecto al arrancar**, con Hibernate. Por
eso todos acabáis con exactamente lo mismo sin cargar ningún script, y podéis
ejecutar las actividades las veces que queráis.

Hay dos comportamientos distintos y conviene saberlo:

- Los bloques 3, 4, 5 y 6 usan `create-drop`: **borran y recrean su esquema en
  cada ejecución**. Si añades datos y vuelves a lanzar, desaparecen. Es a
  propósito: así cada prueba parte de cero.
- Los bloques 1 y 2 usan `update`: **conservan lo que haya**. Si quieres
  empezar limpio, borra esa base y vuelve a crearla.

La excepción son las dos soluciones de la actividad evaluable, que usan
`validate`: esas **no crean nada** y traen su propio `.sql` dentro del zip, en su
carpeta `sql/`. Hay que cargarlo antes de arrancarlas.

## 5. Conexión desde los proyectos

Ya viene configurada en cada uno. Por si necesitas comprobarla:

| | |
|---|---|
| Host | `localhost` |
| Puerto | `3306` |
| Usuario | `root` |
| Contraseña | `root` |

> Contraseña `root` a propósito: es un entorno de prácticas en tu propio
> ordenador, al que solo se llega desde `127.0.0.1`. En un servicio de verdad
> esto no se hace nunca.

## 6. Si algo falla

| Mensaje | Qué pasa |
|---|---|
| `port is already allocated` | Ya tienes un MySQL en el 3306. Cambia el `3306:` de la izquierda por `3307:` en `docker-compose.yml` y el puerto en la URL de los proyectos |
| `Unknown database 'xxx'` | El contenedor arrancó sin el script. `docker compose down -v && docker compose up -d` |
| `Communications link failure` | El contenedor no está arriba: `docker compose ps` |
| `Access denied for user 'root'` | Contraseña distinta: si ya tenías el volumen creado de antes, `docker compose down -v` |
| `Public Key Retrieval is not allowed` | Falta `allowPublicKeyRetrieval=true` en la URL del proyecto |

## 7. Al terminar el curso

```bash
docker compose down -v
```

Borra el contenedor **y los datos**. Hasta entonces, `docker compose stop` los
conserva.

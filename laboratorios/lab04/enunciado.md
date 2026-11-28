# Lab 04 · Primeros pasos con PostgreSQL y pgAdmin usando Docker

Material de apoyo del profesor: `Plano_Estructural_de_PostgreSQL.pptx` y `pgAdmin_4_Command_Center.pptx`.

Vamos a instalar y ejecutar **PostgreSQL**, un sistema gestor de bases de datos relacionales, y **pgAdmin**, una herramienta gráfica para administrarlo. Ambos se ejecutarán en contenedores Docker, por lo que no será necesario instalar PostgreSQL directamente en Windows.

Una vez arrancados los contenedores, nos conectaremos a PostgreSQL mediante pgAdmin y realizaremos estas tareas:

- Crear una base de datos llamada `prueba`.
- Crear una tabla `alumnos`.
- Crear una tabla `notas`.
- Insertar algunos registros de ejemplo.
- Relacionar ambas tablas mediante una clave primaria y una clave foránea.
- Consultar los datos para comprobar cómo funciona la relación.

## 2. Objetivos de aprendizaje

Al finalizar la práctica, el alumno será capaz de:

- Diferenciar PostgreSQL de pgAdmin.
- Conectarse a un servidor de bases de datos.
- Crear bases de datos y tablas.
- Diferenciar filas, columnas y registros.
- Comprender las claves primarias y las claves foráneas.
- Entender una relación de tipo uno a muchos entre dos tablas.

## 3. Conceptos previos

- **Docker.** Permite ejecutar aplicaciones aisladas en contenedores. En esta práctica tendremos un contenedor para PostgreSQL y otro para pgAdmin.
- **PostgreSQL.** Es el servidor que almacena y gestiona las bases de datos, las tablas y sus registros.
- **pgAdmin.** Es una aplicación gráfica que permite administrar PostgreSQL sin tener que escribir todas las órdenes manualmente.

> **Importante:** pgAdmin no es la base de datos. Es la herramienta que utilizaremos para conectarnos al servidor PostgreSQL y trabajar con él.

## 4. Arquitectura que vamos a montar

```
Contenedor · pgAdmin                Contenedor · PostgreSQL
Interfaz gráfica · Puerto 5050  ──▶  Servidor de base de datos · Puerto 5432
```

Los contenedores se comunicarán a través de una red Docker.

## 5. Paso 1. Comprobar que Docker está instalado

Antes de empezar, abre Docker Desktop y comprueba que está funcionando.

1. Abre Docker Desktop.
2. Espera a que indique que Docker está en ejecución.
3. Abre una terminal de Windows: PowerShell.
4. Ejecuta:

```bash
docker --version
```

Después, comprueba Docker Compose:

```bash
docker compose version
```

Si ambos comandos muestran una versión, podemos continuar.

Si aparece un mensaje indicando que no se reconoce el comando, hay que revisar la instalación de Docker Desktop o su configuración.

## 6. Paso 2. Crear la carpeta de trabajo

Vamos a guardar la configuración en una carpeta llamada `practica-postgres`.

Por ejemplo, desde PowerShell:

```bash
mkdir practica-postgres
cd practica-postgres
```

Dentro de esa carpeta crearemos un archivo llamado `docker-compose.yml`.

La estructura será:

```
practica-postgres/
└── docker-compose.yml
```

### ¿Qué es docker-compose.yml?

Es un archivo de configuración que describe los contenedores que queremos ejecutar, sus puertos, las contraseñas de acceso y la comunicación entre ellos.

En lugar de configurar cada contenedor manualmente, Docker Compose leerá este archivo y levantará todo el entorno.

## 7. Paso 3. Configurar PostgreSQL y pgAdmin

Crea el archivo `docker-compose.yml` con el siguiente contenido.

```yaml
services:
  postgres:
    image: postgres:17
    container_name: postgres-prueba
    environment:
      POSTGRES_USER: admin
      POSTGRES_PASSWORD: ClaseDB2026!
      POSTGRES_DB: postgres
    ports:
      - "5432:5432"
    volumes:
      - datos_postgres:/var/lib/postgresql/data
    networks:
      - red-bbdd
    restart: unless-stopped

  pgadmin:
    image: dpage/pgadmin4:latest
    container_name: pgadmin-prueba
    environment:
      PGADMIN_DEFAULT_EMAIL: alumno@clase.com
      PGADMIN_DEFAULT_PASSWORD: AdminClase2026!
    ports:
      - "5050:80"
    depends_on:
      - postgres
    networks:
      - red-bbdd
    restart: unless-stopped

volumes:
  datos_postgres:

networks:
  red-bbdd:
```

Qué significa cada parte:

| Elemento | Función |
| --- | --- |
| `image` | Imagen de la que Docker crea el contenedor. |
| `container_name` | Nombre identificable del contenedor. |
| `environment` | Variables de configuración, como usuario y contraseña. |
| `ports` | Conecta un puerto del ordenador con uno del contenedor. |
| `volumes` | Permite conservar los datos de PostgreSQL aunque se elimine el contenedor. |
| `networks` | Permite que los contenedores se comuniquen. |
| `depends_on` | Indica que pgAdmin depende del servicio PostgreSQL. |

En esta configuración, PostgreSQL utiliza el puerto `5432`, mientras que pgAdmin se abre desde el puerto `5050` de nuestro ordenador.

> **Seguridad:** estas contraseñas son únicamente para una práctica local. No deben reutilizarse en un servidor real ni publicarse en un repositorio.

## 8. Paso 4. Arrancar los contenedores

Desde la terminal, situado en la carpeta donde has guardado el archivo, ejecuta:

```bash
docker compose up -d
```

Docker descargará las imágenes si es necesario y creará los dos contenedores.

El parámetro `-d` significa que se ejecutarán en segundo plano.

Comprueba que están funcionando:

```bash
docker compose ps
```

Deberías encontrar los servicios `postgres` y `pgadmin` con estado de ejecución. La primera vez, la descarga de las imágenes puede tardar unos minutos.

Si alguno no arranca, consulta los registros:

```bash
docker compose logs postgres
```

O bien:

```bash
docker compose logs pgadmin
```

### Comprobación visual

También puedes abrir Docker Desktop y entrar en el apartado **Containers**. Allí deberían aparecer los dos contenedores de esta práctica.

## 9. Paso 5. Abrir pgAdmin en el navegador

Abre el navegador y escribe esta dirección: <http://localhost:5050>

Inicia sesión con los datos configurados en Docker Compose:

| Campo | Valor |
| --- | --- |
| Correo electrónico | `alumno@clase.com` |
| Contraseña | `AdminClase2026!` |

Si aparece la pantalla principal de pgAdmin, hemos conseguido arrancar la herramienta gráfica.

Todavía no hemos registrado el servidor PostgreSQL: ese será el siguiente paso.

## 10. Paso 6. Conectar pgAdmin con PostgreSQL

Esta es una de las partes más importantes de la práctica, porque nos permite comprender cómo se comunican dos aplicaciones ejecutadas en contenedores diferentes.

En pgAdmin:

1. Busca **Servers** en el panel izquierdo.
2. Haz clic con el botón derecho sobre **Servers**.
3. Selecciona **Register → Server...**.

Aparecerá una ventana con varias pestañas.

En la pestaña **General**, introduce:

| Campo | Valor |
| --- | --- |
| Name | `PostgreSQL clase` |

En la pestaña **Connection**, introduce:

| Campo | Valor |
| --- | --- |
| Host name/address | `postgres` |
| Port | `5432` |
| Maintenance database | `postgres` |
| Username | `admin` |
| Password | `ClaseDB2026!` |
| Save password | Activado, si se desea |

Pulsa **Save**.

> **¿Por qué ponemos `postgres` en Host name/address y no `localhost`?**
> Porque pgAdmin se ejecuta dentro de su propio contenedor. Desde ese contenedor, `localhost` se refiere al propio pgAdmin, no al servidor de base de datos. Docker permite utilizar el nombre del servicio `postgres` para localizar el otro contenedor dentro de la red compartida.

Si todo funciona, aparecerá el servidor en el panel izquierdo. Despliega sus opciones y localiza **Databases**.

## 11. Paso 7. Crear la base de datos prueba

Una base de datos es un contenedor lógico que agrupa tablas y otros objetos relacionados.

Vamos a crear una base de datos que se llamará `prueba`.

En el panel izquierdo de pgAdmin:

1. Despliega **PostgreSQL clase**.
2. Haz clic con el botón derecho sobre **Databases**.
3. Selecciona **Create → Database...**.
4. En el campo **Database**, escribe `prueba`.
5. En **Owner**, selecciona `admin`.
6. Pulsa **Save**.

Ya tenemos nuestra primera base de datos.

```
PostgreSQL clase   Servidor de bases de datos
├── postgres       Base inicial de administración
└── prueba         Nuestra base de datos de trabajo
```

### Conectarnos a prueba

1. Haz clic con el botón derecho sobre la base de datos `prueba`.
2. Selecciona **Refresh** si no aparece actualizada.
3. Despliega `prueba`.
4. Localiza **Schemas → public → Tables**.

La base de datos está vacía. Vamos a crear nuestras dos primeras tablas.

## 12. Paso 8. Diseñar las tablas alumnos y notas

Antes de crear las tablas, vamos a pensar qué información queremos almacenar.

### Tabla 1. alumnos

Cada fila representará a un alumno.

| id_alumno | nombre | apellidos |
| --- | --- | --- |
| 1 | Ana | García López |
| 2 | Luis | Martín Pérez |
| 3 | Marta | Sánchez Ruiz |

- `id_alumno`: identificador único del alumno.
- `nombre`: nombre del alumno.
- `apellidos`: apellidos del alumno.

### Tabla 2. notas

Cada fila representará una nota obtenida por un alumno.

| id_nota | id_alumno | asignatura | nota |
| --- | --- | --- | --- |
| 1 | 1 | Big Data | 8.5 |
| 2 | 1 | Python | 9.0 |
| 3 | 2 | Big Data | 6.5 |
| 4 | 3 | Python | 7.5 |

Observa que el valor `id_alumno = 1` aparece en varias filas de `notas`. Esto significa que un mismo alumno puede tener varias notas.

### ¿Qué relación existe entre ambas tablas?

```
alumnos                          notas
PK · id_alumno   1 ────────── N  FK · id_alumno
Cada alumno tiene un             Cada nota pertenece
identificador único.             a un alumno.
```

Relación uno a muchos (1:N).

La relación se define mediante dos conceptos:

- **Clave primaria (PK):** identifica de forma única cada registro de una tabla.
- **Clave foránea (FK):** contiene un valor que debe corresponder con una clave válida de otra tabla.

En nuestro caso, `alumnos.id_alumno` será la clave primaria y `notas.id_alumno` será la clave foránea.

## 13. Paso 9. Crear las tablas mediante SQL

Aunque pgAdmin permite crear tablas mediante formularios gráficos, vamos a utilizar su herramienta **Query Tool** para conocer el lenguaje SQL.

SQL es el lenguaje que se utiliza para crear estructuras, insertar datos y consultar bases de datos relacionales.

En pgAdmin:

1. Selecciona la base de datos `prueba`.
2. Haz clic con el botón derecho sobre ella.
3. Selecciona **Query Tool**.
4. Copia el siguiente código en el editor.
5. Pulsa el botón de ejecutar, normalmente identificado con el icono de un rayo o mediante `F5`.

```sql
-- Tabla de alumnos
CREATE TABLE alumnos (
    id_alumno INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL
);

-- Tabla de notas
CREATE TABLE notas (
    id_nota INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_alumno INTEGER NOT NULL,
    asignatura VARCHAR(80) NOT NULL,
    nota NUMERIC(4,2) NOT NULL
        CHECK (nota >= 0 AND nota <= 10),

    CONSTRAINT fk_notas_alumnos
        FOREIGN KEY (id_alumno)
        REFERENCES alumnos(id_alumno)
);
```

### Explicación del código

| Elemento SQL | ¿Qué hace? |
| --- | --- |
| `CREATE TABLE` | Crea una tabla. |
| `INTEGER` | Almacena números enteros. |
| `VARCHAR(50)` | Almacena texto de hasta 50 caracteres. |
| `NOT NULL` | Impide que el campo quede vacío. |
| `PRIMARY KEY` | Define la clave primaria. |
| `GENERATED ALWAYS AS IDENTITY` | Genera automáticamente un identificador numérico. |
| `NUMERIC(4,2)` | Permite almacenar números con decimales, como `8.50`. |
| `CHECK` | Impone una condición sobre los valores. |
| `FOREIGN KEY` | Define una clave foránea. |
| `REFERENCES` | Indica la tabla y columna a las que se hace referencia. |

> **Importante:** hemos escrito `notas` en minúsculas. En PostgreSQL, los identificadores sin comillas dobles se interpretan en minúsculas, por lo que escribir `Notas` sin comillas también crearía una tabla llamada `notas`. Para evitar confusiones, utilizaremos minúsculas en los nombres de tablas y columnas.

Si ejecutas el código una segunda vez, PostgreSQL mostrará un error porque las tablas ya existen. No es necesario repetirlo cuando la creación se ha realizado correctamente.

## 14. Paso 10. Comprobar que las tablas se han creado

Vuelve al panel izquierdo de pgAdmin y despliega:

```
Servers → PostgreSQL clase → Databases → prueba → Schemas → public → Tables
```

Haz clic con el botón derecho sobre **Tables** y selecciona **Refresh**.

Deberían aparecer:

- `alumnos`
- `notas`

Despliega cada tabla para ver sus columnas. Según la versión de pgAdmin, puedes encontrar apartados como **Columns**, **Constraints** y **Indexes**.

- En `alumnos`, comprueba que `id_alumno` es clave primaria.
- En `notas`, comprueba que `id_nota` es clave primaria y que `id_alumno` tiene una restricción de clave foránea.

## 15. Paso 11. Insertar datos de prueba

Ahora vamos a introducir algunos alumnos y sus notas.

En el Query Tool de la base de datos `prueba`, ejecuta:

```sql
-- Insertar alumnos
INSERT INTO alumnos (nombre, apellidos)
VALUES
    ('Ana', 'García López'),
    ('Luis', 'Martín Pérez'),
    ('Marta', 'Sánchez Ruiz');

-- Insertar notas
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES
    (1, 'Big Data', 8.50),
    (1, 'Python', 9.00),
    (2, 'Big Data', 6.50),
    (3, 'Python', 7.50),
    (3, 'Big Data', 8.00);
```

### ¿Por qué no hemos indicado id_alumno al insertar los alumnos?

Porque PostgreSQL genera automáticamente el identificador gracias a `GENERATED ALWAYS AS IDENTITY`.

En cambio, en la tabla `notas` sí indicamos `id_alumno`, porque necesitamos señalar a qué alumno pertenece cada nota.

En esta primera práctica los identificadores serán 1, 2 y 3, ya que estamos partiendo de tablas nuevas. En una base de datos real no debemos asumir que los identificadores siempre empiezan por 1 o que son consecutivos.

## 16. Paso 12. Consultar los datos de cada tabla

Ejecuta estas dos consultas, una cada vez.

Para consultar los alumnos:

```sql
SELECT *
FROM alumnos;
```

Para consultar las notas:

```sql
SELECT *
FROM notas;
```

El símbolo `*` significa que queremos obtener todas las columnas de la tabla.

Deberías comprobar que existen tres alumnos y cinco notas.

También puedes consultar solo algunas columnas:

```sql
SELECT nombre, apellidos
FROM alumnos;
```

Y ordenar las notas de mayor a menor:

```sql
SELECT *
FROM notas
ORDER BY nota DESC;
```

Con estas consultas ya has aprendido a recuperar datos almacenados en una base de datos relacional.

## 17. Paso 13. Consultar las dos tablas relacionadas

Hasta ahora hemos consultado las tablas por separado. Sin embargo, una de las grandes ventajas de las bases de datos relacionales es que podemos combinar información de varias tablas.

Ejecuta:

```sql
SELECT
    alumnos.nombre,
    alumnos.apellidos,
    notas.asignatura,
    notas.nota
FROM alumnos
INNER JOIN notas
    ON alumnos.id_alumno = notas.id_alumno
ORDER BY alumnos.nombre, notas.asignatura;
```

El resultado debería ser similar a este:

| nombre | apellidos | asignatura | nota |
| --- | --- | --- | --- |
| Ana | García López | Big Data | 8.50 |
| Ana | García López | Python | 9.00 |
| Luis | Martín Pérez | Big Data | 6.50 |
| Marta | Sánchez Ruiz | Big Data | 8.00 |
| Marta | Sánchez Ruiz | Python | 7.50 |

### ¿Qué ha ocurrido?

La sentencia `INNER JOIN` combina los registros de `alumnos` y `notas` cuando se cumple la condición:

```sql
alumnos.id_alumno = notas.id_alumno
```

Por ejemplo, las dos notas de Ana se asocian con su nombre y apellidos. No hemos tenido que repetir el nombre y los apellidos en cada fila de la tabla `notas`.

Esta separación evita duplicar información y facilita su mantenimiento.

## 18. Paso 14. Comprobar que la relación funciona

Vamos a comprobar que la clave foránea protege la integridad de los datos.

Ejecuta esta sentencia por separado:

```sql
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES (999, 'Big Data', 10.00);
```

PostgreSQL debe rechazar la inserción porque no existe ningún alumno con `id_alumno = 999`.

Esto es precisamente lo que consigue la clave foránea: evita que una nota quede asociada a un alumno inexistente.

Prueba también esta otra sentencia:

```sql
INSERT INTO notas (id_alumno, asignatura, nota)
VALUES (1, 'Big Data', 12.00);
```

También debe rechazarse porque hemos establecido que la nota debe estar entre 0 y 10 mediante la restricción `CHECK`.

No te preocupes si aparece un mensaje de error: en estas dos comprobaciones, el error es el resultado esperado.

## 19. Paso 15. Comprender qué ocurre si se detienen los contenedores

Vamos a comprobar el funcionamiento de Docker.

En la terminal, ejecuta:

```bash
docker compose stop
```

Los contenedores se detendrán. La página de pgAdmin dejará de responder mientras esté parado.

Ahora vuelve a arrancarlos:

```bash
docker compose start
```

Entra de nuevo en pgAdmin y comprueba que siguen existiendo la base de datos `prueba`, las tablas y los registros.

Esto es posible porque hemos definido un volumen persistente:

```yaml
volumes:
  - datos_postgres:/var/lib/postgresql/data
```

El volumen conserva los datos de PostgreSQL aunque detengamos los contenedores.

> **Precaución:** no ejecutes `docker compose down -v` si quieres conservar los datos de esta práctica, porque la opción `-v` elimina también los volúmenes asociados.

## 20. Actividades de Reflexión

Contesta a estas preguntas en tu cuaderno de prácticas.

**1. ¿Cuál es la diferencia entre PostgreSQL y pgAdmin?**

- Son dos gestores de bases de datos independientes.
- PostgreSQL almacena los datos y pgAdmin permite administrarlo gráficamente.
- pgAdmin almacena los datos y PostgreSQL solo muestra tablas.

**2. ¿Qué representa cada fila de la tabla alumnos?**

- Una base de datos
- Una columna
- Un alumno

**3. ¿Qué función cumple la clave primaria?**

- Identifica de forma única cada registro.
- Permite duplicar identificadores.
- Conecta directamente con Docker.

**4. ¿Qué relación existe entre alumnos y notas?**

- Uno a uno
- Uno a muchos
- Muchos a ninguno

**5. ¿Qué ocurre si insertamos una nota para el alumno 999, que no existe?**

- Se crea automáticamente el alumno.
- Se acepta la nota sin restricciones.
- PostgreSQL rechaza la inserción por la clave foránea.

## 22. Propuesta práctica para los alumnos: ampliar la base de datos

En parejas, ampliad la base de datos `prueba` para incorporar una tercera tabla llamada `asignaturas`.

La tabla tendrá, al menos, los campos `id_asignatura` y `nombre_asignatura`.

A continuación:

1. Cread la tabla mediante SQL.
2. Insertad dos asignaturas: Big Data y Python.
3. Modificad la tabla `notas` para que incluya `id_asignatura` como clave foránea.
4. Actualizad los registros de `notas` para que cada nota esté asociada a una asignatura.
5. Ejecutad una consulta que muestre el nombre del alumno, la asignatura y la nota obtenida.
6. Dibujad el modelo de las tres tablas e identificad sus claves primarias y foráneas.

**Reflexión:** ¿por qué es mejor guardar las asignaturas en una tabla independiente en lugar de escribir su nombre directamente en cada registro de notas?

---

# Lab 04b · Ingesta de datos en PostgreSQL

Material adjunto: `datos.zip` (los ficheros `alumnos.csv` y `notas.csv`).

## Guía de la ingesta de datos con COPY en PostgreSQL + pgAdmin

Esta guía recoge todos los pasos ejecutados para preparar y realizar la ingesta de los ficheros `alumnos.csv` y `notas.csv` en la base de datos `prueba` que corre en Docker.

**La idea central en una frase:**

> pgAdmin **no** ejecuta el `COPY` en el ordenador del alumno, lo ejecuta **dentro del contenedor de PostgreSQL**. Por eso los CSV tienen que estar accesibles dentro del contenedor, y la ruta que se escribe en el `COPY` es la ruta **del contenedor** (Linux), no la de Windows.

## 0. Punto de partida

Estructura del proyecto:

```
C:\Users\user\Documents\labPstgrades\
├── docker-compose.yml        <- definición de los servicios PostgreSQL y pgAdmin
└── datos\                    <- carpeta NUEVA que contiene los CSV
    ├── alumnos.csv
    └── notas.csv
```

Servicios en marcha (levantados con `docker compose up -d`):

| Servicio | Contenedor | Imagen | Puerto host |
| --- | --- | --- | --- |
| Base de datos | `postgres-prueba` | `postgres:17` | 5432 |
| Administrador web | `pgadmin-prueba` | `dpage/pgadmin4:latest` | 5050 |

Tablas ya creadas por el alumnado en la base de datos `prueba`:

```
prueba.public.alumnos
  id_alumno | integer | GENERATED ALWAYS AS IDENTITY | PRIMARY KEY
  nombre    | varchar(50)  NOT NULL
  apellidos | varchar(100) NOT NULL

prueba.public.notas
  id_nota    | integer | GENERATED ALWAYS AS IDENTITY | PRIMARY KEY
  id_alumno  | integer | NOT NULL  -> FOREIGN KEY (alumnos.id_alumno)
  asignatura | varchar(80) NOT NULL
  nota       | numeric(4,2) NOT NULL  CHECK (nota BETWEEN 0 AND 10)
```

## Paso 1. Crear los ficheros CSV

**Qué se hizo:** crear dos ficheros de datos en la carpeta `labPstgrades\datos\`: `alumnos.csv` (20 filas) y `notas.csv` (40 filas).

**Dónde están (en el ordenador):**

```
C:\Users\user\Documents\BIG DATA SOLO LAB\labPstgrades\datos\alumnos.csv
C:\Users\user\Documents\BIG DATA SOLO LAB\labPstgrades\datos\notas.csv
```

**Contenido de `alumnos.csv`** (cabecera + 20 registros):

```
nombre,apellidos
Lucía,Fernández Gómez
Marcos,Ruiz Delgado
Ainhoa,Torres Navarro
...
Andrés,Guerrero Salas
```

**Contenido de `notas.csv`** (cabecera + 40 registros; 2 notas por alumno):

```
id_alumno,asignatura,nota
1,Big Data,8.75
1,Bases de Datos,7.50
2,Big Data,6.25
...
20,Bases de Datos,8.75
```

**Decisión importante (didáctica):**

- En `alumnos.csv` **no aparece `id_alumno`**, porque la columna es `GENERATED ALWAYS AS IDENTITY`: la genera PostgreSQL automáticamente (1, 2, 3…). Si se incluyera, PostgreSQL daría error al intentar escribir en una columna identity.
- En `notas.csv` **sí aparece `id_alumno`**, porque es una clave foránea que apunta a `alumnos.id_alumno`; sin ese valor no se puede saber a quién pertenece cada nota.
- La columna `id_nota` de `notas` tampoco se incluye: también es identity.
- Codificación UTF-8 y uso de la coma como separador (formato CSV estándar en inglés). Los acentos (Lucía, Fernández) se conservan correctamente porque la base de datos y los CSV son UTF-8.

## Paso 2. Hacer visibles los CSV dentro del contenedor (bind mount)

**El problema:** cuando lanzamos un `COPY` desde pgAdmin, quien lee el fichero es el servidor PostgreSQL (el contenedor `postgres-prueba`), no Windows. Un contenedor Docker está aislado: no ve las carpetas del ordenador. En consecuencia, una ruta como `C:\Users\...\datos\alumnos.csv` no existe dentro del contenedor.

**La solución:** un *bind mount* (montaje de carpeta del host dentro del contenedor). Se añadió una línea al servicio `postgres` en `docker-compose.yml`:

```yaml
services:
  postgres:
    image: postgres:17
    container_name: postgres-prueba
    environment:
      POSTGRES_USER: admin
      POSTGRES_PASSWORD: ClaseDB2026!
      POSTGRES_DB: postgres
    ports:
      - "5432:5432"
    volumes:
      - datos_postgres:/var/lib/postgresql/data   # volumen interno de PostgreSQL (persistencia)
      - ./datos:/datos                            # <-- NUEVO: monta la carpeta local en /datos
    networks:
      - red-bbdd
    restart: unless-stopped
```

Cómo se lee esa línea:

```
- ./datos:/datos
   │          └── ruta DENTRO del contenedor (Linux): /datos
   └── ruta en el ORDENADOR, relativa al docker-compose.yml: labPstgrades\datos
```

- `./datos` → el `./` significa "junto al docker-compose.yml", es decir, `labPstgrades\datos`.
- `/datos` → el punto donde esa carpeta "aparece" por dentro del contenedor.

Con esto, lo que se escriba en `labPstgrades\datos\alumnos.csv` en Windows se ve exactamente igual como `/datos/alumnos.csv` desde PostgreSQL.

**Por qué se usa junto al volumen `datos_postgres`:** no son lo mismo ni se sustituyen:

| Volumen | Apunta a | Para qué |
| --- | --- | --- |
| `datos_postgres` (volumen nombrado) | `/var/lib/postgresql/data` | Persistir las tablas y datos de PostgreSQL aunque se recree el contenedor |
| `./datos` (bind mount) | `/datos` | Compartir ficheros del ordenador con el contenedor para leerlos/escribirlos |

**Aplicar el cambio:** un cambio en `volumes` requiere **recrear** el contenedor (no basta con reiniciar). Se ejecutó desde `labPstgrades\`:

```bash
docker compose up -d
```

`pgadmin-prueba` no se recreó (no había cambiado), pero sigue conectado a la misma red `red-bbdd`, así que no hay que reconfigurarlo.

**Comprobación del montaje:** ver qué hay dentro de `/datos` desde el contenedor:

```bash
docker exec postgres-prueba ls -l /datos
```

Salida:

```
-rwxrwxrwx 1 root root 449 Oct 20 09:41 alumnos.csv
-rwxrwxrwx 1 root root 808 Oct 20 09:41 notas.csv
```

Si los dos ficheros aparecen, el bind mount funciona y el `COPY` podrá leerlos.

## Paso 3. Ejecutar la ingesta con COPY (desde pgAdmin)

**Dónde se ejecuta:** en pgAdmin, ventana **Query Tool** conectada a la base de datos **`prueba`** (no a `postgres`). También puede ejecutarse por terminal con `psql` para hacer pruebas.

**Orden de carga obligatorio:** primero `alumnos`, después `notas`. La clave foránea `notas.id_alumno -> alumnos.id_alumno` exige que el alumno exista antes de insertar su nota.

Sentencias ejecutadas:

```sql
-- 1) Cargar los alumnos. Se listan solo las columnas del CSV
--    (id_alumno lo genera PostgreSQL por ser IDENTITY).
COPY alumnos (nombre, apellidos)
FROM '/datos/alumnos.csv'
WITH (FORMAT csv, HEADER true);
-- Resultado: COPY 20

-- 2) Cargar las notas. Incluye id_alumno porque es la clave foránea.
COPY notas (id_alumno, asignatura, nota)
FROM '/datos/notas.csv'
WITH (FORMAT csv, HEADER true);
-- Resultado: COPY 40
```

Explicación de cada parte:

| Elemento | Significado |
| --- | --- |
| `COPY tabla (col1, col2, ...)` | Indica la tabla y el orden en que las columnas del CSV se mapean. Lo que no se nombra se deja con su valor por defecto (aquí, la columna identity). |
| `FROM '/datos/...'` | Ruta **dentro del contenedor**. El servidor PostgreSQL es quien lee el fichero. |
| `FORMAT csv` | Formato separado por comas estándar. |
| `HEADER true` | La primera línea del CSV es la cabecera y debe ignorarse al cargar. |
| `COPY n` | Confirmación: se han insertado *n* filas. |

**Por qué `COPY` y no `INSERT`:** `COPY` es la vía de carga masiva de PostgreSQL: lee el fichero y lo inserta en bloque, es mucho más rápido que cientos de `INSERT` y es la herramienta estándar para ingestas.

**Detalle de permisos:** en el contenedor los CSV aparecen como `rwxrwxrwx` (permisos totales), así que el usuario `admin` de PostgreSQL puede leerlos sin problemas.

## Paso 4. Verificar la ingesta

Comprobación del contenido cargado:

```sql
SELECT * FROM alumnos ORDER BY id_alumno;
```

```
 id_alumno |  nombre  |    apellidos
-----------+----------+-----------------
         1 | Lucía    | Fernández Gómez
         2 | Marcos   | Ruiz Delgado
         3 | Ainhoa   | Torres Navarro
         ...
        20 | Andrés   | Guerrero Salas
(20 rows)
```

```sql
SELECT count(*) AS notas, min(nota) AS min_nota, max(nota) AS max_nota FROM notas;
```

```
 notas | min_nota | max_nota
-------+----------+----------
    40 |     3.90 |     9.60
(1 row)
```

Si los recuentos coinciden con las filas de los CSV (20 y 40), la ingesta es correcta.

También se puede comprobar en pgAdmin navegando a **Databases > prueba > Schemas > public > Tables > alumnos > View/Edit Data**.

## Incidencia: filas duplicadas

La tabla `alumnos` ya contenía filas de pruebas anteriores (3 alumnos y 5 notas). **El `COPY` no sustituye datos: añade al final.** Tras el primer intento había 23 alumnos y 45 notas.

¿Qué podríamos hacer para eliminar previamente los datos anteriores si lo necesitáramos? Limpiar las tablas antes de cargar y reiniciar los contadores identity, respetando la dependencia de la clave foránea:

```sql
-- Vacía las dos tablas a la vez; CASCADE respeta la FK y RESTART IDENTITY
-- devuelve los contadores a 1.
TRUNCATE TABLE notas, alumnos RESTART IDENTITY CASCADE;

-- Y de nuevo la carga limpia:
COPY alumnos (nombre, apellidos)
FROM '/datos/alumnos.csv' WITH (FORMAT csv, HEADER true);   -- COPY 20

COPY notas (id_alumno, asignatura, nota)
FROM '/datos/notas.csv' WITH (FORMAT csv, HEADER true);     -- COPY 40
```

- `TRUNCATE` vacía las tablas de forma inmediata (más rápido que `DELETE`).
- `RESTART IDENTITY` reinicia las columnas identity a 1 (si no, el primer alumno cargado habría sido el 24).
- `CASCADE` permite vaciar `alumnos` aunque `notas` dependa de ella.

Resultado final: 20 alumnos (ids 1-20) y 40 notas limpias.

## Receta resumida para repetir la ingesta

1. Tener los CSV en `labPstgrades\datos\` (`alumnos.csv`, `notas.csv`).
2. Con el bind mount `./datos:/datos` ya en el `docker-compose.yml`, asegurarse de que el contenedor está arrancado: `docker compose up -d`.
3. Comprobar el montaje: `docker exec postgres-prueba ls -l /datos`.
4. En pgAdmin (base `prueba`), ejecutar por orden:
   1. `TRUNCATE TABLE notas, alumnos RESTART IDENTITY CASCADE;` (si se quiere recargar limpio)
   2. `COPY alumnos (nombre, apellidos) FROM '/datos/alumnos.csv' WITH (FORMAT csv, HEADER true);`
   3. `COPY notas (id_alumno, asignatura, nota) FROM '/datos/notas.csv' WITH (FORMAT csv, HEADER true);`
5. Verificar con `SELECT count(*)` y revisar los datos.

## Errores frecuentes y cómo evitarlos

| Error | Causa | Solución |
| --- | --- | --- |
| `could not open file "/datos/alumnos.csv"` | Falta el bind mount o el contenedor no se recreó | Añadir `./datos:/datos` al servicio `postgres` y ejecutar `docker compose up -d` |
| Se usa una ruta `C:\...` en el `COPY` | Windows vs. Linux | Usar siempre rutas del contenedor: `/datos/...` |
| `cannot insert into column "id_alumno"` | Se incluyó una columna identity | Omitir `id_alumno` (en `alumnos`) e `id_nota` en el `COPY` |
| `violates foreign key constraint` en `notas` | Se cargaron las notas antes o con `id_alumno` inexistentes | Cargar primero `alumnos` y usar ids válidos |
| Los ids no empiezan en 1 | La tabla tenía datos o el contador no se reinició | `TRUNCATE ... RESTART IDENTITY CASCADE` antes de cargar |
| Acentos mal (LucÃ&shy;a) | Codificación no UTF-8 | Guardar el CSV en UTF-8 y no forzar `ENCODING` distinto |

# Lab 03a-P · Análisis básico de clientes integrando múltiples fuentes de datos

> **Nota:** usar el merge para este ejemplo.

Material de apoyo del profesor: `Integración_de_Datos_con_Python.pptx` y `Data_Wrangling_Modular_con_Pandas.pptx`.

Datos para utilizar en la práctica: `Lab04a.zip` (copiados en `datasets/lab03/lab03a/`).

Una pequeña tienda online quiere mejorar su conocimiento sobre sus clientes combinando información de diferentes fuentes de datos:

1. Base de datos de ventas (simulada en un archivo CSV).
2. Fichero Excel con información de productos.
3. API simulada de opiniones en redes sociales (archivo JSON).

El objetivo es construir un pequeño sistema de análisis que permita:

- Relacionar ventas con productos.
- Incorporar valoraciones de clientes.
- Obtener una visión global del comportamiento del cliente.

Se deberá diseñar y programar una solución sencilla en Python, integrando las tres fuentes de datos.

El sistema se compone de tres fuentes:

1. **Ventas (CSV)**

   Contiene las compras realizadas:

   | cliente_id | producto_id | cantidad | precio |
   | --- | --- | --- | --- |
   | 1 | P01 | 2 | 20 |
   | 2 | P02 | 1 | 50 |
   | 3 | P01 | 1 | 20 |

2. **Productos (Excel)**

   Contiene información de los productos:

   | producto_id | nombre | categoría |
   | --- | --- | --- |
   | P01 | Ratón | Informática |
   | P02 | Teclado | Informática |

3. **Opiniones (JSON)**

   Simula una API de redes sociales:

   ```json
   [
     {"cliente_id": 1, "valoracion": 5},
     {"cliente_id": 2, "valoracion": 3},
     {"cliente_id": 3, "valoracion": 4}
   ]
   ```

Se debe identificar:

- Diferentes formatos (CSV, Excel, JSON).
- Necesidad de integración de claves comunes (`cliente_id`, `producto_id`).
- Posibles datos que faltan.
- Diferente estructura entre fuentes.
- Necesidad de normalización.

## Solución paso a paso en Python

### Importar librerías

```python
import pandas as pd
```

### Cargar las tres fuentes de datos

```python
# Ventas (CSV)
ventas = pd.read_csv("ventas.csv")

# Productos (Excel)
productos = pd.read_excel("productos.xlsx")

# Opiniones (JSON)
opiniones = pd.read_json("opiniones.json")
```

### Visualizar los datos

```python
print(ventas)
print(productos)
print(opiniones)
```

### Unir ventas con productos

```python
ventas_productos = pd.merge(ventas, productos, on="producto_id")
```

### Unir con opiniones de clientes

```python
datos_completos = pd.merge(ventas_productos, opiniones, on="cliente_id")
```

### Análisis básico

Total gastado por cliente

```python
datos_completos["total"] = datos_completos["cantidad"] * datos_completos["precio"]

gasto_cliente = datos_completos.groupby("cliente_id")["total"].sum()
print(gasto_cliente)
```

Valoración media por cliente

```python
valoracion_media = datos_completos.groupby("cliente_id")["valoracion"].mean()
print(valoracion_media)
```

Producto más vendido

```python
producto_popular = datos_completos["nombre"].value_counts()
print(producto_popular)
```

### Explicación de la solución

- Se integran datos de distintas fuentes.
- Se utilizan claves comunes para relacionar información.
- Se combinan estructuras heterogéneas en un único dataset.
- Se generan métricas básicas de negocio.

El uso de pandas permite simplificar el proceso de integración, algo fundamental en proyectos reales de Big Data.

### Propuesta de ampliación (NO REALIZAR, sólo nos planteamos posibles ideas de cómo podría crecer el proyecto)

- Limpieza de datos (valores nulos o duplicados).
- Visualización con gráficos (matplotlib).
- Análisis de correlaciones entre compras y valoraciones.

> ¿Los clientes que valoran mejor los productos gastan más dinero?
>
> - Combinar las tres fuentes de datos.
> - Calcular gasto total y valoración media.
> - Representar la relación entre ambas variables.
> - Sacar una conclusión argumentada.

---

# Lab 03b-P · Integración de información de varias fuentes mediante Python y pandas

Material de apoyo del profesor: `Modular_Python_ETL_Pipeline.pptx`.

- `Lab03b.zip`: ficheros que el profesor utilizó para elaborar la práctica, con 100 registros (copiados en `datasets/lab03/lab03b/`).
- `lab03b.zip`: ficheros utilizados en clase para explicar la práctica, con menos registros (copiados en `datasets/lab03/lab03b_clase/`).

Una empresa almacena la información de sus clientes utilizando diferentes sistemas. Los datos personales de los clientes se encuentran en un archivo CSV, las compras realizadas están almacenadas en una hoja Excel y la información de contacto procede de un servicio web que devuelve la información en formato JSON. Antes de realizar cualquier análisis, es necesario integrar toda esta información en un único conjunto de datos. Para ello deberás desarrollar un pequeño pipeline ETL utilizando Python y la biblioteca pandas.

Al finalizar esta práctica se habrán realizado los siguientes pasos:

1. Leer información desde distintas fuentes de datos.
2. Trabajar con archivos CSV, Excel y JSON.
3. Aplicar transformaciones sencillas sobre los datos.
4. Detectar y eliminar registros duplicados.
5. Normalizar formatos.
6. Integrar varios DataFrames.
7. Documentar automáticamente el proceso.
8. Generar un conjunto de datos listo para su análisis.

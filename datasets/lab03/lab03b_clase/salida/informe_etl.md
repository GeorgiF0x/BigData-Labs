# Informe del pipeline ETL

- Datos de entrada: `../../datasets/lab03/lab03b_clase`
- Ejecutado: 28/11/2026 04:53 (hora de Madrid)

## Pasos

| paso | que_hace | filas_entrada | filas_salida |
| --- | --- | --- | --- |
| extraer | Lee clientes.csv con el lector de pandas que corresponde a su formato. | — | 5 |
| extraer | Lee ventas.xlsx con el lector de pandas que corresponde a su formato. | — | 4 |
| extraer | Lee contacto.json con el lector de pandas que corresponde a su formato. | — | 3 |
| unificar_clave | Garantiza que la clave de cliente de ventas se llame id_cliente, como en las otras fuentes. | 4 | 4 |
| unificar_clave | Garantiza que la clave de cliente de contacto se llame id_cliente, como en las otras fuentes. | 3 | 3 |
| normalizar_texto | Quita espacios y pasa a título: nombre, ciudad (clientes). | 5 | 5 |
| normalizar_texto | Quita espacios y pasa a minúsculas: email (contacto). | 3 | 3 |
| convertir_fechas | Convierte fecha_alta de clientes de texto dd/mm/aaaa a fecha. | 5 | 5 |
| eliminar_duplicados | Elimina de clientes los registros repetidos (misma id_cliente). | 5 | 4 |
| eliminar_duplicados | Elimina de contacto los registros repetidos (misma id_cliente). | 3 | 3 |
| apartar_ventas_sin_cliente | Aparta las ventas cuyo id_cliente no existe en clientes. | 4 | 1 |
| integrar | Une cada venta con su cliente (inner) y con su correo (left). | 4 | 3 |
| cargar | Guarda clientes_ventas.csv en la carpeta de salida. | 3 | 3 |
| cargar | Guarda ventas_sin_cliente.csv en la carpeta de salida. | 1 | 1 |

## Resultado

- `clientes_ventas.csv`: 3 ventas de 3 clientes, 8 columnas.
- Valores vacíos: {'email': 1}.
- `ventas_sin_cliente.csv`: 1 ventas apartadas (id_cliente [1005]).

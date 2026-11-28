# Informe del pipeline ETL

- Datos de entrada: `../../datasets/lab03/lab03b`
- Ejecutado: 28/11/2026 04:53 (hora de Madrid)

## Pasos

| paso | que_hace | filas_entrada | filas_salida |
| --- | --- | --- | --- |
| extraer | Lee clientes.csv con el lector de pandas que corresponde a su formato. | — | 100 |
| extraer | Lee ventas.xlsx con el lector de pandas que corresponde a su formato. | — | 100 |
| extraer | Lee contacto.json con el lector de pandas que corresponde a su formato. | — | 100 |
| unificar_clave | Garantiza que la clave de cliente de ventas se llame id_cliente, como en las otras fuentes. | 100 | 100 |
| unificar_clave | Garantiza que la clave de cliente de contacto se llame id_cliente, como en las otras fuentes. | 100 | 100 |
| normalizar_texto | Quita espacios y pasa a título: nombre, ciudad (clientes). | 100 | 100 |
| normalizar_texto | Quita espacios y pasa a minúsculas: email (contacto). | 100 | 100 |
| convertir_fechas | Convierte fecha_alta de clientes de texto dd/mm/aaaa a fecha. | 100 | 100 |
| eliminar_duplicados | Elimina de clientes los registros repetidos (misma id_cliente). | 100 | 97 |
| eliminar_duplicados | Elimina de contacto los registros repetidos (misma id_cliente). | 100 | 100 |
| apartar_ventas_sin_cliente | Aparta las ventas cuyo id_cliente no existe en clientes. | 100 | 4 |
| integrar | Une cada venta con su cliente (inner) y con su correo (left). | 100 | 96 |
| cargar | Guarda clientes_ventas.csv en la carpeta de salida. | 96 | 96 |
| cargar | Guarda ventas_sin_cliente.csv en la carpeta de salida. | 4 | 4 |

## Resultado

- `clientes_ventas.csv`: 96 ventas de 94 clientes, 9 columnas.
- Valores vacíos: {'ciudad': 3, 'email': 2}.
- `ventas_sin_cliente.csv`: 4 ventas apartadas (id_cliente [1005, 1042, 1077]).

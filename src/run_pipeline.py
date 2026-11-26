import os
import psycopg2
from load_weather import guardar_lectura
from extract_weather import extraer_lectura

lectura = extraer_lectura()
print(lectura)

conn = psycopg2.connect(
    database = "postgres",
    user = "postgres",
    host = "localhost",
    password=os.environ["PGPASSWORD"],
    port = 5432,
)

try:
    guardar_lectura(conn, lectura)
finally:
    conn.close()
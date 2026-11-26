import os
import psycopg2

def guardar_lectura(conn, lectura):
    with conn.cursor() as cursor:
        cursor.execute(
            """
            INSERT INTO meteorologia (ciudad, fecha_hora_dato, temperatura_c, humedad_pct)
            VALUES (%s, %s, %s, %s)
            ON CONFLICT (ciudad, fecha_hora_dato) DO NOTHING
            """,
            lectura,
        )

    conn.commit()

if __name__ == "__main__":

    conn = psycopg2.connect(
        database = "postgres",
        user = "postgres",
        host = "localhost",
        password = os.environ["PGPASSWORD"],
        port = 5432,
    )

    lectura = ("Madrid", "2026-11-26T18:30:00+00:00", 9.3, 57)


    guardar_lectura(conn, lectura)
    conn.close()
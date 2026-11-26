# Pipeline ETL meteorológico de Madrid

Este proyecto guarda un historial de temperatura y humedad relativa de Madrid para consultar cómo cambian ambas variables con el tiempo.

El pipeline consulta condiciones actuales en la API de Open-Meteo. Python selecciona la fecha hora, la temperatura y la humedad relativa, y guarda la lectura en PostgreSQL. Si ya existe una lectura para la misma ciudad y mismo instante, se conserva la primera.

## Arquitectura

```mermaid
flowchart TD
    api["API de Open-Meteo"] -->|Respuesta JSON| extract["extract_weather.py"]
    extract -->|Tupla con cuatro valores| load["load_weather.py"]
    load -->|INSERT| db["PostgreSQL · tabla meteorologia"]
```

`run_pipeline.py` llama a `extract_lectura()` y pasa la tupla que recibe a `guardar_lectura()`

## Cómo ejecutar el proyecto

1. Desde la raíz del proyecto, instala las dependencias


   ```powershell
   python -m pip install requests psycopg2-binary
   ```

2. Inicia PostgreSQL. En DBeaver, conécte la base `postgres` y ejecuta `sql\create_weather_table.sql` una vez para crear la tabla `meteorologia`.

3. Define la variable de entorno `PGPASSWORD` con la constraseña de tu usuario de PostgreSQL. Usa la misma sesión de PowerShell para ejecutar el script. La configuración actual usa `localhost`, el puerto `5432` y el usuario `postgres`.

4. Ejecuta el pipeline desde la raíz del proyecto:

    ```
    python .\src\run_pipeline.py
    ```
## Cómo verificar el resultado.

1. Después de ejecutar el pipeline. abre `sql/check_weather_load.sql` en DBeaver y ejecuta el `SELECT`. Busca la fila de Madrid que corresponde a la hora impresa en la terminal y comprueba su temperatura y humedad. DBeaver puede mostrar el mismo instante con otro desfase horario.

2. Ejecuta `sql/test_weather_constraints.sql` como script completo con `Alt + X`. El resultado esperado es `filas validas = 2`. La prueba comprueba que PostgreSQL rechaza una lectura duplicada y una humedad superior a 100.
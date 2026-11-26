BEGIN;

CREATE TEMP TABLE meteorologia_prueba
    (LIKE meteorologia INCLUDING ALL)
    ON COMMIT DROP;

INSERT INTO meteorologia_prueba
    (ciudad, fecha_hora_dato, temperatura_c, humedad_pct)
VALUES
    ('Madrid', '2026-11-26 18:00:00+00', 9.3, 57),
    ('Madrid', '2026-11-26 18:15:00+00', 9.1, 58);

DO $$
BEGIN
    BEGIN
        INSERT INTO meteorologia_prueba
            (ciudad, fecha_hora_dato, temperatura_c, humedad_pct)
        VALUES ('Madrid', '2026-11-26 18:00:00+00', 9.5, 60);

        RAISE EXCEPTION 'La clave primaria permitió una lectura duplicada.';
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'Prueba correcta. La clave primaria rechazó el duplicado.';
    END;

    BEGIN
        INSERT INTO meteorologia_prueba
            (ciudad, fecha_hora_dato, temperatura_c, humedad_pct)
        VALUES ('Barcelona', '2026-11-26 18:00:00+00', 9.3, 101);

        RAISE EXCEPTION 'La restricción permitió una humedad de 101.';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'Prueba correcta. La restricción rechazó la humedad de 101.';
    END;
END;
$$;

SELECT COUNT(*) AS filas_validas
FROM meteorologia_prueba;

COMMIT;
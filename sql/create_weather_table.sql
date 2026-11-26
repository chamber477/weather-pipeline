CREATE TABLE meteorologia (
    ciudad VARCHAR,
    fecha_hora_dato TIMESTAMPTZ,
    temperatura_c NUMERIC(4,1),
    humedad_pct SMALLINT CHECK (humedad_pct BETWEEN 0 AND 100),
    PRIMARY KEY (ciudad, fecha_hora_dato)
);

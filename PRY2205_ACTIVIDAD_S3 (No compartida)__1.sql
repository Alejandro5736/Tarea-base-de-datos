SELECT
    -- RUN CLIENTE: Uso de TO_CHAR y concatenación para el formato 'xxxxxxxx-y'
    TO_CHAR(c.numrut_cli) || '-' || c.dvrut_cli AS "RUN CLIENTE",

    -- NOMBRE CLIENTE: Uso de INITCAP y concatenación (Función de caracteres)
    INITCAP(c.nombre_cli) || ' ' || INITCAP(c.appaterno_cli) || ' ' || INITCAP(c.apmaterno_cli) AS "NOMBRE CLIENTE",

    -- RENTA MENSUAL: Uso de TO_CHAR para formatear con signo de pesos y separador de miles (Función de conversión)
    TO_CHAR(c.renta_cli, 'FM$9G999G990') AS "RENTA MENSUAL",

    -- CLASIFICACIÓN RENTA: Función condicional (CASE) para clasificar la renta
    CASE
        WHEN c.renta_cli > 600000 THEN 'ALTA'
        WHEN c.renta_cli >= 300000 THEN 'MEDIA'
        ELSE 'BAJA'
    END AS "CLASIFICACION RENTA"

FROM
    CLIENTE c
WHERE
    -- Restricción de datos con Variables de Sustitución
    c.renta_cli BETWEEN &RENTA_MINIMA AND &RENTA_MAXIMA
ORDER BY
    -- Cláusula de ordenamiento por nombre completo (ascendente)
    "NOMBRE CLIENTE" ASC;
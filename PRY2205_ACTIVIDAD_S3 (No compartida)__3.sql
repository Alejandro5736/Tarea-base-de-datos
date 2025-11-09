SELECT
    -- TIPO PROPIEDAD: Uso de CASE para obtener la descripción (Función condicional)
    CASE p.id_tipo_propiedad
        WHEN 'A' THEN 'CASA'
        WHEN 'B' THEN 'DEPARTAMENTO'
        WHEN 'C' THEN 'LOCAL'
        WHEN 'D' THEN 'PARCELA SIN CASA'
        WHEN 'E' THEN 'PARCELA CON CASA'
        ELSE 'OTRO'
    END AS "TIPO PROPIEDAD",

    -- TOTAL PROPIEDADES: Función de grupo COUNT
    COUNT(p.nro_propiedad) AS "TOTAL PROPIEDADES",

    -- ARRIENDO PROMEDIO: Función de grupo AVG y formateo (Función de conversión)
    TO_CHAR(AVG(p.valor_arriendo), 'FM$9G999G990') AS "ARRIENDO PROMEDIO",

    -- SUPERFICIE PROMEDIO M2: Uso de ROUND y TO_CHAR con formato para dos decimales
    -- Se usa 'FM9G990D00' para asegurar el formato numérico con 2 decimales y separador de miles.
    TO_CHAR(ROUND(AVG(p.superficie), 2), 'FM9G990D00') AS "SUPERFICIE PROMEDIO M2",

    -- ARRIENDO POR M2: Razón de arriendo/superficie (Función de grupo y conversión)
    TO_CHAR(ROUND(AVG(p.valor_arriendo / p.superficie), 0), 'FM9G999G990') AS "ARRIENDO POR M2",

    -- CLASIFICACIÓN ARRIENDO M2: Función condicional (CASE) para la clasificación
    CASE
        -- El cálculo se basa en el promedio del arriendo por m2
        WHEN AVG(p.valor_arriendo / p.superficie) < 5000 THEN 'ECONÓMICO'
        WHEN AVG(p.valor_arriendo / p.superficie) BETWEEN 5000 AND 10000 THEN 'MEDIO'
        ELSE 'ALTO'
    END AS "CLASIFICACIÓN ARRIENDO M2"

FROM
    PROPIEDAD p
GROUP BY
    -- Grupo de datos por tipo de propiedad
    p.id_tipo_propiedad
HAVING
    -- Restricción de grupos de datos (el arriendo promedio por m2 debe ser > 1000)
    AVG(p.valor_arriendo / p.superficie) > 1000
ORDER BY
    -- Cláusula de ordenamiento por arriendo promedio por m2 (descendente)
    AVG(p.valor_arriendo / p.superficie) DESC;
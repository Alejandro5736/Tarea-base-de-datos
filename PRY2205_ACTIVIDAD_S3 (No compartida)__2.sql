SELECT
    -- CATEGORIA EMPLEADO: Uso de CASE para obtener la descripción (Función condicional)
    CASE e.id_categoria_emp
        WHEN 1 THEN 'Gerente'
        WHEN 2 THEN 'Supervisor'
        WHEN 3 THEN 'Ejecutivo de Arriendo'
        WHEN 4 THEN 'Auxiliar'
        ELSE 'OTRA'
    END AS "CATEGORIA EMPLEADO",

    -- SUCURSAL: Se obtiene a través de un JOIN
    s.desc_sucursal AS "SUCURSAL",

    -- TOTAL EMPLEADOS: Función de grupo COUNT
    COUNT(e.numrut_emp) AS "TOTAL EMPLEADOS",

    -- SUELDO PROMEDIO: Función de grupo AVG y formateo (Función de conversión)
    TO_CHAR(AVG(e.sueldo_emp), 'FM$9G999G990') AS "SUELDO PROMEDIO"

FROM
    EMPLEADO e
INNER JOIN
    SUCURSAL s ON e.id_sucursal = s.id_sucursal -- Se une para obtener la descripción de la sucursal
GROUP BY
    -- Grupo de datos por categoría y sucursal
    e.id_categoria_emp, s.desc_sucursal
HAVING
    -- Restricción de grupos de datos con Variable de Sustitución
    AVG(e.sueldo_emp) > &SUELDO_PROMEDIO_MINIMO
ORDER BY
    -- Cláusula de ordenamiento por el sueldo promedio (descendente)
    AVG(e.sueldo_emp) DESC;
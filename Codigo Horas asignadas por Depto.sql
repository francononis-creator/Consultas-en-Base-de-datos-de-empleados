SELECT 
    d.nombre AS "Nombre Departamento",
    SUM(ap.horas_asignadas) AS "Total Horas Asignadas"
FROM Departamentos d 
JOIN empleados e ON d.depto_id = e.depto_id
JOIN AsignacionesDeProyectos ap ON e.empleado_id = ap.empleado_id
GROUP BY d.nombre
ORDER BY SUM(ap.horas_asignadas) DESC
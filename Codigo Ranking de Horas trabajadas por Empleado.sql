SELECT 
	e.nombre AS "Nombre",
    e.apellido AS "Apellido",
    SUM(ap.horas_asignadas) AS "Total Horas Trabajadas",
    RANK() OVER(PARTITION BY e.depto_id ORDER BY SUM(ap.horas_asignadas) DESC) AS "Ranking Departamental"
FROM empleados e
JOIN AsignacionesDeProyectos ap ON e.empleado_id = ap.empleado_id
GROUP BY e.empleado_id, e.nombre, e.apellido, e.depto_id
ORDER BY depto_id, "Ranking Departamental"
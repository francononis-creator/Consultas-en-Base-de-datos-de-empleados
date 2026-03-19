SELECT 
	e.nombre AS "Nombre Empleado",
    e.apellido AS "Apellido Empleado",
    p.nombre AS "Nombre Proyecto",
    ap.horas_asignadas AS "Horas Asignadas"
FROM empleados e
JOIN AsignacionesDeProyectos ap ON e.empleado_id = ap.empleado_id
JOIN Proyectos p ON p.proyecto_id = ap.proyecto_id
ORDER BY e.nombre, horas_asignadas DESC
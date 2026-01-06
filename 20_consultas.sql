-- A. OPERADORES BÁSICOS 
-- 1. Selección: Médicos activos
SELECT * FROM Medico WHERE estado = 'ACTIVO';
-- 2. Proyección: Nombres de pacientes
SELECT nombre FROM Paciente;
-- 3. Unión: Nombres de médicos y pacientes
SELECT nombre FROM Medico UNION SELECT nombre FROM Paciente;
-- 4. Intersección: Médicos con citas registradas
SELECT id_medico FROM Medico INTERSECT SELECT fk_medico FROM citas;
-- 5. Diferencia: Pacientes sin citas
SELECT id_paciente FROM Paciente EXCEPT SELECT fk_paciente FROM citas;

-- B. REUNIONES / JOINS 
-- 6. Inner Join: Citas con nombres de médico y paciente
SELECT c.fecha, m.nombre as medico, p.nombre as paciente FROM citas c JOIN Medico m ON c.fk_medico = m.id_medico JOIN Paciente p ON c.fk_paciente = p.id_paciente;
-- 7. Left Join: Todas las especialidades y sus médicos (si tienen)
SELECT e.nombre, m.nombre FROM Especialidad e LEFT JOIN Medico m ON e.id_especialidad = m.fk_especialidad;
-- 8. Natural Join (Simulado): Médicos y sus Salas
SELECT * FROM Medico m JOIN Sala s ON m.fk_sala = s.id_sala;
-- 9. Join con filtro: Citas en salas de Urgencias
SELECT c.* FROM citas c JOIN Medico m ON c.fk_medico = m.id_medico JOIN Sala s ON m.fk_sala = s.id_sala WHERE s.tipo = 'Urgencias';
-- 10. Join múltiple: Medicamentos en inventario con su precio
SELECT m.nombre, i.cantidad FROM Medicamento m JOIN Inventario i ON m.id_medicamento = i.fk_medicamento;

-- C. AGRUPACIÓN Y AGREGACIÓN 
-- 11. Conteo de médicos por especialidad
SELECT fk_especialidad, COUNT(*) FROM Medico GROUP BY fk_especialidad;
-- 12. Suma total de costos por fecha
SELECT fecha, SUM(costo) FROM citas GROUP BY fecha;
-- 13. Promedio de costo de citas
SELECT AVG(costo) FROM citas;
-- 14. Máximo costo registrado
SELECT MAX(costo) FROM citas;
-- 15. Cantidad total de medicamentos en inventario
SELECT SUM(cantidad) FROM Inventario;

-- D. DIVISIÓN Y CUANTIFICADORES
-- 16. División (Simulada): Médicos que han atendido a todos los pacientes (Relacional)
SELECT m.nombre FROM Medico m WHERE NOT EXISTS (SELECT p.id_paciente FROM Paciente p EXCEPT SELECT c.fk_paciente FROM citas c WHERE c.fk_medico = m.id_medico);
-- 17. Cuantificador Universal: Salas que tienen capacidad mayor a todas las de tipo 'Consultorio'
SELECT numero_sala FROM Sala WHERE capacidad > ALL (SELECT capacidad FROM Sala WHERE tipo = 'Consultorio');
-- 18. División: Medicamentos que están en todos los lotes
SELECT nombre FROM Medicamento m WHERE NOT EXISTS (SELECT id_lote FROM Inventario i WHERE NOT EXISTS (SELECT 1 FROM Inventario i2 WHERE i2.fk_medicamento = m.id_medicamento AND i2.id_lote = i.id_lote));
-- 19. Agregación con Having: Especialidades con más de 2 médicos
SELECT fk_especialidad FROM Medico GROUP BY fk_especialidad HAVING COUNT(*) > 2;
-- 20. Correlacionada: Pacientes cuya cita es más cara que el promedio
SELECT nombre FROM Paciente p JOIN citas c ON p.id_paciente = c.fk_paciente WHERE c.costo > (SELECT AVG(costo) FROM citas);
CREATE TABLE regalos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    destinatario VARCHAR(50),
    precio DECIMAL(8,2),
    comprado BOOLEAN,
    fecha_entrega DATE
);

INSERT INTO regalos (nombre, destinatario, precio, comprado, fecha_entrega) VALUES
('Muñeco de nieve', 'Ana', 25.50, true, '2025-12-24'),
('Guantes de lana', 'Luis', 15.00, false, '2025-12-22'),
('Libro de recetas', 'Marta', 30.00, true, '2025-12-25'),
('Caja de chocolates', 'Carlos', 20.50, false, '2025-12-23'),
('Figura navideña', 'Sofía', 18.00, true, '2025-12-24');

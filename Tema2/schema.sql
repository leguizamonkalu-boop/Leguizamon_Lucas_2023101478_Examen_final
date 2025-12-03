CREATE DATABASE IF NOT EXISTS ganados_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ganados_db;

CREATE TABLE IF NOT EXISTS lotes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(50),
    descripcion TEXT,
    cantidad INT,
    precio DECIMAL(12,2),
    imagen VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS contactos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_apellido VARCHAR(200) NOT NULL,
    correo VARCHAR(200) NOT NULL,
    celular VARCHAR(50),
    horario_para_llamar VARCHAR(100),
    tipo_ganado_interes VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO lotes (categoria, descripcion, cantidad, precio, imagen) VALUES
('Ternero/a','Bovino joven, generalmente al pie de la madre', 8, 200.00, 'ternero.jpg'),
('Novillito','Macho castrado de destete hasta aproximadamente los dos años.', 5, 350.00, 'novillito.jpg'),
('Novillo','Macho castrado de más de dos años.', 3, 500.00, 'novillo.jpg'),
('Vaquillona','Hembra desde el destete hasta su primera parición.', 6, 450.00, 'vaquillona.jpg'),
('Vaca','Hembra adulta.', 10, 600.00, 'vaca.jpg'),
('Toro','Macho entero (no castrado).', 2, 800.00, 'toro.jpg');

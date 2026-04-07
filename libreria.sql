CREATE DATABASE biblioteca_senati;
USE biblioteca_senati;

-- 1️ Tabla: generos
CREATE TABLE generos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255)
);

INSERT INTO generos (nombre) VALUES
('Ficción'),
('Ciencia'),
('Historia'),
('Tecnología');

-- 2️ Tabla: autores
CREATE TABLE autores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255),
  fecha_nacimiento DATE,
  nacionalidad VARCHAR(255)
);

INSERT INTO autores (nombre, fecha_nacimiento, nacionalidad) VALUES
('Gabriel García Márquez', '1927-03-06', 'Colombiano'),
('Isaac Newton', '1643-01-04', 'Inglés'),
('Yuval Noah Harari', '1976-02-24', 'Israelí'),
('Donald Knuth', '1938-01-10', 'Estadounidense'),
('J.K. Rowling', '1965-07-31', 'Británica');

-- 3️ Tabla: usuarios
CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255),
  correo VARCHAR(255),
  telefono VARCHAR(255)
);

INSERT INTO usuarios (nombre, correo, telefono) VALUES
('Juan Pérez', 'juan@gmail.com', '987654321'),
('María López', 'maria@gmail.com', '912345678'),
('Carlos Ruiz', 'carlos@gmail.com', '923456789'),
('Ana Torres', 'ana@gmail.com', '934567890');

-- 4️ Tabla: libros
CREATE TABLE libros (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(255),
  isbn VARCHAR(255),
  id_autor INT,
  id_genero INT,
  FOREIGN KEY (id_autor) REFERENCES autores(id),
  FOREIGN KEY (id_genero) REFERENCES generos(id)
);

INSERT INTO libros (titulo, isbn, id_autor, id_genero) VALUES
('Cien años de soledad', 'ISBN001', 1, 1),
('Principia Mathematica', 'ISBN002', 2, 2),
('Sapiens', 'ISBN003', 3, 3),
('The Art of Computer Programming', 'ISBN004', 4, 4),
('Harry Potter y la Piedra Filosofal', 'ISBN005', 5, 1),
('Harry Potter y la Cámara Secreta', 'ISBN006', 5, 1);
INSERT INTO libros (titulo, isbn, id_autor, id_genero)
VALUES ('Libro sin reserva', 'ISBN007', 1, 2);

-- 5️ Tabla: reservas
CREATE TABLE reservas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_libro INT,
  id_usuario INT,
  fecha DATE,
  correo VARCHAR(255),
  FOREIGN KEY (id_libro) REFERENCES libros(id),
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

INSERT INTO reservas (id_libro, id_usuario, fecha, correo) VALUES
(1, 1, '2026-04-01', 'juan@gmail.com'),
(2, 2, '2026-04-02', 'maria@gmail.com'),
(3, 3, '2026-04-03', 'carlos@gmail.com'),
(4, 1, '2026-04-04', 'juan@gmail.com'),
(5, 4, '2026-04-05', 'ana@gmail.com'),
(6, 4, '2026-04-06', 'ana@gmail.com'),
(5, 1, '2026-04-07', 'juan@gmail.com');


-- 1
SELECT l.titulo, a.nombre AS autor, g.nombre AS genero
FROM libros l
JOIN autores a ON l.id_autor = a.id
JOIN generos g ON l.id_genero = g.id;

-- 2
SELECT l.titulo
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
WHERE r.id IS NULL;

-- 3
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN reservas r ON u.id = r.id_usuario;

-- 4
SELECT g.nombre, COUNT(l.id) AS total_libros
FROM generos g
LEFT JOIN libros l ON g.id = l.id_genero
GROUP BY g.nombre;

-- 5
SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo;

-- 6
SELECT a.nombre, COUNT(l.id) AS total_libros
FROM autores a
JOIN libros l ON a.id = l.id_autor
GROUP BY a.nombre
HAVING COUNT(l.id) > 3;

-- 7
SELECT l.titulo, r.fecha
FROM reservas r
JOIN libros l ON r.id_libro = l.id
WHERE r.fecha = '2026-04-01';

-- 8
SELECT u.nombre, COUNT(r.id) AS total_reservas
FROM usuarios u
JOIN reservas r ON u.id = r.id_usuario
GROUP BY u.nombre
HAVING COUNT(r.id) > 5;

-- 9
SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo;

-- 10
SELECT g.nombre, COUNT(l.id) AS total_libros
FROM generos g
JOIN libros l ON g.id = l.id_genero
GROUP BY g.nombre
ORDER BY total_libros DESC
LIMIT 1;

-- 11
SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo
ORDER BY total_reservas DESC
LIMIT 1;

-- 12
SELECT a.nombre, COUNT(r.id) AS total_reservas
FROM autores a
JOIN libros l ON a.id = l.id_autor
JOIN reservas r ON l.id = r.id_libro
GROUP BY a.nombre
ORDER BY total_reservas DESC
LIMIT 3;

-- 13
SELECT u.nombre
FROM usuarios u
LEFT JOIN reservas r ON u.id = r.id_usuario	
WHERE r.id IS NULL;

-- 14
SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
JOIN reservas r ON l.id = r.id_libro
GROUP BY l.id, l.titulo
HAVING COUNT(r.id) > (
    SELECT AVG(reservas_count)
    FROM (
        SELECT COUNT(*) AS reservas_count
        FROM reservas
        GROUP BY id_libro
    ) AS sub
);

-- 15
SELECT a.nombre, COUNT(DISTINCT l.id_genero) AS generos_distintos
FROM autores a
JOIN libros l ON a.id = l.id_autor
GROUP BY a.nombre
HAVING COUNT(DISTINCT l.id_genero) > 1;
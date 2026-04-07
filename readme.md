# consulta 1: Todos los libros con su autor y género

```
--Muestra todos los libros con su autor y género.
-- Uní libros, autores y géneros usando los IDs.

SELECT l.titulo, a.nombre AS autor, g.nombre AS genero
FROM libros l
JOIN autores a ON l.id_autor = a.id
JOIN generos g ON l.id_genero = g.id;

```
# consulta 2: Libros que nunca han sido reservados 

```
-- Muestra los libros que nadie ha reservado.
-- Hice un LEFT JOIN con reservas y filtré los que son NULL.

SELECT l.titulo
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
WHERE r.id IS NULL;

```
# consulta 3: Usuarios con al menos una reserva 

```
-- Muestra los usuarios que han reservado al menos un libro.
-- Usé JOIN y DISTINCT para que no se repitan.

SELECT DISTINCT u.nombre
FROM usuarios u
JOIN reservas r ON u.id = r.id_usuario;


```
# consulta 4: Cantidad de libros por género 

```
-- Cuenta cuántos libros hay en cada género.
-- LEFT JOIN para incluir géneros sin libros.

SELECT g.nombre, COUNT(l.id) AS total_libros
FROM generos g
LEFT JOIN libros l ON g.id = l.id_genero
GROUP BY g.nombre;

```
# consulta 5: Número total de reservas por libro

```
-- Muestra cuántas veces se reservó cada libro.
-- LEFT JOIN para incluir libros sin reservas.

SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo;

```
# consulta 6: Autores con más de 3 libros

```
-- Muestra los autores que tienen más de tres libros.
-- Conté los libros por autor y usé HAVING > 3.

SELECT a.nombre, COUNT(l.id) AS total_libros
FROM autores a
JOIN libros l ON a.id = l.id_autor
GROUP BY a.nombre
HAVING COUNT(l.id) > 3;

```
# consulta 7: Libros reservados en una fecha específica

```
-- Muestra los libros reservados en '2026-04-01'.
-- Hice JOIN con reservas y filtré por fecha.

SELECT l.titulo, r.fecha
FROM reservas r
JOIN libros l ON r.id_libro = l.id
WHERE r.fecha = '2026-04-01';

```
# consulta 8: Usuarios con más de 5 reservas 

```
-- Muestra los usuarios que reservaron más de 5 libros.
-- Conté reservas por usuario y usé HAVING > 5.

SELECT u.nombre, COUNT(r.id) AS total_reservas
FROM usuarios u
JOIN reservas r ON u.id = r.id_usuario
GROUP BY u.nombre
HAVING COUNT(r.id) > 5;

```
# consulta 9: Libros con número de reservas (incluyendo 0)

```
-- Muestra todos los libros con cuántas veces se reservaron.
-- LEFT JOIN para incluir libros sin reservas.

SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
LEFT JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo;


```
# consulta 10: Género con más libros

```
-- Muestra el género que tiene más libros.
-- Ordené de mayor a menor y tomé solo el primero con LIMIT 1.

SELECT g.nombre, COUNT(l.id) AS total_libros
FROM generos g
JOIN libros l ON g.id = l.id_genero
GROUP BY g.nombre
ORDER BY total_libros DESC
LIMIT 1;

```
# consulta 11: Libro más reservado

```
-- Muestra el libro que se reservó más veces.
-- Conté reservas y ordené descendente, LIMIT 1.

SELECT l.titulo, COUNT(r.id) AS total_reservas
FROM libros l
JOIN reservas r ON l.id = r.id_libro
GROUP BY l.titulo
ORDER BY total_reservas DESC
LIMIT 1;

```
# consulta 12: Tres autores con más reservas

```
-- Muestra los 3 autores cuyos libros fueron más reservados.
-- Conté reservas de todos sus libros y usé LIMIT 3.

SELECT a.nombre, COUNT(r.id) AS total_reservas
FROM autores a
JOIN libros l ON a.id = l.id_autor
JOIN reservas r ON l.id = r.id_libro
GROUP BY a.nombre
ORDER BY total_reservas DESC
LIMIT 3;

```
# consulta 13: Usuarios que nunca reservaron

```
-- Muestra los usuarios que nunca hicieron reservas.
-- LEFT JOIN con reservas y filtré los que son NULL.

SELECT u.nombre
FROM usuarios u
LEFT JOIN reservas r ON u.id = r.id_usuario
WHERE r.id IS NULL;

```
# consulta 14: Libros con reservas por encima del promedio 

```
-- Muestra los libros que tienen más reservas que el promedio.
-- Usé una subconsulta para calcular el promedio de reservas.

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

```
# consulta 15: Autores con libros en más de un género

```
-- Muestra autores que escriben en más de un género.
-- Conté los géneros distintos por autor y filtré > 1.

SELECT a.nombre, COUNT(DISTINCT l.id_genero) AS generos_distintos
FROM autores a
JOIN libros l ON a.id = l.id_autor
GROUP BY a.nombre
HAVING COUNT(DISTINCT l.id_genero) > 1;

```

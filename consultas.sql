-- Consultas SQL - Base de Datos Chinook

-- 1. Clientes de Brasil
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY last_name ASC;

-- 2. Álbumes de AC/DC
SELECT a.title
FROM album a
JOIN artist ar ON a.artist_id = ar.artist_id
WHERE ar.name = 'AC/DC';

-- 3. Canciones que contengan 'love'
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%';

-- 4. Facturas mayores a 10 dólares
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC;

-- 5. Los 5 clientes más recientes
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
LIMIT 5;

-- 6. Canciones de más de 5 minutos
SELECT track_id, name, (milliseconds / 60000.0) AS duration_minutes
FROM track
WHERE milliseconds > 300000
ORDER BY duration_minutes DESC;

-- 7. Cantidad de clientes por país
SELECT country, COUNT(*) AS total_customers
FROM customer
GROUP BY country
ORDER BY total_customers DESC;

-- 8. Empleados con título específico
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent'
ORDER BY hire_date;

-- 9. Top 10 canciones más largas
SELECT track_id, name, (milliseconds / 60000.0) AS duration_minutes
FROM track
ORDER BY duration_minutes DESC
LIMIT 10;

-- 10. Clientes cuyo apellido empiece con 'S'
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE last_name LIKE 'S%'
ORDER BY last_name ASC;

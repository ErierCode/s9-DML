# Consultas SQL - Base de Datos Chinook

Este documento contiene 10 consultas SQL aplicadas sobre la base de datos **Chinook**, con su respectiva explicación y espacio para agregar capturas de los resultados.

---

## 1. Clientes de Brasil
Lista el `first_name`, `last_name` y `email` de todos los clientes cuyo país sea **Brazil**, ordenados alfabéticamente por apellido.

```sql
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY last_name ASC;
```

**Resultado esperado:** clientes de Brasil en orden alfabético por apellido.

![Resultado Consulta 1](imagenes/consulta1.png)

---

## 2. Álbumes de AC/DC
Obtiene todos los álbumes (`title`) del artista con nombre **AC/DC**.

```sql
SELECT a.title
FROM album a
JOIN artist ar ON a.artist_id = ar.artist_id
WHERE ar.name = 'AC/DC';
```

**Resultado esperado:** lista de títulos de álbumes de AC/DC.

![Resultado Consulta 2](imagenes/consulta2.png)

---

## 3. Canciones que contengan “love”
Muestra todas las canciones cuyo nombre contiene la palabra **love** (sin distinguir mayúsculas/minúsculas).

```sql
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%';
```

**Resultado esperado:** canciones con la palabra "love" en su nombre.

![Resultado Consulta 3](imagenes/consulta3.png)

---

## 4. Facturas mayores a 10 dólares
Lista facturas con total mayor a **10.00**, ordenadas de mayor a menor.

```sql
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC;
```

**Resultado esperado:** listado de facturas con total superior a 10 dólares.

![Resultado Consulta 4](imagenes/consulta4.png)

---

## 5. Los 5 clientes más recientes
Muestra los últimos **5 clientes** agregados según su `customer_id`.

```sql
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
LIMIT 5;
```

**Resultado esperado:** los 5 clientes más recientes.

![Resultado Consulta 5](imagenes/consulta5.png)

---

## 6. Canciones de más de 5 minutos
Lista canciones con duración superior a **5 minutos**, convirtiendo milisegundos a minutos.

```sql
SELECT track_id, name, (milliseconds / 60000.0) AS duration_minutes
FROM track
WHERE milliseconds > 300000
ORDER BY duration_minutes DESC;
```

**Resultado esperado:** canciones largas con duración expresada en minutos.

![Resultado Consulta 6](imagenes/consulta6.png)

---

## 7. Cantidad de clientes por país
Muestra el número de clientes por país, en orden descendente.

```sql
SELECT country, COUNT(*) AS total_customers
FROM customer
GROUP BY country
ORDER BY total_customers DESC;
```

**Resultado esperado:** países con la cantidad de clientes.

![Resultado Consulta 7](imagenes/consulta7.png)

---

## 8. Empleados con título específico
Lista empleados cuyo `title` sea **Sales Support Agent**, ordenados por fecha de contratación.

```sql
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent'
ORDER BY hire_date;
```

**Resultado esperado:** empleados con título Sales Support Agent.

![Resultado Consulta 8](imagenes/consulta8.png)

---

## 9. Top 10 canciones más largas
Muestra las 10 canciones más largas en minutos.

```sql
SELECT track_id, name, (milliseconds / 60000.0) AS duration_minutes
FROM track
ORDER BY duration_minutes DESC
LIMIT 10;
```

**Resultado esperado:** top 10 canciones con mayor duración.

![Resultado Consulta 9](imagenes/consulta9.png)

---

## 10. Clientes cuyo apellido empieza con “S”
Obtiene todos los clientes cuyo apellido comienza con la letra **S**.

```sql
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE last_name LIKE 'S%'
ORDER BY last_name ASC;
```

**Resultado esperado:** clientes cuyo apellido empieza con S.

![Resultado Consulta 10](imagenes/consulta10.png)

---

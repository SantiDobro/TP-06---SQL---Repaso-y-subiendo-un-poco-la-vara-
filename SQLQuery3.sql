
```sql
SELECT
    *
FROM usuarios
```

```sql
SELECT
    nombre,
    apellido
FROM usuarios
```

```sql
SELECT
    nombre,
    apellido
FROM usuarios
ORDER BY apellido ASC
```

```sql
SELECT
    apellido,
    nombre
FROM usuarios
ORDER BY
    apellido ASC,
    nombre ASC
```

```sql
SELECT
    CONCAT(apellido, ', ', nombre) AS nombre_completo
FROM usuarios
ORDER BY apellido ASC
```

```sql
SELECT DISTINCT
    nombre
FROM usuarios
ORDER BY nombre ASC
```

```sql
SELECT TOP 10
    *
FROM usuarios
ORDER BY apellido ASC
```

```sql
SELECT
    nombre,
    apellido,
    LEN(nombre) AS largo_nombre
FROM usuarios
ORDER BY largo_nombre DESC
```

```sql
SELECT
    *
FROM beneficios
WHERE activo = 1
```

```sql
SELECT
    *
FROM beneficios
WHERE activo = 1
AND descuento >= 20
```

```sql
SELECT
    *
FROM beneficios
WHERE descuento < 10
OR descuento > 50
```

```sql
SELECT
    *
FROM comercios
WHERE nombre LIKE 'M%'
```

```sql
SELECT
    *
FROM comercios
WHERE nombre LIKE '%SA'
```

```sql
SELECT
    *
FROM comercios
WHERE nombre LIKE '%super%'
```

```sql
SELECT
    *
FROM usuarios
WHERE nombre LIKE '_a%'
```

```sql
SELECT
    *
FROM usuarios
WHERE apellido IN ('Gonzalez', 'Ruiz', 'Gomez')
```

```sql
SELECT
    *
FROM usuarios
WHERE apellido NOT IN ('Gonzalez', 'Ruiz', 'Gomez')
```

```sql
SELECT
    *
FROM beneficios
WHERE id_comercio IN (
    SELECT
        id
    FROM comercios
    WHERE activo = 1
)
```

```sql
SELECT DISTINCT
    nombre,
    descuento
FROM beneficios
WHERE id_comercio IN (
    SELECT
        id
    FROM comercios
    WHERE activo = 1
)
```

```sql
SELECT
    *
FROM beneficios
WHERE id_comercio NOT IN (
    SELECT
        id
    FROM comercios
    WHERE activo = 1
)
```

```sql
SELECT TOP 5
    *
FROM beneficios
ORDER BY descuento DESC
```

```sql
SELECT
    *
FROM usuarios
WHERE YEAR(fecha_nacimiento) = 1981
```

```sql
SELECT
    *
FROM usuarios
WHERE MONTH(fecha_nacimiento) = 5
```

```sql
SELECT
    nombre,
    apellido,
    DATEDIFF(YEAR, fecha_nacimiento, GETDATE()) AS edad
FROM usuarios
ORDER BY edad DESC
```

```sql
SELECT
    *
FROM beneficios_usuarios
WHERE fecha >= DATEADD(DAY, -30, GETDATE())
```

```sql
SELECT
    *
FROM beneficios_usuarios
WHERE fecha >= '2025-01-01'
AND fecha < '2025-04-01'
```

```sql
SELECT
    *
FROM usuarios
WHERE fecha_nacimiento IS NULL
```

```sql
SELECT
    *
FROM comercios
WHERE email IS NOT NULL
AND activo = 1
```

```sql
SELECT
    COUNT(*) AS total_usuarios
FROM usuarios
```

```sql
SELECT
    COUNT(fecha_nacimiento) AS con_fecha,
    COUNT(*) - COUNT(fecha_nacimiento) AS sin_fecha
FROM usuarios
```

```sql
SELECT
    MAX(descuento) AS descuento_maximo,
    MIN(descuento) AS descuento_minimo,
    AVG(CAST(descuento AS DECIMAL(10,2))) AS descuento_promedio
FROM beneficios
WHERE activo = 1
```

```sql
SELECT
    b.nombre AS beneficio,
    c.nombre AS comercio
FROM beneficios b
INNER JOIN comercios c
    ON b.id_comercio = c.id
```

```sql
SELECT
    u.nombre,
    u.apellido,
    p.nombre AS provincia
FROM usuarios u
INNER JOIN provincias p
    ON u.id_provincia = p.id
```

```sql
SELECT
    u.nombre,
    u.apellido,
    p.nombre AS provincia
FROM usuarios u
LEFT JOIN provincias p
    ON u.id_provincia = p.id
```

```sql
SELECT
    p.nombre AS provincia,
    u.nombre,
    u.apellido
FROM usuarios u
RIGHT JOIN provincias p
    ON u.id_provincia = p.id
```

```sql
SELECT
    u.*
FROM usuarios u
LEFT JOIN beneficios_usuarios bu
    ON u.id = bu.id_usuario
WHERE bu.id IS NULL
```

```sql
SELECT
    u.nombre,
    u.apellido,
    b.nombre AS beneficio,
    c.nombre AS comercio,
    bu.fecha
FROM beneficios_usuarios bu
INNER JOIN usuarios u
    ON bu.id_usuario = u.id
INNER JOIN beneficios b
    ON bu.id_beneficio = b.id
INNER JOIN comercios c
    ON b.id_comercio = c.id
```

```sql
SELECT
    c.nombre,
    COUNT(b.id) AS cantidad_beneficios
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
GROUP BY c.nombre
ORDER BY cantidad_beneficios DESC
```

```sql
SELECT
    c.nombre,
    COUNT(b.id) AS cantidad_beneficios
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
GROUP BY c.nombre
HAVING COUNT(b.id) > 3
```

```sql
SELECT
    c.nombre,
    SUM(b.descuento) AS suma_descuentos
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
WHERE b.activo = 1
GROUP BY c.nombre
ORDER BY suma_descuentos DESC
```

```sql
SELECT
    c.nombre,
    AVG(CAST(b.descuento AS DECIMAL(10,2))) AS promedio_descuento,
    COUNT(b.id) AS cantidad_beneficios
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
GROUP BY c.nombre
HAVING AVG(b.descuento) > 15
```

```sql
SELECT
    p.nombre AS provincia,
    COUNT(DISTINCT bu.id_beneficio) AS beneficios_distintos
FROM provincias p
INNER JOIN usuarios u
    ON p.id = u.id_provincia
INNER JOIN beneficios_usuarios bu
    ON u.id = bu.id_usuario
GROUP BY p.nombre
ORDER BY beneficios_distintos DESC
```

```sql
SELECT
    p.nombre AS provincia,
    COUNT(u.id) AS cantidad_usuarios
FROM provincias p
INNER JOIN usuarios u
    ON p.id = u.id_provincia
GROUP BY p.nombre
```

```sql
SELECT
    p.nombre AS provincia,
    COUNT(u.id) AS cantidad_usuarios
FROM provincias p
LEFT JOIN usuarios u
    ON p.id = u.id_provincia
GROUP BY p.nombre
```

```sql
SELECT TOP 5
    c.nombre,
    COUNT(bu.id) AS cantidad_canjes
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
INNER JOIN beneficios_usuarios bu
    ON b.id = bu.id_beneficio
GROUP BY c.nombre
ORDER BY cantidad_canjes DESC
```

```sql
SELECT
    u.apellido,
    u.nombre,
    COUNT(bu.id) AS cantidad_canjes
FROM usuarios u
LEFT JOIN beneficios_usuarios bu
    ON u.id = bu.id_usuario
GROUP BY
    u.apellido,
    u.nombre
```

```sql
SELECT TOP 1
    c.nombre,
    AVG(CAST(b.descuento AS DECIMAL(10,2))) AS promedio_descuento
FROM comercios c
INNER JOIN beneficios b
    ON c.id = b.id_comercio
GROUP BY c.nombre
ORDER BY promedio_descuento DESC
```

```sql
SELECT
    p.nombre AS provincia,
    COUNT(DISTINCT u.id) AS cantidad_usuarios,
    COUNT(bu.id) AS total_canjes
FROM provincias p
LEFT JOIN usuarios u
    ON p.id = u.id_provincia
LEFT JOIN beneficios_usuarios bu
    ON u.id = bu.id_usuario
GROUP BY p.nombre
ORDER BY p.nombre ASC
```



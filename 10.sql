SELECT name, city FROM OldCustomers
UNION
SELECT name, city FROM NewCustomers;

SELECT name, city FROM OldCustomers
INTERSECT
SELECT name, city FROM NewCustomers;

SELECT city, COUNT(*) AS customer_count
FROM (
    SELECT city FROM OldCustomers
    UNION ALL
    SELECT city FROM NewCustomers
) AS all_customers
GROUP BY city;

SELECT city, COUNT(*) AS customer_count
FROM (
    SELECT city FROM OldCustomers
    UNION ALL
    SELECT city FROM NewCustomers
) AS all_customers
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count)
    FROM (
        SELECT COUNT(*) AS city_count
        FROM (
            SELECT city FROM OldCustomers
            UNION ALL
            SELECT city FROM NewCustomers
        ) AS all_customers
        GROUP BY city
    ) AS city_totals
);

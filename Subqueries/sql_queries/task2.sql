SELECT p.surname, p.name, ROUND(SUM(od.price_with_discount * od.product_amount), 2) AS total_expenses
FROM person p
INNER JOIN customer c ON p.id = c.person_id
INNER JOIN customer_order co ON c.person_id = co.customer_id
INNER JOIN order_details od ON co.id = od.customer_order_id
WHERE p.birth_date BETWEEN '2000-01-01' AND '2010-12-31'
    AND c.card_number IS NOT NULL
GROUP BY p.id, p.surname, p.name
HAVING
    SUM(od.price_with_discount * od.product_amount) > (
        SELECT AVG(customer_total)
        FROM (
            SELECT SUM(od2.price_with_discount * od2.product_amount) AS customer_total
            FROM customer_order co2
            JOIN order_details od2 ON co2.id = od2.customer_order_id
            JOIN customer c2 ON co2.customer_id = c2.person_id
            WHERE c2.card_number IS NOT NULL
            GROUP BY c2.person_id
        ) AS customer_totals
    )
ORDER BY total_expenses ASC, p.surname ASC;
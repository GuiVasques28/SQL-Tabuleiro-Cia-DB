-- 1: Produtos da categoria Board Games
SELECT p.product_id, p.name, p.price, c.name AS categoria
FROM product p
JOIN category c ON p.category_id = c.category_id
WHERE c.name = 'Board Games'
ORDER BY p.price DESC;

-- 2: Clientes começando com M
SELECT customer_id, name, email
FROM customer
WHERE name LIKE 'M%';

-- 3: Reservas pendentes
SELECT r.reservation_id, p.name AS produto, c.name AS cliente, r.deposit_amount
FROM reservation r
JOIN product p ON r.product_id = p.product_id
JOIN customer c ON r.customer_id = c.customer_id
WHERE r.status = 'pendente';

-- 4: Vendas acima de 100
SELECT sale_id, customer_id, total_amount, payment_method
FROM sale
WHERE total_amount > 100
ORDER BY total_amount DESC;

-- 5: Participantes do evento
SELECT er.reg_id, c.name AS cliente, e.title AS evento, er.status
FROM event_registration er
JOIN customer c ON er.customer_id = c.customer_id
JOIN event e ON er.event_id = e.event_id
WHERE e.title = 'Noite de Board Games';

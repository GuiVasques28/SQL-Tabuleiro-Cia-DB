-- UPDATE 1
UPDATE reservation
SET status = 'retirado'
WHERE reservation_id = 1;

-- UPDATE 2
UPDATE product
SET price = 70.00
WHERE product_id = 2;

-- UPDATE 3
UPDATE event
SET capacity = 25
WHERE event_id = 1;

-- DELETE 1
DELETE FROM reservation
WHERE status = 'cancelado' AND reservation_id > 0;

-- DELETE 2
DELETE FROM product
WHERE product_id IN (
    SELECT product_id FROM inventory WHERE quantity = 0
);

-- DELETE 3
DELETE er
FROM event_registration er
JOIN event e ON er.event_id = e.event_id
WHERE e.title = 'Noite de Board Games'
  AND er.status = 'cancelado';

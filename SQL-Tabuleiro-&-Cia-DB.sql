DELETE FROM reservation
WHERE status = 'cancelado' AND reservation_id > 0;

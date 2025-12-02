USE tabuleiro_cia;

-- CATEGORY
INSERT INTO category (name) VALUES
('Board Games'),
('RPG'),
('Card Games');

-- PRODUCT
INSERT INTO product (sku, name, edition, `condition`, category_id, price) VALUES
('BG001', 'Jogo Genérico A', '1ª Edição', 'novo', 1, 150.00),
('BG002', 'Jogo Genérico B', 'Padrão', 'usado', 1, 80.00),
('RPG001', 'RPG Genérico Livro Base', '2ª Edição', 'novo', 2, 120.00);

-- SUPPLIER
INSERT INTO supplier (name, contact_info) VALUES
('Fornecedor X', 'contato@fornecedorx.com'),
('Fornecedor Y', 'contato@fornecedory.com');

-- PRODUCT_SUPPLIER
INSERT INTO product_supplier (product_id, supplier_id, supplier_sku, lead_time_days) VALUES
(1, 1, 'FX001', 7),
(2, 1, 'FX002', 10),
(3, 2, 'FY001', 5);

-- INVENTORY
INSERT INTO inventory (product_id, location, quantity) VALUES
(1, 'Prateleira A', 10),
(2, 'Prateleira B', 5),
(3, 'Prateleira C', 3);

-- EMPLOYEE
INSERT INTO employee (name, role, login) VALUES
('Carlos', 'Atendente', 'carlos123'),
('Ana', 'Gerente', 'ana_admin');

-- CUSTOMER
INSERT INTO customer (name, cpf, phone, email) VALUES
('João Silva', '111.111.111-11', '9999-0000', 'joao@email.com'),
('Maria Souza', '222.222.222-22', '9888-0000', 'maria@email.com');

-- SALE
INSERT INTO sale (customer_id, total_amount, payment_method, created_by) VALUES
(1, 150.00, 'pix', 1),
(2, 80.00, 'cartao', 2);

-- SALE_ITEM
INSERT INTO sale_item (sale_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 150.00),
(2, 2, 1, 80.00);

-- RESERVATION
INSERT INTO reservation (product_id, customer_id, status, deposit_amount) VALUES
(3, 2, 'pendente', 30.00);

-- EVENT
INSERT INTO event (title, event_date, capacity, description) VALUES
('Noite de Board Games', '2025-12-10 19:00:00', 20, 'Evento simples.');

-- EVENT REGISTRATION
INSERT INTO event_registration (event_id, customer_id, status) VALUES
(1, 1, 'inscrito');

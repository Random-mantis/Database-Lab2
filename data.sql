-- Тестовые данные. Запускать после schema.sql.
-- search_path обязателен: таблицы лежат в схеме delivery, не в public.

SET client_encoding TO 'UTF8';
SET search_path TO delivery;

DO $$
BEGIN
    IF to_regclass('delivery.clients') IS NULL THEN
        RAISE EXCEPTION 'Сначала выполните schema.sql';
    END IF;

    IF EXISTS (SELECT 1 FROM clients) THEN
        RAISE EXCEPTION 'Данные уже есть. Сначала снова выполните schema.sql, потом data.sql';
    END IF;
END $$;

BEGIN;

INSERT INTO clients (client_id, full_name, phone, email, registered_at) VALUES
    (1, 'Иванов Алексей Сергеевич', '+79031234567', 'alex.ivanov@mail.ru', '2024-01-10 12:00:00+03'),
    (2, 'Петрова Мария Игоревна', '+79037654321', 'm.petrova@gmail.com', '2024-03-02 09:30:00+03'),
    (3, 'Сидоров Павел Андреевич', '+79161230011', NULL, '2024-06-18 15:00:00+03'),
    (4, 'Кузнецова Ольга Викторовна', '+79261112233', 'olga.k@yandex.ru', '2025-02-11 11:20:00+03'),
    (5, 'Морозов Дмитрий Павлович', '+79035556677', 'd.morozov@mail.ru', '2025-08-01 10:00:00+03'),
    (6, 'Соколова Анна Николаевна', '+79039998877', 'anna.sokolova@mail.ru', '2026-01-20 13:40:00+03');

INSERT INTO vehicles (
    vehicle_id, plate_number, vehicle_type, max_weight_kg, year_of_manufacture
) VALUES
    (1, 'А123ВС77', 'легковой', 300.00, 2019),
    (2, 'К456МН77', 'фургон', 1500.00, 2020),
    (3, 'В789ОР77', 'самокат', 20.00, 2023),
    (4, 'Е001КК77', 'велосипед', 15.00, 2022);

INSERT INTO couriers (courier_id, full_name, phone, hired_at, status, vehicle_id) VALUES
    (1, 'Николаев Игорь Петрович', '+79030001122', '2021-03-15', 'активен', 1),
    (2, 'Орлова Светлана Дмитриевна', '+79030002233', '2022-07-01', 'активен', 3),
    (3, 'Белов Артём Сергеевич', '+79030003344', '2020-11-20', 'активен', 2),
    (4, 'Козлов Никита Ильич', '+79030004455', '2023-02-10', 'в_отпуске', 4),
    (5, 'Волкова Елена Андреевна', '+79030005566', '2019-05-05', 'уволен', NULL);

INSERT INTO addresses (address_id, city, street, building, apartment) VALUES
    (1, 'Москва', 'Тверская', '10', '15'),
    (2, 'Москва', 'Арбат', '22', '3'),
    (3, 'Москва', 'Ленинский проспект', '45', '81'),
    (4, 'Санкт-Петербург', 'Невский проспект', '28', '12'),
    (5, 'Москва', 'Профсоюзная', '16', '44'),
    (6, 'Москва', 'Кутузовский проспект', '32', '7'),
    (7, 'Казань', 'Баумана', '58', '2'),
    (8, 'Москва', 'Варшавское шоссе', '125', '');

INSERT INTO orders (
    order_id,
    client_id,
    courier_id,
    pickup_address_id,
    dropoff_address_id,
    created_at,
    promised_at,
    delivered_at,
    status
) VALUES
    (1, 1, NULL, 8, 1, '2026-09-28 10:00:00+03', '2026-09-28 18:00:00+03', NULL, 'создан'),
    (2, 2, 2, 8, 2, '2026-09-28 11:00:00+03', '2026-09-28 16:00:00+03', NULL, 'назначен'),
    (3, 3, 1, 3, 5, '2026-09-29 09:00:00+03', '2026-09-29 15:00:00+03', NULL, 'в_пути'),
    (4, 1, 3, 6, 4, '2026-09-20 08:00:00+03', '2026-09-21 12:00:00+03', '2026-09-21 11:30:00+03', 'доставлен'),
    (5, 4, NULL, 8, 7, '2026-09-18 14:00:00+03', '2026-09-19 14:00:00+03', NULL, 'отменен'),
    (6, 5, 2, 1, 5, '2026-09-22 12:00:00+03', '2026-09-22 18:00:00+03', '2026-09-22 18:40:00+03', 'доставлен'),
    (7, 6, 3, 6, 3, '2026-09-30 08:30:00+03', '2026-09-30 20:00:00+03', NULL, 'в_пути'),
    (8, 2, 1, 5, 6, '2026-09-30 10:00:00+03', '2026-09-30 19:00:00+03', NULL, 'назначен');

INSERT INTO packages (
    package_id, order_id, description, weight_kg, declared_value, is_fragile
) VALUES
    (1, 1, 'Документы', 0.40, 0.00, FALSE),
    (2, 2, 'Косметика', 1.20, 3500.00, TRUE),
    (3, 3, 'Книги', 4.50, 2200.00, FALSE),
    (4, 3, 'Ноутбук', 2.10, 80000.00, TRUE),
    (5, 4, 'Детали мебели', 80.00, 54000.00, FALSE),
    (6, 4, 'Фурнитура', 6.30, 2700.00, FALSE),
    (7, 5, 'Подарочный набор', 2.00, 4500.00, TRUE),
    (8, 6, 'Одежда', 3.20, 8900.00, FALSE),
    (9, 7, 'Микроволновка', 14.00, 12000.00, TRUE),
    (10, 7, 'Посуда', 8.50, 4300.00, TRUE),
    (11, 8, 'Букет цветов', 1.50, 3200.00, TRUE);

INSERT INTO payments (payment_id, order_id, amount, method, paid_at) VALUES
    (1, 2, 500.00, 'онлайн', '2026-09-28 11:05:00+03'),
    (2, 4, 2500.00, 'карта', '2026-09-20 08:10:00+03'),
    (3, 6, 700.00, 'наличные', '2026-09-22 18:40:00+03'),
    (4, 7, 1800.00, 'онлайн', '2026-09-30 08:35:00+03');

COMMIT;

SELECT 'clients' AS table_name, COUNT(*) AS row_count FROM clients
UNION ALL SELECT 'vehicles', COUNT(*) FROM vehicles
UNION ALL SELECT 'couriers', COUNT(*) FROM couriers
UNION ALL SELECT 'addresses', COUNT(*) FROM addresses
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'packages', COUNT(*) FROM packages
UNION ALL SELECT 'payments', COUNT(*) FROM payments
ORDER BY table_name;


-- Проверка ограничений. Запускать после schema.sql и data.sql, до migration.sql.
-- В тестовых INSERT указаны свободные id (9xxx), поэтому setval в data.sql не нужен:
-- иначе счётчик мог бы снова выдать 1 и сработал бы первичный ключ вместо нужного UNIQUE/FK.

SET client_encoding TO 'UTF8';
SET search_path TO delivery;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clients WHERE client_id = 1) THEN
        RAISE EXCEPTION 'Сначала выполните schema.sql и data.sql';
    END IF;
END $$;

-- 1. UNIQUE: повтор телефона клиента.
DO $$
BEGIN
    INSERT INTO clients (client_id, full_name, phone)
    VALUES (9001, 'Дубликат телефона', '+79031234567');

    RAISE EXCEPTION 'Тест 1 не пройден: повтор телефона был вставлен';
EXCEPTION
    WHEN unique_violation THEN
        IF SQLERRM NOT LIKE '%uq_client_phone%' THEN
            RAISE EXCEPTION 'Тест 1: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 1 пройден. Повтор телефона отклонён: %', SQLERRM;
END $$;

-- 2. UNIQUE: повтор госномера.
DO $$
BEGIN
    INSERT INTO vehicles (vehicle_id, plate_number, vehicle_type, max_weight_kg, year_of_manufacture)
    VALUES (9002, 'А123ВС77', 'легковой', 100.00, 2021);

    RAISE EXCEPTION 'Тест 2 не пройден: повтор госномера был вставлен';
EXCEPTION
    WHEN unique_violation THEN
        IF SQLERRM NOT LIKE '%uq_vehicle_plate%' THEN
            RAISE EXCEPTION 'Тест 2: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 2 пройден. Повтор госномера отклонён: %', SQLERRM;
END $$;

-- 3. Составной UNIQUE: тот же адрес.
DO $$
BEGIN
    INSERT INTO addresses (address_id, city, street, building, apartment)
    VALUES (9003, 'Москва', 'Тверская', '10', '15');

    RAISE EXCEPTION 'Тест 3 не пройден: повтор адреса был вставлен';
EXCEPTION
    WHEN unique_violation THEN
        IF SQLERRM NOT LIKE '%uq_address%' THEN
            RAISE EXCEPTION 'Тест 3: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 3 пройден. Повтор адреса отклонён: %', SQLERRM;
END $$;

-- 4. CHECK: масса посылки > 0.
DO $$
BEGIN
    INSERT INTO packages (package_id, order_id, description, weight_kg, declared_value)
    VALUES (9004, 1, 'Пустая коробка', 0.00, 100.00);

    RAISE EXCEPTION 'Тест 4 не пройден: нулевая масса была вставлена';
EXCEPTION
    WHEN check_violation THEN
        IF SQLERRM NOT LIKE '%chk_package_weight%' THEN
            RAISE EXCEPTION 'Тест 4: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 4 пройден. Нулевая масса отклонена: %', SQLERRM;
END $$;

-- 5. Составной CHECK: одинаковые адреса отправки и вручения.
DO $$
BEGIN
    INSERT INTO orders (
        order_id,
        client_id,
        pickup_address_id,
        dropoff_address_id,
        created_at,
        promised_at,
        status
    ) VALUES (
        9005,
        1,
        1,
        1,
        '2026-09-01 10:00:00+03',
        '2026-09-01 12:00:00+03',
        'создан'
    );

    RAISE EXCEPTION 'Тест 5 не пройден: заказ с одинаковыми адресами был вставлен';
EXCEPTION
    WHEN check_violation THEN
        IF SQLERRM NOT LIKE '%chk_order_addresses%' THEN
            RAISE EXCEPTION 'Тест 5: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 5 пройден. Совпадающие адреса отклонены: %', SQLERRM;
END $$;

-- 6. Составной CHECK: статус «создан», но курьер указан.
DO $$
BEGIN
    INSERT INTO orders (
        order_id,
        client_id,
        courier_id,
        pickup_address_id,
        dropoff_address_id,
        created_at,
        promised_at,
        status
    ) VALUES (
        9006,
        1,
        1,
        8,
        1,
        '2026-09-01 10:00:00+03',
        '2026-09-01 12:00:00+03',
        'создан'
    );

    RAISE EXCEPTION 'Тест 6 не пройден: несогласованный статус был вставлен';
EXCEPTION
    WHEN check_violation THEN
        IF SQLERRM NOT LIKE '%chk_order_state%' THEN
            RAISE EXCEPTION 'Тест 6: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 6 пройден. Статус «создан» с курьером отклонён: %', SQLERRM;
END $$;

-- 7. NOT NULL: имя клиента обязательно.
DO $$
BEGIN
    INSERT INTO clients (client_id, phone)
    VALUES (9007, '+79031110022');

    RAISE EXCEPTION 'Тест 7 не пройден: клиент без имени был вставлен';
EXCEPTION
    WHEN not_null_violation THEN
        IF SQLERRM NOT LIKE '%full_name%' THEN
            RAISE EXCEPTION 'Тест 7: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 7 пройден. Пустое имя отклонено: %', SQLERRM;
END $$;

-- 8. Внешний ключ: несуществующий клиент.
DO $$
BEGIN
    INSERT INTO orders (
        order_id,
        client_id,
        pickup_address_id,
        dropoff_address_id,
        created_at,
        promised_at,
        status
    ) VALUES (
        9008,
        99999,
        8,
        1,
        '2026-09-01 10:00:00+03',
        '2026-09-01 12:00:00+03',
        'создан'
    );

    RAISE EXCEPTION 'Тест 8 не пройден: заказ с чужим client_id был вставлен';
EXCEPTION
    WHEN foreign_key_violation THEN
        IF SQLERRM NOT LIKE '%fk_orders_client%' THEN
            RAISE EXCEPTION 'Тест 8: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 8 пройден. Чужой client_id отклонён: %', SQLERRM;
END $$;

DO $$
BEGIN
    UPDATE payments
    SET amount = -10.00
    WHERE order_id = 4;

    RAISE EXCEPTION 'Тест 9 не пройден: отрицательная сумма сохранилась';
EXCEPTION
    WHEN check_violation THEN
        IF SQLERRM NOT LIKE '%chk_payment_amount%' THEN
            RAISE EXCEPTION 'Тест 9: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 9 пройден. Отрицательная сумма отклонена: %', SQLERRM;
END $$;

DO $$
BEGIN
    UPDATE orders
    SET delivered_at = NULL
    WHERE order_id = 4;

    RAISE EXCEPTION 'Тест 10 не пройден: у доставленного заказа стёрлось время';
EXCEPTION
    WHEN check_violation THEN
        IF SQLERRM NOT LIKE '%chk_order_state%' THEN
            RAISE EXCEPTION 'Тест 10: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 10 пройден. Пустое время доставки отклонено: %', SQLERRM;
END $$;

-- 11–12. RESTRICT: ловим и foreign_key_violation, и restrict_violation (PostgreSQL 18).
DO $$
BEGIN
    DELETE FROM clients
    WHERE client_id = 1;

    RAISE EXCEPTION 'Тест 11 не пройден: клиент с заказами удалён';
EXCEPTION
    WHEN foreign_key_violation OR restrict_violation THEN
        IF SQLERRM NOT LIKE '%fk_orders_client%' THEN
            RAISE EXCEPTION 'Тест 11: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 11 пройден. Удаление клиента запрещено: %', SQLERRM;
END $$;

DO $$
BEGIN
    DELETE FROM orders
    WHERE order_id = 4;

    RAISE EXCEPTION 'Тест 12 не пройден: оплаченный заказ удалён';
EXCEPTION
    WHEN foreign_key_violation OR restrict_violation THEN
        IF SQLERRM NOT LIKE '%fk_payments_order%' THEN
            RAISE EXCEPTION 'Тест 12: сработало другое ограничение: %', SQLERRM;
        END IF;
        RAISE NOTICE 'Тест 12 пройден. Удаление оплаченного заказа запрещено: %', SQLERRM;
END $$;

BEGIN;

DELETE FROM orders
WHERE order_id = 5;

DO $$
DECLARE
    package_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO package_count
    FROM packages
    WHERE order_id = 5;

    IF package_count <> 0 THEN
        RAISE EXCEPTION 'Тест 13 не пройден: посылки заказа 5 остались после удаления заказа';
    END IF;

    RAISE NOTICE 'Тест 13 пройден. ON DELETE CASCADE удалил посылки заказа 5 внутри транзакции';
END $$;

ROLLBACK;

DO $$
DECLARE
    package_count INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO package_count
    FROM packages
    WHERE order_id = 5;

    IF package_count = 0 THEN
        RAISE EXCEPTION 'Откат теста 13 не вернул посылки заказа 5';
    END IF;

    RAISE NOTICE 'Откат теста 13 выполнен, посылки заказа 5 на месте: %', package_count;
END $$;

BEGIN;

DELETE FROM vehicles
WHERE vehicle_id = 1;

DO $$
DECLARE
    assigned_vehicle INTEGER;
BEGIN
    SELECT vehicle_id
    INTO assigned_vehicle
    FROM couriers
    WHERE courier_id = 1;

    IF assigned_vehicle IS NOT NULL THEN
        RAISE EXCEPTION 'Тест 14 не пройден: vehicle_id курьера 1 не стал NULL';
    END IF;

    RAISE NOTICE 'Тест 14 пройден. ON DELETE SET NULL снял машину 1 с курьера 1';
END $$;

ROLLBACK;

DO $$
DECLARE
    assigned_vehicle INTEGER;
    vehicle_count INTEGER;
BEGIN
    SELECT vehicle_id
    INTO assigned_vehicle
    FROM couriers
    WHERE courier_id = 1;

    SELECT COUNT(*)
    INTO vehicle_count
    FROM vehicles
    WHERE vehicle_id = 1;

    IF assigned_vehicle IS DISTINCT FROM 1 OR vehicle_count <> 1 THEN
        RAISE EXCEPTION 'Откат теста 14 не восстановил машину 1';
    END IF;

    RAISE NOTICE 'Откат теста 14 выполнен: машина 1 снова закреплена за курьером 1';
END $$;

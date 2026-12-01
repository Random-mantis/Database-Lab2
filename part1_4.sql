SET client_encoding TO 'UTF8';
SET search_path TO delivery;

INSERT INTO clients (client_id, full_name, phone, email, registered_at) VALUES
 (7,'Андреев Максим Олегович','+79040000001','m.andreev@example.ru','2026-08-01 10:00:00+03'),
 (8,'Борисова Ирина Павловна','+79040000002',NULL,'2026-08-03 11:00:00+03'),
 (9,'Васильев Роман Ильич','+79040000003','r.vasiliev@example.ru','2026-08-05 12:00:00+03'),
 (10,'Громова Елена Сергеевна','+79040000004','e.gromova@example.ru','2026-08-07 13:00:00+03'),
 (11,'Данилов Артём Николаевич','+79040000005','a.danilov@example.ru','2026-08-09 14:00:00+03'),
 (12,'Егорова Наталья Игоревна','+79040000006',NULL,'2026-08-11 15:00:00+03'),
 (13,'Жуков Кирилл Андреевич','+79040000007','k.zhukov@example.ru','2026-08-13 16:00:00+03'),
 (14,'Зайцева Мария Олеговна','+79040000008','m.zaitseva@example.ru','2026-08-15 10:00:00+03'),
 (15,'Ильин Денис Викторович','+79040000009','d.ilin@example.ru','2026-08-17 11:00:00+03'),
 (16,'Крылова Софья Павловна','+79040000010',NULL,'2026-08-19 12:00:00+03'),
 (17,'Лебедев Михаил Романович','+79040000011','m.lebedev@example.ru','2026-08-21 13:00:00+03'),
 (18,'Медведева Дарья Ильинична','+79040000012','d.medvedeva@example.ru','2026-08-23 14:00:00+03'),
 (19,'Никитин Павел Сергеевич','+79040000013','p.nikitin@example.ru','2026-08-25 15:00:00+03'),
 (20,'Осипова Алина Дмитриевна','+79040000014',NULL,'2026-08-27 16:00:00+03'),
 (21,'Павлов Егор Максимович','+79040000015','e.pavlov@example.ru','2026-08-29 10:00:00+03'),
 (22,'Романова Полина Ильинична','+79040000016','p.romanova@example.ru','2026-08-31 11:00:00+03'),
 (23,'Семёнов Андрей Олегович','+79040000017','a.semenov@example.ru','2026-09-02 12:00:00+03'),
 (24,'Тихонова Виктория Сергеевна','+79040000018',NULL,'2026-09-04 13:00:00+03'),
 (25,'Ушаков Николай Игоревич','+79040000019','n.ushakov@example.ru','2026-09-06 14:00:00+03'),
 (26,'Фёдорова Ксения Андреевна','+79040000020','k.fedorova@example.ru','2026-09-08 15:00:00+03'),
 (27,'Хохлов Арсений Павлович','+79040000021','a.khokhlov@example.ru','2026-09-10 16:00:00+03'),
 (28,'Цветкова Ольга Михайловна','+79040000022',NULL,'2026-09-12 10:00:00+03'),
 (29,'Чернов Илья Денисович','+79040000023','i.chernov@example.ru','2026-09-14 11:00:00+03'),
 (30,'Широкова Анастасия Романовна','+79040000024','a.shirokova@example.ru','2026-09-16 12:00:00+03'),
 (31,'Щербаков Тимур Евгеньевич','+79040000025','t.shcherbakov@example.ru','2026-09-18 13:00:00+03'),
 (32,'Юдина Екатерина Львовна','+79040000026',NULL,'2026-09-20 14:00:00+03'),
 (33,'Яковлев Матвей Артёмович','+79040000027','m.yakovlev@example.ru','2026-09-22 15:00:00+03'),
 (34,'Абрамова Вероника Ильинична','+79040000028','v.abramova@example.ru','2026-09-24 16:00:00+03'),
 (35,'Беляев Константин Петрович','+79040000029',NULL,'2026-09-26 10:00:00+03'),
 (36,'Волкова Алиса Никитична','+79040000030','a.volkova@example.ru','2026-09-28 11:00:00+03'),
 (37,'Гаврилов Захар Михайлович','+79040000031','z.gavrilov@example.ru','2026-09-30 12:00:00+03'),
 (38,'Демидова Полина Аркадьевна','+79040000032',NULL,'2026-10-02 13:00:00+03');

INSERT INTO vehicles (vehicle_id,plate_number,vehicle_type,max_weight_kg,year_of_manufacture) VALUES
 (5,'М101АА77','велосипед',18,2024),(6,'М202ББ77','самокат',25,2025),
 (7,'М303ВВ77','легковой',250,2021),(8,'М404ГГ77','фургон',1200,2022),
 (9,'М505ДД77','велосипед',16,2023),(10,'М606ЕЕ77','самокат',22,2024),
 (11,'М707ЖЖ77','легковой',320,2020),(12,'М808ЗЗ77','фургон',1400,2025);

INSERT INTO couriers (courier_id,full_name,phone,hired_at,status,vehicle_id,rating) VALUES
 (6,'Елисеев Антон Борисович','+79050000001','2024-02-01','активен',5,4.7),
 (7,'Жданова Марина Викторовна','+79050000002','2024-03-12','активен',6,4.3),
 (8,'Зорин Алексей Юрьевич','+79050000003','2023-07-20','активен',7,4.9),
 (9,'Игнатьева Оксана Львовна','+79050000004','2023-10-05','активен',8,4.5),
 (10,'Калинин Сергей Петрович','+79050000005','2025-01-15','активен',9,NULL),
 (11,'Ларионова Вера Игоревна','+79050000006','2025-04-17','в_отпуске',10,4.1),
 (12,'Макаров Артём Валерьевич','+79050000007','2024-08-22','уволен',11,3.8),
 (13,'Назарова Диана Олеговна','+79050000008','2025-06-03','активен',NULL,4.6);

INSERT INTO addresses (address_id,zone_id,street,building,apartment) VALUES
 (9,1,'Покровка','12','8'),(10,1,'Мясницкая','7','21'),
 (11,2,'Каширское шоссе','24','5'),(12,2,'Нагатинская','9','17'),
 (13,3,'Лиговский проспект','44','2'),(14,3,'Рубинштейна','18','11'),
 (15,4,'Пушкина','31','6'),(16,4,'Кремлёвская','5','14'),
 (17,1,'Сретенка','3',''),(18,2,'Южная','6','9'),
 (19,3,'Московский проспект','101','33'),(20,4,'Чистопольская','20','4');

INSERT INTO orders (order_id,client_id,courier_id,pickup_address_id,dropoff_address_id,created_at,promised_at,delivered_at,status,is_express,delivery_fee) VALUES
 (9,7,6,9,10,'2026-09-03 09:00+03','2026-09-03 15:00+03','2026-09-03 14:20+03','доставлен',FALSE,420),
 (10,7,7,10,11,'2026-09-08 10:00+03','2026-09-08 18:00+03',NULL,'в_пути',TRUE,700),
 (11,8,8,11,12,'2026-09-12 08:00+03','2026-09-12 14:00+03','2026-09-12 13:30+03','доставлен',FALSE,380),
 (12,9,NULL,12,13,'2026-09-17 12:00+03','2026-09-18 12:00+03',NULL,'отменен',FALSE,0),
 (13,10,9,13,14,'2026-09-21 09:30+03','2026-09-21 17:00+03','2026-09-21 18:10+03','доставлен',FALSE,510),
 (14,11,10,14,15,'2026-09-26 11:00+03','2026-09-26 19:00+03',NULL,'назначен',TRUE,650),
 (15,12,6,15,16,'2026-10-02 08:30+03','2026-10-02 14:30+03','2026-10-02 14:00+03','доставлен',FALSE,320),
 (16,13,7,16,17,'2026-10-05 10:00+03','2026-10-05 18:00+03',NULL,'в_пути',FALSE,350),
 (17,14,8,17,18,'2026-10-09 13:00+03','2026-10-10 13:00+03',NULL,'отменен',FALSE,0),
 (18,15,9,18,19,'2026-10-13 09:00+03','2026-10-13 16:00+03','2026-10-13 15:40+03','доставлен',FALSE,490),
 (19,16,10,19,20,'2026-10-18 12:00+03','2026-10-18 20:00+03',NULL,'назначен',TRUE,720),
 (20,17,6,20,9,'2026-10-22 08:00+03','2026-10-22 14:00+03','2026-10-22 14:45+03','доставлен',FALSE,300),
 (21,18,NULL,9,11,'2026-10-26 11:30+03','2026-10-27 11:30+03',NULL,'создан',FALSE,350),
 (22,19,NULL,10,12,'2026-10-30 14:00+03','2026-10-31 14:00+03',NULL,'отменен',FALSE,0),
 (23,20,8,11,13,'2026-11-02 09:00+03','2026-11-02 15:00+03','2026-11-02 14:10+03','доставлен',FALSE,430),
 (24,21,9,12,14,'2026-11-05 10:00+03','2026-11-05 18:00+03',NULL,'в_пути',TRUE,680),
 (25,22,10,13,15,'2026-11-08 08:30+03','2026-11-08 16:30+03','2026-11-08 17:00+03','доставлен',FALSE,540),
 (26,23,6,14,16,'2026-11-11 12:00+03','2026-11-12 12:00+03',NULL,'назначен',FALSE,360),
 (27,24,7,15,17,'2026-11-14 09:00+03','2026-11-14 15:00+03','2026-11-14 14:50+03','доставлен',FALSE,310),
 (28,25,NULL,16,18,'2026-11-17 13:00+03','2026-11-18 13:00+03',NULL,'создан',FALSE,350),
 (29,26,9,17,19,'2026-11-20 10:00+03','2026-11-20 18:00+03',NULL,'отменен',FALSE,0),
 (30,27,10,18,20,'2026-11-23 08:00+03','2026-11-23 14:00+03','2026-11-23 13:40+03','доставлен',TRUE,750),
 (31,28,6,19,9,'2026-11-25 11:00+03','2026-11-25 19:00+03',NULL,'в_пути',FALSE,400),
 (32,29,7,20,10,'2026-11-27 14:00+03','2026-11-28 14:00+03',NULL,'назначен',FALSE,370),
 (33,30,8,9,12,'2026-11-29 09:00+03','2026-11-29 15:00+03','2026-11-29 15:30+03','доставлен',FALSE,460),
 (34,31,NULL,10,13,'2026-11-30 10:00+03','2026-12-01 10:00+03',NULL,'создан',FALSE,350),
 (35,32,NULL,11,14,'2026-11-30 12:00+03','2026-12-01 12:00+03',NULL,'создан',FALSE,350),
 (36,7,6,12,15,'2026-10-12 10:00+03','2026-10-12 18:00+03','2026-10-12 17:20+03','доставлен',FALSE,390),
 (37,8,7,13,16,'2026-10-20 09:00+03','2026-10-20 17:00+03',NULL,'отменен',FALSE,0),
 (38,9,8,14,17,'2026-11-03 11:00+03','2026-11-03 19:00+03','2026-11-03 18:30+03','доставлен',FALSE,410),
 (39,10,9,15,18,'2026-11-13 08:00+03','2026-11-13 14:00+03',NULL,'в_пути',FALSE,340),
 (40,11,10,16,19,'2026-11-21 13:00+03','2026-11-22 13:00+03','2026-11-22 12:30+03','доставлен',FALSE,520);

INSERT INTO packages (package_id,order_id,description,weight_kg,declared_value,is_fragile) VALUES
 (12,9,'Архив документов',0.50,0,FALSE),(13,10,'Монитор',6.20,18000,TRUE),
 (14,11,'Запчасти',12.00,24000,FALSE),(15,12,'Книги',3.50,2500,FALSE),
 (16,13,'Ваза',2.10,6000,TRUE),(17,14,'Обувь',1.80,9000,FALSE),
 (18,15,'Папка документов',0.30,0,FALSE),(19,16,'Кофемашина',8.50,22000,TRUE),
 (20,17,'Подарок',1.10,3500,TRUE),(21,18,'Текстиль',4.00,7500,FALSE),
 (22,19,'Телевизор',15.00,45000,TRUE),(23,20,'Мебельная фурнитура',5.40,12000,FALSE),
 (24,21,'Лекарства',0.80,1400,FALSE),(25,22,'Печатная продукция',2.20,1800,FALSE),
 (26,23,'Спортивный инвентарь',9.00,16000,FALSE),(27,24,'Фотоаппарат',1.40,52000,TRUE),
 (28,25,'Посуда',7.30,11000,TRUE),(29,26,'Комплект одежды',3.60,8500,FALSE),
 (30,27,'Канцелярия',1.20,2100,FALSE),(31,28,'Бытовая техника',11.00,33000,TRUE),
 (32,29,'Букет',1.00,4000,TRUE),(33,30,'Ноутбук',2.30,95000,TRUE),
 (34,31,'Детское кресло',6.80,13000,FALSE),(35,32,'Инструменты',10.00,20000,FALSE),
 (36,33,'Керамика',3.20,7600,TRUE),(37,34,'Документы',0.20,0,FALSE),
 (38,35,'Чайный набор',2.70,4800,TRUE),(39,36,'Книги',4.80,3900,FALSE),
 (40,37,'Аксессуары',0.90,2200,FALSE),(41,38,'Планшет',0.70,28000,TRUE),
 (42,39,'Продукты',5.00,6000,FALSE),(43,40,'Запчасти',13.50,31000,FALSE),
 (44,9,'Открытки',0.10,0,FALSE),(45,10,'Кабели',0.60,1200,FALSE),
 (46,13,'Упаковка',0.40,300,FALSE),(47,18,'Плед',1.50,2500,FALSE),
 (48,23,'Мяч',0.70,1800,FALSE),(49,30,'Мышь компьютерная',0.20,2500,FALSE),
 (50,33,'Защитный чехол',0.30,900,FALSE),(51,40,'Крепёж',0.80,700,FALSE);

INSERT INTO payments (payment_id,order_id,amount,method,paid_at) VALUES
 (5,9,420,'карта','2026-09-03 09:05+03'),(6,11,380,'онлайн','2026-09-12 08:10+03'),
 (7,13,510,'наличные','2026-09-21 09:35+03'),(8,15,320,'карта','2026-10-02 08:40+03'),
 (9,18,490,'онлайн','2026-10-13 09:05+03'),(10,20,300,'наличные','2026-10-22 08:05+03'),
 (11,23,430,'карта','2026-11-02 09:05+03'),(12,25,540,'онлайн','2026-11-08 08:35+03'),
 (13,27,310,'наличные','2026-11-14 09:05+03'),(14,30,750,'карта','2026-11-23 08:05+03'),
 (15,33,460,'онлайн','2026-11-29 09:05+03'),(16,36,390,'карта','2026-10-12 10:05+03'),
 (17,38,410,'наличные','2026-11-03 11:05+03'),(18,40,520,'онлайн','2026-11-21 13:05+03'),
 (23,10,700,'карта','2026-09-08 10:10+03'),(24,14,650,'онлайн','2026-09-26 11:05+03');

SELECT setval(pg_get_serial_sequence('delivery.clients','client_id'), (SELECT MAX(client_id) FROM clients));
SELECT setval(pg_get_serial_sequence('delivery.vehicles','vehicle_id'), (SELECT MAX(vehicle_id) FROM vehicles));
SELECT setval(pg_get_serial_sequence('delivery.couriers','courier_id'), (SELECT MAX(courier_id) FROM couriers));
SELECT setval(pg_get_serial_sequence('delivery.addresses','address_id'), (SELECT MAX(address_id) FROM addresses));
SELECT setval(pg_get_serial_sequence('delivery.orders','order_id'), (SELECT MAX(order_id) FROM orders));
SELECT setval(pg_get_serial_sequence('delivery.packages','package_id'), (SELECT MAX(package_id) FROM packages));
SELECT setval(pg_get_serial_sequence('delivery.payments','payment_id'), (SELECT MAX(payment_id) FROM payments));

INSERT INTO clients (client_id,full_name,phone,email,registered_at)
VALUES (39,'Новиков Тестовый Клиент','+79040000039','new.client@example.ru','2026-11-18 10:00+03');
INSERT INTO addresses (address_id,zone_id,street,building,apartment)
VALUES (21,1,'Тестовая улица','1','1');
INSERT INTO orders (order_id,client_id,courier_id,pickup_address_id,dropoff_address_id,created_at,promised_at,status,is_express,delivery_fee)
VALUES (41,39,13,21,9,'2026-11-18 10:00+03','2026-11-18 18:00+03','назначен',TRUE,700);
INSERT INTO packages (order_id,description,weight_kg,declared_value,is_fragile)
VALUES (41,'Тестовая посылка',1.00,1000,FALSE);
SELECT setval(pg_get_serial_sequence('delivery.clients','client_id'), (SELECT MAX(client_id) FROM clients));
SELECT setval(pg_get_serial_sequence('delivery.addresses','address_id'), (SELECT MAX(address_id) FROM addresses));
SELECT setval(pg_get_serial_sequence('delivery.orders','order_id'), (SELECT MAX(order_id) FROM orders));
UPDATE orders SET status='в_пути' WHERE order_id=41;
UPDATE orders SET delivery_fee=delivery_fee+25 WHERE is_express=TRUE AND status IN ('назначен','в_пути');
DELETE FROM clients WHERE client_id=38;
BEGIN;
UPDATE orders SET delivery_fee=delivery_fee+999 WHERE order_id=41;
INSERT INTO clients (full_name,phone,email) VALUES ('Временный клиент','+79040000040','temporary@example.ru');
ROLLBACK;

SELECT o.order_id,o.status,o.created_at,c.full_name AS client,
       r.full_name AS courier,zp.zone_name AS pickup_zone,pickup.street AS pickup_street,
       zd.zone_name AS dropoff_zone,dropoff.street AS dropoff_street,
       COALESCE(SUM(pkg.weight_kg),0) AS total_weight_kg,pay.amount AS paid_amount
FROM orders o JOIN clients c ON c.client_id=o.client_id
LEFT JOIN couriers r ON r.courier_id=o.courier_id
JOIN addresses pickup ON pickup.address_id=o.pickup_address_id
JOIN delivery_zones zp ON zp.zone_id=pickup.zone_id
JOIN addresses dropoff ON dropoff.address_id=o.dropoff_address_id
JOIN delivery_zones zd ON zd.zone_id=dropoff.zone_id
LEFT JOIN packages pkg ON pkg.order_id=o.order_id
LEFT JOIN payments pay ON pay.order_id=o.order_id
GROUP BY o.order_id,c.full_name,r.full_name,zp.zone_name,pickup.street,zd.zone_name,dropoff.street,pay.amount
ORDER BY o.order_id;

SELECT c.client_id,c.full_name
FROM clients c LEFT JOIN orders o ON o.client_id=c.client_id
LEFT JOIN payments p ON p.order_id=o.order_id
WHERE o.order_id IS NULL
GROUP BY c.client_id,c.full_name
ORDER BY c.client_id;

SELECT o.order_id,c.full_name AS client,r.full_name AS courier,
       SUM(pkg.weight_kg) AS total_weight_kg,pay.amount,pay.method
FROM orders o JOIN clients c ON c.client_id=o.client_id
JOIN couriers r ON r.courier_id=o.courier_id
JOIN packages pkg ON pkg.order_id=o.order_id
JOIN payments pay ON pay.order_id=o.order_id
WHERE o.status='доставлен' AND o.is_express=TRUE AND pay.method='карта'
GROUP BY o.order_id,c.full_name,r.full_name,pay.amount,pay.method
HAVING SUM(pkg.weight_kg)>2
ORDER BY total_weight_kg DESC;

SELECT status,is_express,COUNT(*) AS order_count,MIN(delivery_fee) AS min_fee,MAX(delivery_fee) AS max_fee
FROM orders GROUP BY status,is_express ORDER BY status,is_express;

SELECT c.client_id,c.full_name,COUNT(DISTINCT o.order_id) AS order_count,
       SUM(pkg.declared_value) AS declared_value_sum,AVG(pkg.weight_kg) AS avg_package_weight
FROM clients c JOIN orders o ON o.client_id=c.client_id JOIN packages pkg ON pkg.order_id=o.order_id
GROUP BY c.client_id,c.full_name
HAVING COUNT(DISTINCT o.order_id)>1
ORDER BY declared_value_sum DESC;

SELECT date_trunc('month',created_at)::date AS month,
       COUNT(*) AS order_count,SUM(delivery_fee) AS fee_sum,
       AVG(EXTRACT(EPOCH FROM (delivered_at-created_at))/3600)
           FILTER (WHERE status='доставлен') AS avg_delivery_hours
FROM orders GROUP BY date_trunc('month',created_at)::date ORDER BY month;

SELECT c.client_id,c.full_name,SUM(pkg.declared_value)/COUNT(pkg.package_id) AS avg_declared_value
FROM clients c JOIN orders o ON o.client_id=c.client_id
JOIN addresses a ON a.address_id=o.pickup_address_id
JOIN delivery_zones z ON z.zone_id=a.zone_id
JOIN packages pkg ON pkg.order_id=o.order_id
GROUP BY c.client_id,c.full_name,z.zone_id
HAVING AVG(pkg.declared_value) > (
    SELECT AVG(pkg2.declared_value)
    FROM orders o2 JOIN addresses a2 ON a2.address_id=o2.pickup_address_id
    JOIN packages pkg2 ON pkg2.order_id=o2.order_id
    WHERE a2.zone_id=z.zone_id
);

SELECT z.zone_id,z.zone_name
FROM delivery_zones z
WHERE EXISTS (
    SELECT 1 FROM addresses a JOIN orders o ON o.pickup_address_id=a.address_id
    JOIN payments p ON p.order_id=o.order_id
    WHERE a.zone_id=z.zone_id AND o.is_express=TRUE AND p.amount>500
);

SELECT r.courier_id,r.full_name
FROM couriers r
WHERE r.status='активен' AND NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.courier_id=r.courier_id
      AND o.status='доставлен' AND o.delivered_at >= '2026-11-01'::timestamptz
      AND o.delivered_at < '2026-12-01'::timestamptz
);

SELECT c.client_id,c.full_name,
       (SELECT COUNT(*) FROM orders o WHERE o.client_id=c.client_id) AS order_count
FROM clients c
WHERE (SELECT COUNT(*) FROM orders o WHERE o.client_id=c.client_id)>=2
ORDER BY order_count DESC,c.client_id;

WITH order_inputs AS (
    SELECT o.order_id,date_trunc('month',o.created_at)::date AS month,
           z.zone_name,o.status,o.delivery_fee,o.promised_at,o.delivered_at,
           COALESCE(pkg.total_weight_kg,0) AS total_weight_kg,
           pay.amount AS paid_amount
    FROM orders o JOIN addresses a ON a.address_id=o.pickup_address_id
    JOIN delivery_zones z ON z.zone_id=a.zone_id
    LEFT JOIN (SELECT order_id,SUM(weight_kg) AS total_weight_kg FROM packages GROUP BY order_id) pkg
      ON pkg.order_id=o.order_id
    LEFT JOIN payments pay ON pay.order_id=o.order_id
), order_metrics AS (
    SELECT month,zone_name,status,delivery_fee,paid_amount,total_weight_kg,
           CASE WHEN status='доставлен' THEN delivered_at<=promised_at END AS delivered_on_time,
           CASE WHEN status='доставлен' THEN EXTRACT(EPOCH FROM (delivered_at-promised_at))/3600 END AS delay_hours
    FROM order_inputs
), zone_month AS (
    SELECT month,zone_name,COUNT(*) AS orders_total,
           COUNT(*) FILTER (WHERE status='доставлен') AS delivered_count,
           COUNT(*) FILTER (WHERE status='отменен') AS cancelled_count,
           COUNT(*) FILTER (WHERE delivered_on_time=TRUE) AS on_time_count,
           SUM(delivery_fee) FILTER (WHERE status<>'отменен') AS planned_fee,
           SUM(paid_amount) AS collected_payment,
           AVG(total_weight_kg) AS avg_order_weight,
           AVG(delay_hours) FILTER (WHERE delay_hours>0) AS avg_delay_hours
    FROM order_metrics GROUP BY month,zone_name
)
SELECT month,zone_name,orders_total,delivered_count,cancelled_count,on_time_count,
       ROUND(100.0*on_time_count/NULLIF(delivered_count,0),1) AS on_time_percent,
       planned_fee,collected_payment,ROUND(avg_order_weight,2) AS avg_order_weight_kg,
       ROUND(avg_delay_hours,2) AS avg_late_hours
FROM zone_month ORDER BY month,zone_name;

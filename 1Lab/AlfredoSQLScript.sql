-- Подготовка схемы и тестовых данных (вспомогательные запросы и наполнение таблиц)

-- Выводит список всех пользовательских таблиц в схеме public в алфавитном порядке.
-- Возвращает: один столбец tablename с именами таблиц.
SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename;

-- Выводит список пользовательских ENUM-типов в базе данных.
-- Возвращает: один столбец typname с названиями перечислимых типов.
SELECT typname FROM pg_type WHERE typtype = 'e';

-- Добавляет справочные виды изделий и компонентов в таблицу Item_type.
-- Возвращает: статус выполнения вставки (INSERT 0 10).
INSERT INTO Item_type (Item_type_name, is_component) VALUES
('Кольцо',        FALSE),
('Серьга',        FALSE),
('Цепочка',       FALSE),
('Браслет',       FALSE),
('Подвеска',      FALSE),
('Кулон',         TRUE),
('Замок',         TRUE),
('карточка покемона',FALSE),
('Сапфир',       	TRUE),
('Рубин',			TRUE);

-- Добавляет материалы и их цены в справочник Materials.
-- Возвращает: статус выполнения вставки (INSERT 0 10).
INSERT INTO Materials (materials_name, materials_price) VALUES
('Золото 585',   4500.00),
('Золото 750',   5800.00),
('Серебро 925',    80.00),
('Платина 950',  3200.00),
('Палладий 500', 2500.00),
('Медь',           50.00),
('Латунь',         40.00),
('Титан',        1500.00),
('Сапфир',      12000.00),
('Рубин',       3000.00);

-- Добавляет записи клиентов ломбарда в таблицу Client.
-- Возвращает: статус выполнения вставки (INSERT 0 10).
INSERT INTO Client (client_last_name, client_first_name, client_middle_name,
                    client_passport_seria, client_passport_number, client_address) VALUES
('Иванов',   'Иван',    'Иванович',  '1234','567890','г. Москва, ул. Ленина, д.1, кв.10'),
('Петров',   'Пётр',    'Петрович',  '1234','567891','г. Москва, ул. Мира, д.5, кв.22'),
('Сидорова', 'Анна',    'Сергеевна', '2345','111222','г. Санкт-Петербург, Невский пр., д.10'),
('Кузнецов', 'Олег',    'Андреевич', '3456','333444','г. Казань, ул. Баумана, д.7'),
('Смирнова', 'Елена',   'Викторовна','4567','555666','г. Екатеринбург, ул. Ленина, д.3'),
('Попов',    'Дмитрий', 'Олегович',  '5678','777888','г. Новосибирск, ул. Кирова, д.15'),
('Волкова',  'Мария',   'Игоревна',  '6789','999000','г. Москва, ул. Тверская, д.20'),
('Соколов',  'Артём',   NULL,        '7890','121212','г. Сочи, ул. Морская, д.8'),
('Морозова', 'Ольга',   'Павловна',  '8901','343434','г. Владивосток, ул. Светланская, д.12'),
('Лебедев',  'Николай', 'Николаевич','9012','565656','г. Самара, ул. Ленинградская, д.4');

-- Добавляет объекты (простые и составные изделия) в таблицу Item.
-- Возвращает: статус выполнения вставки (INSERT 0 10).
INSERT INTO Item (item_type_id, item_percent_wear, item_status, item_kind) VALUES
(1, 10, 'принято',      'простой'),   -- 1: кольцо
(2, 5,  'на_продаже',   'простой'),   
(3, 20, 'принято',      'простой'),   
(4, 15, 'на_продаже',   'простой'),   
(5, 0,  'выкуплено',    'простой'),   
(1, 30, 'принято',      'простой'),   
(2, 25, 'продано_с_витрины', 'простой'), 
(1, 10, 'принято',      'составной'), 
(4, 5,  'на_продаже',   'составной'), 
(3, 0,  'принято',      'составной'); 

-- Обновляет цену и дату продажи для изделия с item_id = 7.
-- Возвращает: статус обновления (UPDATE 1).
UPDATE Item
   SET item_sale_price = 15000.00,
       item_sale_date  = DATE '2025-09-15'
 WHERE item_id = 7;

-- Заполняет связующую таблицу Item_Materials (состав материалов и вес для простых изделий).
-- Возвращает: статус выполнения вставки (INSERT 0 7).
INSERT INTO Item_Materials (i_m_item_id, i_m_item_kind, i_m_materials_id, i_m_weight) VALUES
(1, 'простой', 1, 5.20),   -- кольцо: золото 585
(2, 'простой', 3, 3.10),   
(3, 'простой', 1, 12.50),  
(4, 'простой', 4, 8.70),   
(5, 'простой', 1, 2.40),   
(6, 'простой', 2, 4.90),   
(7, 'простой', 3, 3.00);   

-- Заполняет таблицу Components (входящие компоненты для составных изделий).
-- Возвращает: статус выполнения вставки (INSERT 0 6).
INSERT INTO Components (components_item_id, components_item_kind, components_item_type_id) VALUES
(8,  'составной', 6),  
(8,  'составной', 7), 
(9,  'составной', 8), 
(9,  'составной', 9),  
(10, 'составной', 7),  
(10, 'составной', 9);  

-- Добавляет залоговые билеты / операции в таблицу Pawn.
-- Возвращает: статус выполнения вставки (INSERT 0 10).
INSERT INTO Pawn (pawn_client_id, pawn_item_id, pawn_sign_date, pawn_summ, pawn_comis, pawn_end_date, pawn_redemption_date) VALUES

(1, 1, DATE '2025-06-01', 25000.00, 15, DATE '2025-09-01', NULL),
(1, 3, DATE '2025-07-10', 40000.00, 12, DATE '2025-10-10', NULL),

(2, 2, DATE '2025-05-20', 18000.00, 10, DATE '2025-08-20', DATE '2025-08-15'),
(2, 5, DATE '2025-06-15', 12000.00, 15, DATE '2025-09-15', DATE '2025-09-10'),

(3, 4, DATE '2025-08-01', 35000.00, 14, DATE '2025-11-01', NULL),
(3, 7, DATE '2025-08-10', 10000.00, 20, DATE '2025-11-10', DATE '2025-09-15'),

(4, 6,  DATE '2025-07-01', 22000.00, 13, DATE '2025-10-01', NULL),
(5, 8,  DATE '2025-06-20', 55000.00, 10, DATE '2025-09-20', NULL),
(6, 9,  DATE '2025-08-05', 48000.00, 12, DATE '2025-11-05', NULL),
(7, 10, DATE '2025-07-15', 30000.00, 15, DATE '2025-10-15', NULL);

-- Проставляет активный залоговый договор (item_active_pawn_id) для изделий.
-- Возвращает: статусы обновления строк (UPDATE 1 для каждого запроса).
UPDATE Item SET item_active_pawn_id = 1 WHERE item_id = 1;
UPDATE Item SET item_active_pawn_id = 2 WHERE item_id = 3;
UPDATE Item SET item_active_pawn_id = 5 WHERE item_id = 4;
UPDATE Item SET item_active_pawn_id = 7 WHERE item_id = 6;
UPDATE Item SET item_active_pawn_id = 8 WHERE item_id = 8;
UPDATE Item SET item_active_pawn_id = 9 WHERE item_id = 9;
UPDATE Item SET item_active_pawn_id = 10 WHERE item_id = 10;

-- Подсчитывает количество залоговых операций по фамилии клиента и сортирует по убыванию количества.
-- Возвращает: фамилию клиента (client_last_name) и количество залогов (cnt).
SELECT c.client_last_name, COUNT(p.pawn_id) AS cnt
FROM Client c
JOIN Pawn p ON p.pawn_client_id = c.client_id
GROUP BY c.client_last_name
ORDER BY cnt DESC;


-- 3 лаборатоная
-- 1 часть
-- 1 задание

-- [п. 1.1] Выбирает материалы и сортирует их по названию по возрастанию, а при совпадении названий — по цене по убыванию.
-- Возвращает: столбцы materials_name и materials_price для всех записей таблицы Materials.
select 
	materials_name, 
	materials_price
from Materials 
order by materials_name asc, materials_price desc

-- [п. 1.2] Выбирает залоговые операции с датой оформления позже 2025-10-01.
-- Возвращает: все столбцы таблицы Pawn для подходящих записей.
select *
from Pawn
where pawn_sign_date > '2025-10-01'

-- [п. 1.2] Выбирает виды изделий из справочника Item_type, которые не являются компонентами (is_component = false).
-- Возвращает: все столбцы таблицы Item_type для некомпонентных типов изделий.
select *
from Item_type
where is_component = false

-- [п. 1.2] Выбирает материалы со стоимостью в диапазоне от 1500.00 до 5800.00 включительно.
-- Возвращает: все столбцы таблицы Materials, попадающие в указанный ценовой интервал.
select *
from Materials
where materials_price between 1500.00 and 5800.00

-- [п. 1.3] Группирует виды изделий по признаку is_component и подсчитывает количество записей в каждой группе.
-- Возвращает: признак is_component и количество типов изделий (count_items).
select 
	is_component,
	count(*) as count_items
from Item_type
group by is_component

-- [п. 1.3] Вычисляет общую агрегатную статистику по таблице Materials без группировки.
-- Возвращает: одну строку с общим числом материалов (total_material_names), максимальной (max_materials_price) и минимальной (min_materials_price) ценой.
select 
	count(*) 			as total_material_names,
	max(materials_price) as max_materials_price,
	min(materials_price) as min_materials_price
from Materials
 
-- [п. 1.4] Подсчитывает количество видов изделий с группировкой ROLLUP по двум столбцам (item_type_name, is_component), добавляя промежуточные и общий итоги.
-- Возвращает: item_type_name, is_component и счётчик cnt (включая строки подытогов и общего итога с NULL).
select
	item_type_name, 
    is_component,
	count(*) as cnt
from Item_type
group by rollup(item_type_name, is_component)

-- [п. 1.4] Подсчитывает количество видов изделий с группировкой CUBE по двум столбцам (item_type_name, is_component) для всех комбинаций группировок и итогов.
-- Возвращает: item_type_name, is_component и счётчик cnt для всех сочетаний подытогов и общего итога.
select
	item_type_name, 
    is_component,
	count(*) as cnt
from Item_type
group by cube(item_type_name, is_component)

-- [п. 1.4] Формирует иерархические подытоги и общий итог по статусу (item_status) и виду (item_kind) изделий с помощью ROLLUP и выводит NULL в конце.
-- Возвращает: item_status, item_kind и количество изделий cnt.
select 
    item_status,
    item_kind,
    count(*) as cnt
from Item
group by rollup(item_status, item_kind)
order by item_status nulls last, item_kind nulls last

-- [п. 1.4 / 6.1] Группирует материалы по названию и ценовой категории ('Дорогие' / 'Дешевые') с помощью CUBE, подсчитывая количество и сумму цен.
-- Возвращает: materials_name, price_category, количество записей cnt и сумму цен total_price по всем комбинациям куба.
select 
    materials_name,
    case 
        when materials_price >= 3000 then 'Дорогие'
        else 'Дешевые'
    end as price_category,
    count(*) AS cnt,
    sum(materials_price) as total_price
from Materials
group by cube (materials_name, 
               case 
                   when materials_price >= 3000 then 'Дорогие'
                   else 'Дешевые'
               end)
order by materials_name nulls last, price_category nulls last

-- [п. 1.5] Выбирает названия видов изделий, в которых отсутствует буква «о» (с учётом регистра в PostgreSQL).
-- Возвращает: столбец item_type_name для подходящих видов изделий.
select item_type_name 
from Item_type 
where item_type_name not like '%о%'

-- [п. 1.5 / доп. пример LIKE] Выбирает материалы, название которых содержит подстроку «Золото».
-- Возвращает: столбцы materials_name и materials_price для найденных материалов.
select materials_name, materials_price 
from Materials 
where materials_name like '%Золото%'

-- [п. 1.5] Выбирает залоговые билеты, дата оформления которых не приходится на март ('-03-').
-- Возвращает: столбцы pawn_id и pawn_sign_date для записей вне марта.
select pawn_id, pawn_sign_date
from Pawn 
where pawn_sign_date::text not like '%-03-%'

-- 2 задание

-- [п. 2.1] Соединяет Pawn, Client, Item и Item_type через перечисление таблиц и условие WHERE, заменяя коды на фамилию клиента и название вида изделия.
-- Возвращает: pawn_id, client_last_name, item_type_name и pawn_summ.
select p.pawn_id, c.client_last_name, it.item_type_name, p.pawn_summ
from Pawn p, Client c, Item i, Item_type it
where p.pawn_client_id = c.client_id
  and p.pawn_item_id = i.item_id
  and i.item_type_id = it.item_type_id

-- [п. 2.2] Реализует выборку по связанным таблицам Pawn, Client, Item и Item_type через явное внутреннее соединение INNER JOIN.
-- Возвращает: pawn_client_id, pawn_item_id, pawn_sign_date и pawn_summ для связанных записей.
select p.pawn_client_id, p.pawn_item_id, p.pawn_sign_date, p.pawn_summ
from Pawn p
inner join Client c on p.pawn_client_id = c.client_id
inner join Item   i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id

-- [п. 2.2] Выбирает изделия со статусом 'продано_с_витрины', соединяя Item и Item_type через INNER JOIN.
-- Возвращает: item_id, item_type_name, item_sale_price и item_sale_date проданных с витрины изделий.
select i.item_id, it.item_type_name, i.item_sale_price, i.item_sale_date
from Item i
inner join Item_type it on i.item_type_id = it.item_type_id
where i.item_status = 'продано_с_витрины'

-- [п. 2.3] Выполняет левое внешнее соединение Client и Pawn (LEFT JOIN), сохраняя всех клиентов даже без залоговых операций.
-- Возвращает: client_last_name, а также pawn_id и pawn_summ (или NULL, если залогов у клиента нет).
select 
	c.client_last_name, 
	p.pawn_id, 
	p.pawn_summ
from Client c
left join Pawn p on c.client_id = p.pawn_client_id

-- [п. 2.3 / 2.4] Выполняет правое внешнее соединение Client и Pawn (RIGHT JOIN), сохраняя все записи из таблицы Pawn.
-- Возвращает: pawn_id, pawn_summ и client_last_name для каждой залоговой операции.
select 
	p.pawn_id, 
	p.pawn_summ, 
	c.client_last_name
from Client c
right join Pawn p on c.client_id = p.pawn_client_id 

-- [п. 2.5] Соединяет Client и Pawn, группирует по ФИО клиента и считает число залогов и их общую сумму.
-- Возвращает: client_last_name, client_first_name, количество залогов total_pawns и сумму total_summ.
select 
	c.client_last_name, 
	c.client_first_name, 
	count(p.pawn_id) as total_pawns, 
	sum(p.pawn_summ) as total_summ
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
group by c.client_last_name, c.client_first_name 

-- [п. 2.5] Соединяет Pawn, Item и Item_type и вычисляет среднюю сумму залога по каждому виду изделия.
-- Возвращает: item_type_name и среднюю сумму залога avg_pawn_summ.
select 
	it.item_type_name, 
	avg(p.pawn_summ) as avg_pawn_summ
from Pawn p
inner join Item i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id
group by it.item_type_name

-- [п. 2.6] Группирует залоги по фамилии клиента и отбирает через HAVING только клиентов с количеством залогов строго больше 2.
-- Возвращает: client_last_name и total_pawns для клиентов с более чем 2 залогами.
select 
	c.client_last_name, 
	count(p.pawn_id) as total_pawns
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
group by c.client_last_name
having count(p.pawn_id) > 2

-- [п. 2.7] Находит клиентов через вложенный запрос с оператором IN, которые сдавали в залог изделия вида 'кольцо'.
-- Возвращает: столбец client_last_name подходящих клиентов.
select client_last_name
from Client
where client_id in(
	select p.pawn_client_id
	from Pawn p
	inner join Item i on p.pawn_item_id = i.item_id
	inner join Item_type it on i.item_type_id = it.item_type_id
	where it.item_type_name = 'кольцо'
	)


-- 3 задание

-- [п. 3.1] Создаёт представление view_pawn_details с подробной информацией о залоге, клиенте, виде и статусе изделия.
-- Возвращает: статус создания представления (CREATE VIEW); при выборке из него возвращает поля pawn_id, pawn_sign_date, pawn_summ, client_last_name, client_first_name, item_type_name, item_status.
create view view_pawn_details as
	select
		p.pawn_id,
		p.pawn_sign_date,
		p.pawn_summ,
		c.client_last_name,
		c.client_first_name,
		it.item_type_name,
		i.item_status
	from Pawn p
	inner join Client c on p.pawn_client_id = c.client_id
	inner join Item i on p.pawn_item_id = i.item_id
	inner join Item_type it on i.item_type_id = it.item_type_id

-- [п. 3.1] Создаёт представление client_pawns_statistic со статистикой по количеству и сумме залогов для каждого клиента.
-- Возвращает: статус создания представления (CREATE VIEW); при выборке возвращает client_id, client_last_name, client_first_name, cnt и summ.
create view client_pawns_statistic as
	select 
		c.client_id,
		c.client_last_name,
		c.client_first_name,
		count(p.pawn_id) as cnt,
		sum(p.pawn_summ) as summ
		from Client c
		left join Pawn p on c.client_id = p.pawn_client_id
		group by c.client_id, c.client_last_name

-- [п. 3.2] Использует CTE client_total для подсчёта суммы залогов по клиентам и выбирает тех, чья сумма выше средней по клиентам.
-- Возвращает: client_last_name и суммарную сумму залогов ct.summ для клиентов выше среднего.
with client_total as (
select 
	pawn_client_id,
	sum(pawn_summ) as summ
	from Pawn
	group by pawn_client_id
)
select 
	c.client_last_name, 
	ct.summ
from Client c
inner join client_total ct on c.client_id = ct.pawn_client_id
where ct.summ > (select avg(summ) from client_total)


-- 4 задание

-- [п. 4.1] Нумерует залоговые операции оконной функцией ROW_NUMBER() по убыванию суммы залога без секционирования.
-- Возвращает: pawn_id, pawn_summ и порядковый номер row_num.
select pawn_id, pawn_summ,
	row_number() over (order by pawn_summ desc) as row_num
from Pawn

-- [п. 4.1] Ранжирует изделия функцией RANK() по убыванию процента износа внутри каждой группы статуса item_status.
-- Возвращает: item_id, item_status, item_percent_wear и ранг rank_by_status.
select item_id, item_status, item_percent_wear,
       rank() over (partition by item_status order by item_percent_wear desc) as rank_by_status
from Item


-- 5 задание

-- [п. 5.1] Объединяет названия видов изделий и материалов через UNION (без дублей) и сортирует результат по возрастанию.
-- Возвращает: единый столбец itn с уникальными названиями.
select 
	item_type_name as itn
from Item_type
union
select materials_name as mn
from Materials
order by itn asc

-- [п. 5.1] Находит разность множеств (EXCEPT): идентификаторы видов изделий из Item_type, которые не встречаются в таблице Item.
-- Возвращает: столбец item_type_id неиспользуемых в Item видов изделий.
select item_type_id
from Item_type
except
select item_type_id 
from Item


-- 6 задание

-- [п. 6.1 / 6.2] Через CTE и агрегацию с CASE разворачивает статусы ('принято', 'на_продаже') по видам item_kind, а затем через UNION ALL приводит к плоскому списку (аналог unpivot).
-- Возвращает: item_kind, status_name и количество изделий count_items (где количество больше 0).
with pivoted_data as (
    select 
        item_kind, 
        sum(case when item_status = 'принято' then 1 else 0 end) as cnt_accepted,
        sum(case when item_status = 'на_продаже' then 1 else 0 end) as cnt_on_sale
    from Item
    group by item_kind
)
select item_kind, 'принято' as status_name, cnt_accepted as count_items 
from pivoted_data 
where cnt_accepted > 0 

union all

select item_kind, 'на_продаже' as status_name, cnt_on_sale as count_items 
from pivoted_data 
where cnt_on_sale > 0

-- 2 часть
-- 1 задание 

-- [Часть 2, запрос a] Выдаёт список товаров, выставленных на продажу (item_status = 'на_продаже'), с их видом.
-- Возвращает: item_id и item_type_name товаров в статусе 'на_продаже'.
select 
	i.item_id,
	it.item_type_name
from Item i
inner join Item_type it on i.item_type_id = it.item_type_id
where i.item_status = 'на_продаже'

-- 2 задание

-- [Часть 2, запрос b] Выдаёт принятые в залог и ещё не выкупленные изделия с группировкой по дате оформления и виду товара.
-- Возвращает: дату оформления pawn_sign_date, вид товара item_type_name и количество изделий count.
select 
	p.pawn_sign_date,
	it.item_type_name,
	count(i.item_id)
from Pawn p
inner join Item i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id
where p.pawn_redemption_date is null and i.item_status = 'принято'
group by p.pawn_sign_date, it.item_type_name

-- 3 задание

-- [Часть 2, запрос c] Считает выручку ломбарда от комиссионных с начала текущего года по каждому виду товара.
-- Возвращает: item_type_name и сумму комиссионных для договоров с даты начала текущего года.
select
	it.item_type_name,
	sum(p.pawn_summ * (p.pawn_comis / 100.0))
from Pawn p
inner join Item i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id
where p.pawn_sign_date >= date_trunc('year', current_date)
group by it.item_type_name

-- 4 задание

-- [Часть 2, запрос d] Находит клиентов, у которых истёк срок возврата (pawn_end_date < current_date) и товар ещё не выкуплен.
-- Возвращает: client_last_name, client_first_name, pawn_id и pawn_end_date просроченных залогов.
select 
	c.client_last_name,
	c.client_first_name, 
	p.pawn_id,
	p.pawn_end_date
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
where p.pawn_redemption_date is null 
  and p.pawn_end_date < current_date

-- 5 задание

-- [Часть 2, запрос e] Находит клиентов с числом залогов от 2 и выше, у которых все оформленные залоги имеют дату выкупа (pawn_redemption_date).
-- Возвращает: client_last_name, client_first_name, общее число залогов и число выкупленных залогов.
select 
	c.client_last_name,
	c.client_first_name,
	count(p.pawn_id),
	count(p.pawn_redemption_date)
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
group by c.client_id, c.client_last_name, c.client_first_name
having count(p.pawn_id) >= 2 and count(p.pawn_id) = count(p.pawn_redemption_date)

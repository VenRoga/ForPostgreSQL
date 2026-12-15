-- Подготовка схемы и тестовых данных (вспомогательные запросы и наполнение таблиц)

-- Задача: Получить перечень всех таблиц базы данных ломбарда в схеме public в алфавитном порядке.
-- Возвращает: один столбец tablename с именами таблиц.
SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename;

-- Задача: Получить список пользовательских справочных типов-перечислений (ENUM), заданных в базе данных.
-- Возвращает: один столбец typname с названиями перечислимых типов.
SELECT typname FROM pg_type WHERE typtype = 'e';

-- Задача: Внести в справочник видов изделий и комплектующих 10 позиций с признаком того, является ли позиция комплектующим или вставкой.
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

-- Задача: Внести в справочник материалов 10 наименований (металлы и камни) с указанием цены.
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

-- Задача: Зарегистрировать в базе 10 клиентов ломбарда с ФИО, паспортными данными и адресом.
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

-- Задача: Добавить в учёт 10 товаров (простых и составных) с указанием вида, процента износа, статуса и типа конструкции.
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

-- Задача: Зафиксировать цену и дату продажи с витрины для товара с кодом 7.
-- Возвращает: статус обновления (UPDATE 1).
UPDATE Item
   SET item_sale_price = 15000.00,
       item_sale_date  = DATE '2025-09-15'
 WHERE item_id = 7;

-- Задача: Указать для простых товаров входящие материалы и их вес.
-- Возвращает: статус выполнения вставки (INSERT 0 7).
INSERT INTO Item_Materials (i_m_item_id, i_m_item_kind, i_m_materials_id, i_m_weight) VALUES
(1, 'простой', 1, 5.20),   -- кольцо: золото 585
(2, 'простой', 3, 3.10),   
(3, 'простой', 1, 12.50),  
(4, 'простой', 4, 8.70),   
(5, 'простой', 1, 2.40),   
(6, 'простой', 2, 4.90),   
(7, 'простой', 3, 3.00);   

-- Задача: Указать для составных товаров входящие в них компоненты и вставки.
-- Возвращает: статус выполнения вставки (INSERT 0 6).
INSERT INTO Components (components_item_id, components_item_kind, components_item_type_id) VALUES
(8,  'составной', 6),  
(8,  'составной', 7), 
(9,  'составной', 8), 
(9,  'составной', 9),  
(10, 'составной', 7),  
(10, 'составной', 9);  

-- Задача: Оформить 10 залоговых билетов с указанием клиента, товара, даты оформления, суммы займа, комиссии, срока выкупа и даты выкупа.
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

-- Задача: Привязать к товарам их текущие активные залоговые договоры.
-- Возвращает: статусы обновления строк (UPDATE 1 для каждого запроса).
UPDATE Item SET item_active_pawn_id = 1 WHERE item_id = 1;
UPDATE Item SET item_active_pawn_id = 2 WHERE item_id = 3;
UPDATE Item SET item_active_pawn_id = 5 WHERE item_id = 4;
UPDATE Item SET item_active_pawn_id = 7 WHERE item_id = 6;
UPDATE Item SET item_active_pawn_id = 8 WHERE item_id = 8;
UPDATE Item SET item_active_pawn_id = 9 WHERE item_id = 9;
UPDATE Item SET item_active_pawn_id = 10 WHERE item_id = 10;

-- Задача: Подсчитать, сколько раз каждый клиент обращался за залогом, и вывести список по убыванию числа обращений.
-- Возвращает: фамилию клиента (client_last_name) и количество залогов (cnt).
SELECT c.client_last_name, COUNT(p.pawn_id) AS cnt
FROM Client c
JOIN Pawn p ON p.pawn_client_id = c.client_id
GROUP BY c.client_last_name
ORDER BY cnt DESC;


-- 3 лабораторная
-- 1 часть
-- 1 задание

-- Задача [п. 1.1]: Вывести прайс-лист материалов (название и цена), отсортировав позиции по названию по алфавиту, а при одинаковом названии — от самых дорогих к более дешёвым.
-- Выводит: materials_name и materials_price, отсортированные по materials_name ASC, materials_price DESC.
select 
	materials_name, 
	materials_price
from Materials 
order by materials_name asc, materials_price desc

-- Задача [п. 1.2, пример 1]: Найти все залоговые билеты, оформленные после 1 октября 2025 года.
-- Выводит: все столбцы таблицы Pawn для записей, где pawn_sign_date > '2025-10-01'.
select *
from Pawn
where pawn_sign_date > '2025-10-01'

-- Задача [п. 1.2, пример 2]: Вывести из справочника видов и компонентов только те позиции, которые относятся к основным видам изделий, а не к комплектующим или вставкам.
-- Выводит: все столбцы Item_type, где is_component = false.
select *
from Item_type
where is_component = false

-- Задача [п. 1.2, пример 3]: Подобрать материалы из справочника со стоимостью от 1500.00 до 5800.00 включительно.
-- Выводит: все столбцы Materials, где materials_price находится в диапазоне от 1500.00 до 5800.00 включительно.
select *
from Materials
where materials_price between 1500.00 and 5800.00

-- Задача [п. 1.3, пример 1]: Подсчитать, сколько позиций в справочнике относится к основным видам изделий и сколько — к комплектующим/вставкам.
-- Выводит: is_component и count_items — количество типов изделий в каждой группе.
select 
	is_component,
	count(*) as count_items
from Item_type
group by is_component

-- Задача [п. 1.3, пример 2]: Определить общую численность наименований в справочнике материалов, а также максимальную и минимальную цену материала.
-- Выводит: одну строку: total_material_names, max_materials_price, min_materials_price.
select 
	count(*) 			as total_material_names,
	max(materials_price) as max_materials_price,
	min(materials_price) as min_materials_price
from Materials
 
-- Задача [п. 1.4, пример 1]: Сформировать отчёт по позициям справочника (название, признак комплектующего и количество) с промежуточными итогами по наименованию и общим итогом по всему справочнику.
-- Выводит: item_type_name, is_component и cnt с промежуточными и общим итогами по ROLLUP.
select
	item_type_name, 
    is_component,
	count(*) as cnt
from Item_type
group by rollup(item_type_name, is_component)

-- Задача [п. 1.4, пример 2]: Сформировать многомерный отчёт по позициям справочника (название, признак комплектующего и количество) со всеми возможными комбинациями группировок и общим итогом.
-- Выводит: item_type_name, is_component и cnt для всех комбинаций CUBE и общего итога.
select
	item_type_name, 
    is_component,
	count(*) as cnt
from Item_type
group by cube(item_type_name, is_component)

-- Задача [п. 1.4, пример 3]: Сформировать отчёт по остаткам и движению товаров в разрезе статуса товара и его конструкции (простой/составной) с промежуточными итогами по статусу и общим итогом.
-- Выводит: item_status, item_kind и cnt с иерархическими подытогами ROLLUP и общим итогом.
select 
    item_status,
    item_kind,
    count(*) as cnt
from Item
group by rollup(item_status, item_kind)
order by item_status nulls last, item_kind nulls last

-- Задача [п. 1.4 / 6.1]: Разделить материалы на две ценовые категории («Дорогие» при цене от 3000 и «Дешёвые» ниже 3000) и вывести количество и суммарную стоимость по всем комбинациям наименования и категории с общим итогом.
-- Выводит: materials_name, price_category, cnt и total_price по всем комбинациям CUBE.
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

-- Задача [п. 1.5, пример 1]: Найти виды изделий и комплектующих, в названии которых отсутствует строчная буква «о».
-- Выводит: item_type_name видов изделий, в названии которых нет буквы «о».
select item_type_name 
from Item_type 
where item_type_name not like '%о%'

-- Задача [п. 1.5, доп. пример LIKE]: Найти все материалы, в названии которых встречается слово «Золото», вместе с их ценой.
-- Выводит: materials_name и materials_price материалов, название которых содержит «Золото».
select materials_name, materials_price 
from Materials 
where materials_name like '%Золото%'

-- Задача [п. 1.5, пример 2]: Найти залоговые билеты, оформленные не в марте.
-- Выводит: pawn_id и pawn_sign_date залоговых билетов, оформленных не в марте.
select pawn_id, pawn_sign_date
from Pawn 
where pawn_sign_date::text not like '%-03-%'

-- 2 задание

-- Задача [п. 2.1, пример 1]: Вывести список залоговых билетов с фамилией клиента, видом заложенного товара и суммой займа (через соединение по условию в WHERE).
-- Выводит: pawn_id, client_last_name, item_type_name и pawn_summ.
select p.pawn_id, c.client_last_name, it.item_type_name, p.pawn_summ
from Pawn p, Client c, Item i, Item_type it
where p.pawn_client_id = c.client_id
  and p.pawn_item_id = i.item_id
  and i.item_type_id = it.item_type_id

-- Задача [п. 2.2, пример 1]: Вывести информацию по залоговым договорам (код клиента, код товара, дата оформления и сумма займа) для всех корректно связанных записей через INNER JOIN.
-- Выводит: pawn_client_id, pawn_item_id, pawn_sign_date и pawn_summ для связанных записей.
select p.pawn_client_id, p.pawn_item_id, p.pawn_sign_date, p.pawn_summ
from Pawn p
inner join Client c on p.pawn_client_id = c.client_id
inner join Item   i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id

-- Задача [п. 2.2, пример 2]: Вывести перечень товаров, проданных с витрины, с указанием их вида, цены продажи и даты продажи.
-- Выводит: item_id, item_type_name, item_sale_price и item_sale_date изделий со статусом 'продано_с_витрины'.
select i.item_id, it.item_type_name, i.item_sale_price, i.item_sale_date
from Item i
inner join Item_type it on i.item_type_id = it.item_type_id
where i.item_status = 'продано_с_витрины'

-- Задача [п. 2.3, пример 1]: Вывести список всех клиентов ломбарда и их залоговых билетов (номера договоров и суммы), включая клиентов, у которых пока нет ни одного залога.
-- Выводит: client_last_name, pawn_id и pawn_summ; для клиентов без залогов pawn_id и pawn_summ будут NULL.
select 
	c.client_last_name, 
	p.pawn_id, 
	p.pawn_summ
from Client c
left join Pawn p on c.client_id = p.pawn_client_id

-- Задача [п. 2.4, пример 1]: Вывести список всех залоговых билетов с указанием суммы и фамилии клиента, оформившего залог (через правое соединение).
-- Выводит: pawn_id, pawn_summ и client_last_name для каждой залоговой операции.
select 
	p.pawn_id, 
	p.pawn_summ, 
	c.client_last_name
from Client c
right join Pawn p on c.client_id = p.pawn_client_id 

-- Задача [п. 2.5, пример 1]: Подсчитать для каждого клиента, имеющего залоги, общее количество залоговых билетов и общую сумму выданных под залог средств.
-- Выводит: client_last_name, client_first_name, total_pawns и total_summ по каждому клиенту.
select 
	c.client_last_name, 
	c.client_first_name, 
	count(p.pawn_id) as total_pawns, 
	sum(p.pawn_summ) as total_summ
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
group by c.client_last_name, c.client_first_name 

-- Задача [п. 2.5, пример 2]: Рассчитать среднюю сумму займа по каждому виду заложенных товаров.
-- Выводит: item_type_name и avg_pawn_summ — среднюю сумму залога по каждому виду изделия.
select 
	it.item_type_name, 
	avg(p.pawn_summ) as avg_pawn_summ
from Pawn p
inner join Item i on p.pawn_item_id = i.item_id
inner join Item_type it on i.item_type_id = it.item_type_id
group by it.item_type_name

-- Задача [п. 2.6, пример 1]: Выявить клиентов, которые оформили более двух залоговых билетов, и вывести их фамилии вместе с количеством залогов.
-- Выводит: client_last_name и total_pawns для клиентов, у которых количество залогов строго больше 2.
select 
	c.client_last_name, 
	count(p.pawn_id) as total_pawns
from Client c
inner join Pawn p on c.client_id = p.pawn_client_id
group by c.client_last_name
having count(p.pawn_id) > 2

-- Задача [п. 2.7, пример 1]: Найти фамилии клиентов, которые хотя бы раз сдавали в залог товар вида «кольцо».
-- Выводит: client_last_name клиентов, которые сдавали в залог изделия вида 'кольцо' (вложенный запрос с IN).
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

-- Задача [п. 3.1, представление 1]: Создать представление view_pawn_details для просмотра сводной карточки залога: номер билета, дата оформления, сумма займа, фамилия и имя клиента, вид товара и статус товара.
-- Выводит: статус создания представления view_pawn_details; при выборке — pawn_id, pawn_sign_date, pawn_summ, client_last_name, client_first_name, item_type_name, item_status.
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

-- Задача [п. 3.1, представление 2]: Создать представление client_pawns_statistic со статистикой по каждому клиенту (включая тех, у кого нет залогов): количество залогов и суммарный объём займов.
-- Выводит: статус создания представления client_pawns_statistic; при выборке — client_id, client_last_name, client_first_name, cnt, summ.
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

-- Задача [п. 3.2, пример 1]: Найти клиентов, у которых суммарный объём залогов превышает средний суммарный объём залогов по клиентам.
-- Выводит: client_last_name и ct.summ для клиентов, у которых суммарная сумма залогов выше средней по клиентам.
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

-- Задача [п. 4.1, пример 1]: Проранжировать все залоговые билеты по убыванию суммы займа, присвоив каждому билету сквозной порядковый номер.
-- Выводит: pawn_id, pawn_summ и row_num — порядковый номер по убыванию суммы залога (ROW_NUMBER без PARTITION BY).
select pawn_id, pawn_summ,
	row_number() over (order by pawn_summ desc) as row_num
from Pawn

-- Задача [п. 4.1, пример 2]: Внутри каждого статуса товара проранжировать товары по убыванию процента износа.
-- Выводит: item_id, item_status, item_percent_wear и rank_by_status — ранг по убыванию износа внутри каждого item_status (RANK с PARTITION BY).
select item_id, item_status, item_percent_wear,
       rank() over (partition by item_status order by item_percent_wear desc) as rank_by_status
from Item

-- 5 задание

-- Задача [п. 5.1, пример 1]: Сформировать единый отсортированный по алфавиту список всех уникальных наименований из справочников видов/компонентов и материалов.
-- Выводит: единый столбец itn с уникальными названиями видов изделий и материалов, отсортированный по возрастанию.
select 
	item_type_name as itn
from Item_type
union
select materials_name as mn
from Materials
order by itn asc

-- Задача [п. 5.1, пример 2]: Найти коды видов/компонентов из справочника Item_type, по которым в таблице Item пока не числится ни одного товара.
-- Выводит: item_type_id видов изделий из Item_type, которые не встречаются в таблице Item (EXCEPT).
select item_type_id
from Item_type
except
select item_type_id 
from Item

-- 6 задание

-- Задача [п. 6.1]: Сформировать сводку по количеству товаров в статусах «принято» и «на_продаже» в разрезе конструкции товара (простой/составной) и представить ненулевые значения в виде плоского списка.
-- Дополнительно UNION ALL разворачивает результат в плоский список, что является аналогом UNPIVOT.
-- Выводит: item_kind, status_name и count_items для статусов 'принято' и 'на_продаже', где count_items > 0.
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

-- Задача [Часть 2, п. a]: Вывести список товаров, которые сейчас находятся в продаже на витрине (на_продаже), с указанием кода и вида товара.
-- Выводит: item_id и item_type_name товаров со статусом 'на_продаже'.
select 
	i.item_id,
	it.item_type_name
from Item i
inner join Item_type it on i.item_type_id = it.item_type_id
where i.item_status = 'на_продаже'

-- 2 задание

-- Задача [Часть 2, п. b]: Вывести список товаров, принятых в залог и ещё не выкупленных, сгруппировав их по дате оформления залога и виду товара с указанием количества таких товаров.
-- Выводит: pawn_sign_date, item_type_name и count — количество принятых в залог и ещё не выкупленных изделий по дате и виду товара.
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

-- Задача [Часть 2, п. c]: Рассчитать доход ломбарда от комиссионных по договорам, оформленным с начала текущего года, с разбивкой по видам товаров.
-- Выводит: item_type_name и сумму комиссионных по договорам с начала текущего года.
select
    it.item_type_name,
    case
        when sum(p.pawn_summ * (p.pawn_comis / 100.0)) is null then 0
        else sum(p.pawn_summ * (p.pawn_comis / 100.0))
    end as commission_sum
from item_type it
left join item i on i.item_type_id = it.item_type_id
left join pawn p on p.pawn_item_id = i.item_id
    and p.pawn_redemption_date is not null
    and p.pawn_redemption_date >= date_trunc('year', current_date)
group by it.item_type_id, it.item_type_name
order by it.item_type_name;

-- 4 задание

-- Задача [Часть 2, п. d]: Найти клиентов, у которых истёк срок выкупа залога, но товар до сих пор не выкуплен.
-- Выводит: client_last_name, client_first_name, pawn_id и pawn_end_date для просроченных и невыкупленных залогов.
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

-- Задача [Часть 2, п. e]: Найти добросовестных постоянных клиентов, которые оформили 2 и более залога и выкупили каждый из них.
-- Выводит: client_last_name, client_first_name, общее число залогов и число выкупленных залогов.
select
    c.client_last_name,
    c.client_first_name,
    count(p.pawn_id),
    count(p.pawn_redemption_date)
from Client c
join Pawn p on c.client_id = p.pawn_client_id
group by c.client_id, c.client_last_name, c.client_first_name
having count(p.pawn_id) >= 2 and count(*) filter (
    where p.pawn_redemption_date is null and p.pawn_end_date < current_date) = 0;

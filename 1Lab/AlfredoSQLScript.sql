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

UPDATE Item
   SET item_sale_price = 15000.00,
       item_sale_date  = DATE '2025-09-15'
 WHERE item_id = 7;

INSERT INTO Item_Materials (i_m_item_id, i_m_item_kind, i_m_materials_id, i_m_weight) VALUES
(1, 'простой', 1, 5.20),   -- кольцо: золото 585
(2, 'простой', 3, 3.10),   
(3, 'простой', 1, 12.50),  
(4, 'простой', 4, 8.70),   
(5, 'простой', 1, 2.40),   
(6, 'простой', 2, 4.90),   
(7, 'простой', 3, 3.00);   

INSERT INTO Components (components_item_id, components_item_kind, components_item_type_id) VALUES
(8,  'составной', 6),  
(8,  'составной', 7), 
(9,  'составной', 8), 
(9,  'составной', 9),  
(10, 'составной', 7),  
(10, 'составной', 9);  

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

UPDATE Item SET item_active_pawn_id = 1 WHERE item_id = 1;
UPDATE Item SET item_active_pawn_id = 2 WHERE item_id = 3;
UPDATE Item SET item_active_pawn_id = 5 WHERE item_id = 4;
UPDATE Item SET item_active_pawn_id = 7 WHERE item_id = 6;
UPDATE Item SET item_active_pawn_id = 8 WHERE item_id = 8;
UPDATE Item SET item_active_pawn_id = 9 WHERE item_id = 9;
UPDATE Item SET item_active_pawn_id = 10 WHERE item_id = 10;


-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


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




-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

-- 4 лабораторная
-- Хранимые процедуры
-- Задача [п. a]: Процедура без параметров, формирующая список товаров, которые не были выкуплены клиентами в сроки, описанные в договоре

create or replace procedure proc1()
language plpgsql
as $$
begin
    drop table if exists q;
    create temp table q (like item);

    insert into q
    select distinct i.*
    from Pawn p
    join Item i on i.item_id = p.pawn_item_id
    where p.pawn_redemption_date is null
      and current_date > p.pawn_end_date;
end;
$$;

call proc1();
select * from q;


-- Задача [п. b]: Процедура, на входе получающая ФИО клиента и формирующая список товаров, которые он когда-либо приносил закладывать в ломбард

create or replace procedure proc2(p_fio text)
language plpgsql
as $$
begin
    drop table if exists q;
    create temp table q (like item);

    insert into q
    select distinct i.*
    from Pawn p
    join Client c on c.client_id = p.pawn_client_id
    join Item i on i.item_id = p.pawn_item_id
    where (
        c.client_last_name || ' ' ||
        c.client_first_name || ' ' ||
        coalesce(c.client_middle_name, '')
    ) = p_fio;
end;
$$;

call proc2('Иванов Иван Иванович');
select * from q;


-- Задача [п. c]: Процедура, на входе получающая ФИО клиента, выходной параметр – общая сумма денег, которые он получил за все товары, заложенные им в ломбарде

create or replace procedure proc3(
    p_fio text,
    out total_sum numeric(12,2)
)
language plpgsql
as $$
begin
    select coalesce(sum(p.pawn_summ), 0)
    into total_sum
    from pawn p
    join client c on c.client_id = p.pawn_client_id
    where (
        c.client_last_name || ' ' ||
        c.client_first_name || ' ' ||
        coalesce(c.client_middle_name, '')
    ) = p_fio;
end;
$$;

call proc3('Иванов Иван Иванович', null);

-- Задача [п. d]: Процедура, вызывающая вложенную процедуру, которая находит самого «дорогого» клиента (с максимальной суммой денег, полученных им от ломбарда). Главная процедура выводит для этого клиента список товаров, которые он когда-либо приносил в залог, и сведения об их выкупе

create or replace procedure proc41(
    out top_client_id int
)
language plpgsql
as $$
begin
    select p.pawn_client_id
    into top_client_id
    from Pawn p
    group by p.pawn_client_id
    order by coalesce(sum(p.pawn_summ), 0) desc
    limit 1;
end;
$$;

create or replace procedure proc42()
language plpgsql
as $$
declare
    v_top_id int;
    cur_pawns cursor (p_client_id int) for
        select
            i.item_id,
            it.item_type_name,
            i.item_status,
            p.pawn_id,
            p.pawn_summ,
            p.pawn_end_date,
            p.pawn_redemption_date
        from Pawn p
        join Item i on i.item_id = p.pawn_item_id
        join Item_type it on it.item_type_id = i.item_type_id
        where p.pawn_client_id = p_client_id
        order by p.pawn_id;
    rec record;
    v_redemption_info text;
begin
    call proc41(v_top_id);

    drop table if exists q;
    create temp table q (
        item_id int,
        item_type_name text,
        item_status item_status_type,
        pawn_id int,
        pawn_summ numeric(12,2),
        pawn_end_date date,
        pawn_redemption_date date,
        redemption_info text
    );

    if v_top_id is null then
        return;
    end if;

    for rec in cur_pawns(v_top_id) loop
        if rec.pawn_redemption_date is null then
            if current_date > rec.pawn_end_date then
                v_redemption_info := 'не выкуплен (просрочен)';
            else
                v_redemption_info := 'не выкуплен (срок не истёк)';
            end if;
        else
            v_redemption_info := 'выкуплен';
        end if;

        insert into q values (
            rec.item_id,
            rec.item_type_name,
            rec.item_status,
            rec.pawn_id,
            rec.pawn_summ,
            rec.pawn_end_date,
            rec.pawn_redemption_date,
            v_redemption_info
        );
    end loop;
end;
$$;

call proc42();
select * from q;


--Пользовательские функции
-- Задача [п. a]: Скалярная функция, подсчитывающая количество товаров, которые д.б. выставлены на продажу (не выкуплены в срок)

create or replace function func1()
returns int
language plpgsql
as $$
declare
    v_count int;
begin
    select count(distinct p.pawn_item_id)
    into v_count
    from Pawn p
    where p.pawn_redemption_date is null
      and current_date > p.pawn_end_date;

    return coalesce(v_count, 0);
end;
$$;

select func1();

-- Задача [п. b]: Inline-функция, возвращающая список клиентов, которые не всегда выкупали свои товары

create or replace function func2()
returns table (
    client_id int,
    client_last_name text,
    client_first_name text,
    client_middle_name text
)
language sql
as $$
    select distinct
        c.client_id,
        c.client_last_name,
        c.client_first_name,
        c.client_middle_name
    from Client c
    join Pawn p on p.pawn_client_id = c.client_id
    where p.pawn_redemption_date is null
       or p.pawn_redemption_date > p.pawn_end_date;
$$;

select func2();

-- Задача [п. c]: Multi-statement-функция, выдающая список товаров, состоящих из 2-х и более материалов, и ФИО их владельца

INSERT INTO Item (item_type_id, item_percent_wear, item_status, item_kind) VALUES
(5, 10, 'принято',    'составной'), -- 11: подвеска с 2 частями
(1, 5,  'на_продаже', 'составной');

INSERT INTO Components (components_item_id, components_item_kind, components_item_type_id) VALUES
(11, 'составной', 6),  -- часть 1 для товара 11: Кулон
(11, 'составной', 7),  -- часть 2 для товара 11: Замок
(12, 'составной', 7),  -- часть 1 для товара 12: Замок
(12, 'составной', 9),  -- часть 2 для товара 12: Сапфир
(12, 'составной', 10); -- часть 3 для товара 12: Рубин

INSERT INTO Pawn (pawn_client_id, pawn_item_id, pawn_sign_date, pawn_summ, pawn_comis, pawn_end_date, pawn_redemption_date) VALUES
(8,  11, DATE '2025-08-12', 32000.00, 14, DATE '2025-11-12', NULL),
(9,  12, DATE '2025-08-20', 60000.00, 11, DATE '2025-11-20', NULL);
 
UPDATE Item SET item_active_pawn_id = 11 WHERE item_id = 11;
UPDATE Item SET item_active_pawn_id = 12 WHERE item_id = 12;


INSERT INTO Components_Materials (c_m_components_id, c_m_materials_id, c_m_components_weight) VALUES
(7,  1,  4.50),  -- товар 11, часть 1 (Кулон): Золото 585, 4.50 г
(8,  3,  1.80),  -- товар 11, часть 2 (Замок): Серебро 925, 1.80 г
(9,  3,  2.10),  -- товар 12, часть 1 (Замок): Серебро 925, 2.10 г
(10, 9,  0.65),  -- товар 12, часть 2 (Сапфир): Сапфир, 0.65 г
(11, 10, 0.40)   -- товар 12, часть 3 (Рубин): Рубин, 0.40 г
ON CONFLICT (c_m_components_id, c_m_materials_id)
DO UPDATE SET c_m_components_weight = EXCLUDED.c_m_components_weight;


create or replace function func3()
returns table (
    out_item_id int,
    out_materials_count bigint,
    out_owner_fio text
)
language plpgsql
as $$
declare
    cur_items cursor for
        select
            m.item_id,
            count(distinct m.mat_id) as mat_count
        from (
            select im.i_m_item_id as item_id, im.i_m_materials_id as mat_id
            from Item_materials im
            where im.i_m_materials_id is not null

            union all

            select comp.components_item_id as item_id, cm.c_m_materials_id as mat_id
            from Components comp
            join components_materials cm on cm.c_m_components_id = comp.components_id
            where cm.c_m_materials_id is not null
        ) m
        group by m.item_id
        having count(distinct m.mat_id) >= 3
        order by m.item_id;

    rec record;
    v_owner_fio text;
begin
    for rec in cur_items loop
        select concat_ws(' ', c.client_last_name, c.client_first_name, c.client_middle_name)
        into v_owner_fio
        from Pawn p
        join Client c on c.client_id = p.pawn_client_id
        where p.pawn_item_id = rec.item_id
        order by p.pawn_id desc
        limit 1;

        out_item_id := rec.item_id;
        out_materials_count := rec.mat_count;
        out_owner_fio := v_owner_fio;

        return next;
    end loop;
end;
$$;

select * from func3();


--Триггеры
-- Задача [п. a]: Триггер любого типа на добавление товара – если процент износа > 50, то товар не добавляется, выдается соотв. сообщение

create function trg1()
returns trigger
language plpgsql
as $$
begin
    if coalesce(new.item_percent_wear, 0) > 50 then
        raise exception 'Товар не добавлен: процент износа (%) превышает допустимые 50%%', new.item_percent_wear;
    end if;
    return new;
end;
$$;


drop trigger if exists trg_item_wear on Item;

create trigger trg_item_wear
before insert on Item
for each row
execute function trg1();

-- запрет 
INSERT INTO Item (item_type_id, item_percent_wear, item_status, item_kind)
VALUES (1, 60, 'принято', 'простой');

-- нормально 
INSERT INTO Item (item_type_id, item_percent_wear, item_status, item_kind)
VALUES (1, 20, 'принято', 'простой');

delete from item
where item_type_id = 1
  and item_percent_wear = 20
  and item_status = 'принято'
  and item_kind = 'простой';

  
-- Задача [п. b]: Последующий триггер на изменение признака выкупа товара – если срок выкупа истек, то признак выкупа может поменяться только на значение «не выкуплен», если нет, то признак выкупа может поменяться только на значение «выкуплен»

create or replace function trg2()
returns trigger
language plpgsql
as $$
declare
    v_end_date date;
begin
    if new.item_status is distinct from old.item_status then
        select pawn_end_date
        into v_end_date
        from Pawn
        where pawn_item_id = new.item_id
        order by pawn_id desc
        limit 1;

        if v_end_date is not null then
            if current_date > v_end_date then
                new.item_status := 'на_продаже';
            else
                new.item_status := 'выкуплено';
            end if;
        end if;
    end if;

    return new;
end;
$$;


create or replace trigger trg_item_status
before update of item_status on Item
for each row
execute function trg2();


update item
set item_status = 'продано_с_витрины' 
where item_id = 1;

select item_id, item_status
from item
where item_id = 1;

select * from pawn where pawn_item_id = 1 order by pawn_id desc limit 1;

-- Задача [п. c]: Замещающий триггер на операцию удаления владельца товара – если у него по всем договорам товары выкуплены, то удаляем  владельца и все его договора, если нет – ничего не удаляем, выводим сообщение 

create or replace view v_Client as
select * from Client;

create or replace function trg3()
returns trigger
language plpgsql
as $$
begin
    if not exists (
        select 1
        from Pawn
        where pawn_client_id = old.client_id
          and pawn_redemption_date is null
    ) then
        delete from Pawn where pawn_client_id = old.client_id;
        delete from Client where client_id = old.client_id;
    else
        raise notice 'Клиент % не удалён: не по всем договорам товары выкуплены.', old.client_id;
    end if;

    return null;
end;
$$;

drop trigger if exists trg_v_client_delete on v_Client;

create trigger trg_v_client_delete
instead of delete on v_Client
for each row
execute function trg3();

delete from v_Client
where client_id = 1;

select * from Client where client_id = 1;
select * from Pawn where pawn_client_id = 1;


-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

--исправление
-- 4 лабораторная
-- Хранимые процедуры
-- Задача [п. c]: Процедура, на входе получающая ФИО клиента, выходной параметр – общая сумма денег, которые он получил за все товары, заложенные им в ломбарде

create or replace procedure proc3(
    in  p_fio     text,           
    out total_sum numeric(12,2)   
)
language plpgsql
as $$
begin
    select coalesce(sum(p.pawn_summ), 0)
    into total_sum
    from pawn p
    join client c on c.client_id = p.pawn_client_id
    where (
        c.client_last_name || ' ' ||
        c.client_first_name || ' ' ||
        coalesce(c.client_middle_name, '')
    ) = p_fio;
end;
$$;
do $$
declare
    v_fio   text := 'Иванов Иван Иванович';
    v_total numeric(12,2);
begin
    call proc3(v_fio, v_total);
    raise notice 'Клиент: %, всего получено: % руб.', v_fio, v_total;
end;
$$;

call proc3('Иванов Иван Иванович', null);

--Пользовательские функции
-- Задача [п. a]: Скалярная функция, подсчитывающая количество товаров, которые д.б. выставлены на продажу (не выкуплены в срок)

create or replace function func1()
returns int
language plpgsql
as $$
declare
    v_count int;
begin
    select count(distinct p.pawn_item_id)
    into v_count
    from Pawn p inner join Item i on p.pawn_item_id = i.item_id
    where p.pawn_redemption_date is null
      and current_date > p.pawn_end_date
      and i.item_status not in ('на_продаже', 'продано_с_витрины');  -- товар ещё не был на продаже

    return coalesce(v_count, 0);
end;
$$;

select func1();

-- Задача [п. b]: Последующий триггер на изменение признака выкупа товара – если срок выкупа истек, то признак выкупа может поменяться только на значение «не выкуплен», если нет, то признак выкупа может поменяться только на значение «выкуплен»

create or replace function trg2()
returns trigger
language plpgsql
as $$
declare
    v_end_date date;
begin
    -- срок выкупа берём из последнего договора на этот товар
    select pawn_end_date
    into v_end_date
    from Pawn
    where pawn_item_id = new.item_id
    order by pawn_id desc
    limit 1;

    -- срок истёк: поставить «выкуплен» нельзя
    if current_date > v_end_date and new.item_status = 'выкуплено' then
        raise exception 'Срок выкупа товара % истёк %: признак выкупа может поменяться только на «не выкуплен»',
            new.item_id, v_end_date;
    end if;

    -- срок не истёк: можно поставить только «выкуплен»
    if current_date <= v_end_date and new.item_status <> 'выкуплено' then
        raise exception 'Срок выкупа товара % истекает только %: признак выкупа может поменяться только на «выкуплен»',
            new.item_id, v_end_date;
    end if;

    return null;  -- последующий (AFTER) триггер: возвращаемое значение не используется
end;
$$;


drop trigger if exists trg_item_status on Item;

create trigger trg_item_status
after update of item_status on Item
for each row
when (old.item_status is distinct from new.item_status)
execute function trg2();


-- проверка 1: срок у товара 11 истёк, ставим «выкуплено» - нельзя
do $$
begin
    update Item set item_status = 'выкуплено' where item_id = 11;
exception when others then
    raise notice 'Проверка 1: %', sqlerrm;
end;
$$;

-- проверка 2: срок истёк, ставим «на_продаже» (не выкуплен) - можно
do $$
declare
    v_status item_status_type;
begin
    update Item set item_status = 'на_продаже' where item_id = 11
    returning item_status into v_status;

    raise exception 'статус изменён на «%»', v_status;
exception when others then
    raise notice 'Проверка 2: %', sqlerrm;
end;
$$;

-- проверка 3: продлеваем срок договора, ставим «выкуплено» - можно
do $$
declare
    v_status item_status_type;
begin
    update Pawn set pawn_end_date = current_date + 30 where pawn_item_id = 11;
    update Item set item_status = 'выкуплено' where item_id = 11
    returning item_status into v_status;

    raise exception 'статус изменён на «%»', v_status;
exception when others then
    raise notice 'Проверка 3: %', sqlerrm;
end;
$$;

-- проверка 4: срок не истёк, ставим «на_продаже» - нельзя
do $$
begin
    update Pawn set pawn_end_date = current_date + 30 where pawn_item_id = 11;
    update Item set item_status = 'на_продаже' where item_id = 11;
exception when others then
    raise notice 'Проверка 4: %', sqlerrm;
end;
$$;



-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++




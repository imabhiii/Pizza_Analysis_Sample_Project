create database pizza_sales;

use pizza_sales;
 create table orders(
	order_id int primary key,
    date text,
    time text
 )
 
 select * from orders;
 select * from pizza_types;
 select * from pizzas;
 
 create table order_details(
	order_details int primary key,
    order_id int,
    pizza_id text,
    quantity int
 );
 
 select * from order_details;
 
 create view pizza_details as
 select p.pizza_id, p.pizza_type_id, pt.category, p.size, p.price, pt.ingredients
 from pizzas p
 join pizza_types pt
 on pt.pizza_type_id = p.pizza_type_id;

CREATE OR REPLACE VIEW pizza_details AS
SELECT 
    p.pizza_id, 
    p.pizza_type_id, 
    pt.name AS pizza_name,      
    pt.category, 
    p.size, 
    p.price, 
    pt.ingredients
FROM pizzas p
JOIN pizza_types pt ON pt.pizza_type_id = p.pizza_type_id;

 DESCRIBE pizzas;

 select * from pizza_details;
 
 alter table orders
 modify date date;
 
alter table orders
modify time time;


select round(sum(od.quantity * p.price)) as total_revenue
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id;

select sum(od.quantity) as pizza_sold
from order_details od;

select count(distinct(order_id)) as total_orders
from order_details;

select sum(od.quantity * p.price)/ count(distinct(od.order_id)) as avg_order_value
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id;
 
select round(sum(od.quantity)/ count(distinct(od.order_id)),0) as avg_no_pizza_per_order
from order_details od;


select p.category, sum(od.quantity * p.price) as total_revenue, count(distinct(od.order_id)) as total_orders
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id
group by p.category;

select p.size, sum(od.quantity * p.price) as total_revenue, count(distinct(od.order_id)) as total_orders
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id
group by p.size;


select
	case
		when hour(o.time) between 9 and 12 then 'Late Morning'
        when hour(o.time) between 12 and 15 then 'Afternoon'
        when hour(o.time) between 15 and 18 then 'Mid-Afternoon'
        when hour(o.time) between 18 and 21 then 'Dinner'
        when hour(o.time) between 21 and 23 then 'Late Night'
        else 'others'
        end as meal_time, count(distinct(od.order_id)) as total_orders
from order_details od
join orders o on o.order_id = od.order_id
group by meal_time
order by total_orders desc;


select dayname(o.date) as day_name, count(distinct(od.order_id)) as total_orders
from order_details od
join orders o on o.order_id = od.order_id
group by dayname(o.date)
order by total_orders desc;

select monthname(o.date) as day_name, count(distinct(od.order_id)) as total_orders
from order_details od
join orders o on o.order_id = od.order_id
group by monthname(o.date)
order by total_orders desc;

select p.pizza_name, count(distinct(od.order_id)) as count_pizzas
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id
group by p.pizza_name
order by count_pizzas desc
limit 1;


select p.pizza_name, sum(od.quantity * p.price) as total_revenue
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id
group by p.pizza_name
order by total_revenue desc
limit 5;

select p.pizza_name, sum(od.quantity) as pizzas_sold
from order_details od
join pizza_details p
on od.pizza_id = p.pizza_id
group by p.pizza_name
order by pizzas_sold desc
limit 5;

select pizza_name, price
from pizza_details
order by price desc
limit 3;

create temporary table numbers as(
	select 1 as n union all
    select 2 union all select 3 union all select 4 union all
    select 5 union all select 6 union all select 7 union all
    select 8 union all select 9 union all select 10
);

select ingredient, count(ingredient) as ingredient_count
from(
		select substring_index(substring_index(ingredients, ',', n), ',',-1) as ingredient
        from order_details
        join pizza_details on pizza_details.pizza_id = order_details.pizza_id
        join numbers on char_length(ingredients) - char_length(replace(ingredients, ',', '')) >= n-1
        ) as subquery
 group by ingredient
 order by ingredient_count desc;


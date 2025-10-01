create schema onlineBookStore;
use onlineBookStore;
#1
create table publisher(
p_id int auto_increment primary key ,
name varchar(120) not null,
address varchar(120),
phone varchar(20),
email varchar(200),
created_at datetime default current_timestamp,
unique(name)
);

#2
create table authors (
aut_id int auto_increment  primary key,
f_name varchar(100),
l_name varchar(100),
nationality varchar(25),
biography text,
unique(f_name,l_name)
);

create table category(
cat_id int primary key auto_increment,
cat_name varchar(100) not null,
parent_cat_id int default null,
constraint fk_category_parent foreign key(parent_cat_id) references category(cat_id)
on delete set null
);
create table Books (
b_id int primary key auto_increment,
title varchar(100) not null,
isbn varchar(20) not null  ,
price decimal(10,2) not null,
publication_date date,
p_id int,
foreign key(p_id) references publisher(p_id),
aut_id int,
foreign key(aut_id) references authors(aut_id),
cat_id int,
foreign key (cat_id) references category(cat_id),
qty_available int,
publication_year date,
description varchar(300)
);
alter table Books add unique(isbn);
 #5
 create table book_author(
 b_id int not null,
 aut_id int not null,
 aut_ord int default 1,
 primary key(b_id, aut_id),
 foreign key(b_id) references Books (b_id) ,
 foreign key(aut_id) references authors(aut_id)
 );
 create table warehouses (
  ware_id int auto_increment primary key ,
  name varchar(125) not null,
  city varchar(35),
  country varchar(45),
  unique(name, city)
) ;
alter table warehouses 
add b_id int not null;
alter table warehouses
add constraint foreign key(b_id) references Books (b_id);


 create table customers (
  cust_id int auto_increment primary key,
  email varchar(125) not null,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  phone varchar(20),
  created_at datetime default current_timestamp,
  unique (email)
) ;
create table  addresses (
  address_id int auto_increment primary key,
  cust_id int not null,
  add_line1 varchar(55) not null,
  add_line2 varchar(55),
  city varchar(35)not null,
  state varchar(125) not null,
  postal_code varchar(45) not null,
  country varchar(125) not null,
  is_primary boolean default false,
  constraint fk_addr_customers foreign key (cust_id) references customers(cust_id) on delete cascade
) ;

create table orders(
order_id int primary key auto_increment,
cust_id int not null,
constraint fk_ord_customers foreign  key(cust_id) references customers(cust_id),
orderdate datetime,
totalamount decimal(10,2) not null,
status enum('Pending','Shipped','Delivered','Cancelled') default 'Pending'
);
create table order_items (
  o_item_id int auto_increment primary key ,
  order_id int not null,
  b_id int not null,
  qty int not null default 1,
  unit_price decimal(10,2) not null,
  discount decimal(10,2) default 0.00,
  constraint fk_oi_order foreign key (order_id) references orders(order_id) on delete cascade,
  constraint fk_oi_book foreign key (b_id) references Books(b_id) on delete restrict
) ;
create table payments (
  pay_id int auto_increment primary key,
  order_id int not null,
  pay_date datetime not null default current_timestamp,
  amount decimal(12,2) not null,
  method enum('card','bank_transfer') not null,
  status enum('initiated','completed','failed','refunded') not null default 'initiated',
  trans_ref varchar(125),
  constraint fk_pay_order foreign key (order_id) references orders(order_id) on delete cascade
) ;
create table reviews (
  rev_id int auto_increment primary key ,
  b_id int not null,
  cust_id int not null,
  rating tinyint not null check (rating between 1 and 5),
  rev_text text,
  rev_date datetime default current_timestamp,
  constraint fk_rev_book foreign key (b_id) references Books(b_id) on delete cascade,
  constraint fk_rev_customer foreign key (cust_id) references customers(cust_id) on delete cascade
) ;

# now insert the data  into the schema 
insert into publisher (name, address, phone, email) values
('love of the life', 'france', '+24 47384834775', 'loveoflife@.com'),
('the wall of art', 'berlin, germany', '+49-754823423', 'wallaertberlin@.com'),
('mafiya', 'CA, USA', '+1-673873674367', 'mafiya@.com');


insert into authors (f_name, l_name, nationality, biography) values
('sigrace', 'ramjan', 'nepali', 'Author of sumar love'),
('subin', 'bhattarai', 'nepali', 'Author of saya '),
('yonjan', 'hodda', 'Israeli', 'Author of Homo Deus');

insert into category (cat_name, parent_cat_id) values
('Fiction', null),
('Non-Fiction', null),
('Fantasy', 1),
('History', 2),
('Technology', 2);

insert into Books (title, isbn, price, publication_date, p_id, aut_id, cat_id, qty_available, publication_year, description) VALUES
('1984', '11111111222', 15.99, '1980-06-08', 1, 1, 1, 150, '1949-01-01', 'fiction novel'),
('Harry Potter ', '22222333333444', 49.99, '1997-06-26', 2, 2, 3, 500, '1997-01-01', 'Fantasy novel'),
('Humankind', '96757757575757', 21.00, '2011-01-01', 3, 3, 4, 150, '2011-01-01', ' humankind');
insert into book_author (b_id, aut_id, aut_ord) values
(1, 1, 1),  
(2, 2, 1),  
(3, 3, 1);  
insert into warehouses (name, city, country) values
('berlin Warehouse', 'berlin', 'germany'),
('uk house', 'london', 'uk');

insert into customers (email, first_name, last_name, phone) values
('ram.shrestha@example.np', 'Ram', 'Shrestha', '+977-1-5551111'),
('sita.ghimire@example.np', 'Sita', 'Ghimire', '+977-1-5552222'),
('arjun.karki@example.np', 'Arjun', 'Karki', '+977-1-5553333'),
('priya.magars@example.np', 'Priya', 'Magar', '+977-1-5554444'),
('sanjay.gurung@example.np', 'Sanjay', 'Gurung', '+977-1-5555555');

insert into  addresses (cust_id, add_line1, city, state, postal_code, country, is_primary) values
(1, '123 Main St', 'New York', 'NY', '10001', 'USA', true),
(2, '45 Queen St', 'London', 'England', 'SW1A 1AA', 'UK', true);

insert into orders (cust_id, orderdate, totalamount, status) values
(1, now(), 38.49, 'Pending'),
(2, now(), 25.50, 'Shipped');

insert into order_items (order_id, b_id, qty, unit_price) values
(1, 1, 1, 12.99),  -- Alice ordered 1984
(1, 3, 1, 18.00),  -- Alice also ordered Sapiens
(2, 2, 1, 25.50);  -- Bob ordered Harry Potter

insert into payments (order_id, amount, method, status, trans_ref) values 
(1, 38.49, 'card', 'completed', 'TXN12345'),
(2, 25.50, 'bank_transfer', 'completed', 'TXN67890');


insert into reviews (b_id, cust_id, rating, rev_text) values
(1, 1, 5, 'A  masterpiece.'),
(2, 2, 4, 'Magical .'),
(3, 1, 5, 'Fascinating insights into human history.');



#monthly sales summary

SELECT 
    CONCAT(YEAR(first_day), ' - ', DATE_FORMAT(first_day, '%M')) AS sales_month,
    SUM(totalamount) AS total_sales,
    COUNT(order_id) AS total_orders
FROM (
    SELECT 
        MIN(orderdate) AS first_day,
        SUM(totalamount) AS totalamount,
        COUNT(order_id) AS order_id
    FROM orders
    WHERE status IN ('shipped', 'delivered')
    GROUP BY YEAR(orderdate), MONTH(orderdate)
) AS sub
GROUP BY first_day
ORDER BY first_day
LIMIT 0, 1000;

#alternative 

SELECT 
    DATE_FORMAT(MIN(orderdate), '%Y - %M') AS sales_month,
    SUM(totalamount) AS total_sales,
    COUNT(order_id) AS total_orders
FROM orders
WHERE status IN ('shipped', 'delivered')
GROUP BY YEAR(orderdate), MONTH(orderdate)
ORDER BY YEAR(MIN(orderdate)), MONTH(MIN(orderdate))
LIMIT 0, 1000;

#five advance queries in sql assignments
#top 10 selling books in the  year
#1
select b.b_id,
 b.title , 
 b.isbn,
sum(oi.qty) as units_sold ,
sum(oi.qty * oi.unit_price - oi.discount) as revenue 
from order_items oi 
join orders o on oi.order_id = o.order_id 
join books b on oi.b_id =b.b_id
where o.orderdate >= date_sub(curdate(),interval 12 month) 
	and o.status in('paid', 'shipped', 'delivered')
group by b.b_id, b.title, b.isbn 
order by units_sold desc, revenue desc 
limit 10;
describe orders;

#customers  with low average review rating but high spend

select 
c.cust_id,
concat(c.first_name, ' ' , c.last_name ) as customer_name, 
coalesce(avg(r.rating ), null)as avg_rating,
sum(o.totalamount) as total_spent,
case 
when coalesce(avg(r.rating), 0) >= 4 then 'satisfied'
when coalesce(avg(r.rating), 0) >= 3 then 'neutral'
	else 'dissatisfied'
end as sentiment 
from customers c 
left join orders o on c.cust_id = o.cust_id
left join reviews r on c.cust_id = r.cust_id
where o.orderdate >= date_sub(curdate(), interval 24 month)
group by c.cust_id 
having total_spent > 100.00 and (avg_rating is null or avg_rating <3)
order by total_spent desc; 


select * from customers;

#ranking best sales books in each category 

 select 
 c.cat_name as category ,
 b.title as book_title,
 b.price,
 rank() over (partition by c.cat_name order by b.price desc) as rank_in_category
 from books b 
 join category c on b.cat_id = c.cat_id
 order by category, rank_in_category;


 
describe books;
select * from books ;

# top 10  selling books in the past year
 
select b.b_id,
b.title,
b.isbn,
sum(oi.qty) as units_sold,
sum(oi.qty * oi.unit_price - oi.discount) as revenue
from order_items oi
join orders o on oi.order_id = o.order_id
join books b on oi.b_id = b.b_id
where o.orderdate >= date_sub(curdate(), interval 12 month)
	and o.status in('shipped' , ' Delivered')
group by b.b_id, b.title, b.isbn 
order by units_sold desc, revenue desc
limit 10;

#Ranking of Books by price within  each category 

select
    c.cat_name as category,
    b.title as book_title,
    b.price,
    rank() over (partition by c.cat_name order by b.price desc) as rank_in_category
from books b
join category c on b.cat_id = c.cat_id
order by category, rank_in_category;

# monthly sales trend with month-over-month change (window function)

select  
    date_format(orderdate, '%Y-%m') as sales_month,
    sum(totalamount) as total_sales,
    lag(SUM(totalamount)) over (order by DATE_FORMAT(orderdate, '%Y-%m')) as prev_month_sales,
    (sum(totalamount) - lag(SUM(totalamount)) over (order by date_format(orderdate, '%Y-%m'))) as mon_change
from orders
where status in  ('Shipped','Delivered')
group by  date_format(orderdate, '%Y-%m')
order by sales_month;

# Top Authors by total revenue 

select 
    a.aut_id,
    CONCAT(a.f_name, ' ', a.l_name) AS author_name,
    SUM(oi.qty * oi.unit_price - oi.discount) AS total_revenue
from authors a
join book_author ba on a.aut_id = ba.aut_id
join books b on ba.b_id = b.b_id
join order_items oi on b.b_id = oi.b_id
join orders o on oi.order_id = o.order_id
where o.status in ('Shipped','Delivered')
group by a.aut_id, author_name
order by total_revenue desc
limit 10;


# Identify a slow/inefficient query
select 
    b.b_id,
    b.title, 
    b.isbn,
    sum(oi.qty) as units_sold,
    sum(oi.qty * oi.unit_price - oi.discount) as revenue
from order_items oi
join orders o on oi.order_id = o.order_id
join books b on oi.b_id = b.b_id
where o.orderdate >= date_sub(curdate(), interval 12 month)
  and o.status in('Shipped','Delivered')
group by  b.b_id, b.title, b.isbn
order by units_sold desc, revenue desc
limit 10;

# optimization strategy 1: Adding Indexes

create index idx_orders_date_status on orders(orderdate, status);


create index  idx_order_items_order on order_items(order_id);
create index idx_order_items_book on order_items(b_id);

# optimization Strategy: query rewrite 

select 
    b.b_id,
    b.title, 
    b.isbn,
    agg.units_sold,
    agg.revenue
from books b
join (
    select 
        oi.b_id,
        sum(oi.qty) as units_sold,
        sum(oi.qty * oi.unit_price - oi.discount) as revenue
    from order_items oi
    join orders o on oi.order_id = o.order_id
    where o.orderdate >= date_sub(curdate(), interval 12 month)
      and o.status in ('Shipped','Delivered')
    group by  oi.b_id
) agg on b.b_id = agg.b_id
order by agg.units_sold desc, agg.revenue desc
limit 10;




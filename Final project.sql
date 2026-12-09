Create database project;
use project;
select * from retail;

select sale_date, date_format(str_to_date(sale_date, '%d-%m-%Y'),'%Y-%m-%d') As date_format from retail;
set sql_safe_updates=0;
update retail set sale_date = str_to_date(sale_date, '%d-%m-%Y');
set sql_safe_updates=1;


-------------------------------------------------------------------------------
3. Retrieve all sales where payment_method = 'UPI';

select*from retail where payment_method= 'upi';
-----------------------------------------------------------------------------
4.Display sales done in Chennai location.; 

select*from retail where store_location= 'chennai';
-----------------------------------------------------------------------------
Find all Electronics category sales.;

select*from retail where product_category= 'electronics';
----------------------------------------------------------------------------
6.Get sales where total_amount > 5000. ;

select*from retail where total_amount > 5000;
----------------------------------------------------------------------------
7.Show sales between 01-02-2025 and 28-02-2025. ;

select *from retail
 where sale_date between '2025-02-01' and '2025-02-28';
 ----------------------------------------------------------------------------
 8.Sort sales by total_amount in descending order. ;
 
 select*from retail order by total_amount desc;
 ----------------------------------------------------------------------------
 9.Display unique store_location values. ;
 
 select distinct store_location from retail;
 ---------------------------------------------------------------------------
 10.	Count total number of sales. ;
 
 select sum(quantity) from retail;
 ---------------------------------------------------------------------------
 11.	Find total revenue (SUM of total_amount).;
 
 select sum(total_amount) as total_revenue from retail;
 ---------------------------------------------------------------------------
 12.	Find average sale amount. ;
 
 select avg(total_amount) from retail;
 ---------------------------------------------------------------------------
 13.	Find maximum and minimum total_amount. ;
 
 select max(total_amount) as MAX, min(total_amount) as MIN from retail;
 ----------------------------------------------------------------------------
 14.	Count sales per product_category. ;
 
 SELECT product_category, count(quantity) as sales_per_product from retail group by product_category;
 -----------------------------------------------------------------------------
 15.	Find total sales per store_location. ;

select store_location, sum(total_amount) from retail group by store_location;
------------------------------------------------------------------------------
16.	Find total amount per payment_method. ;

select payment_method, sum(total_amount) from retail group by payment_method;
------------------------------------------------------------------------------
17.	Display locations where total sales > 50,000. ;

select store_location, sum(total_amount) from retail group by store_location having sum(total_amount) >50000;
-------------------------------------------------------------------------------
18.	Find number of sales per customer_type. ;

select customer_type, 
count(*) from retail group by customer_type;
--------------------------------------------------------------------------------
19.	Calculate total quantity sold. ;

select sum(quantity) as tot_qty_sold from retail;
-------------------------------------------------------------------------------
20.	Find latest sale_date. ;

select * from retail order by sale_date desc limit 1;
------------------------------------------------------------------------------
21.	Display sales where payment_method IS NULL. ;

select * from retail where payment_method IS NULL;
------------------------------------------------------------------------------
22.	Replace NULL payment_method with 'Unknown'. ;

update retail set payment_method ='unknown' 
where payment_method is null
------------------------------------------------------------------------------
23.	Replace NULL total_amount with 0. ;

update retail set total_amount= 0
where total_amount is null;
-----------------------------------------------------------------------------
24.	Count number of NULL values in payment_method. ;

select Count(*) from retail  where payment_method is null;
----------------------------------------------------------------------------
25.	Replace NULL customer_type with 'Regular'. ;

update retail set customer_type = 'regular' where customer_type is null;
----------------------------------------------------------------------------
26.	Find sales where total_amount > average total_amount. ;

select * from retail where total_amount > (select avg(total_amount) from retail);
----------------------------------------------------------------------------
27.	Retrieve store_ids having more than 5 sales. ;

select store_id from retail group by store_id having count(*) > 5;
-----------------------------------------------------------------------------
28.	Find second highest total_amount. ;

select distinct total_amount from retail 
where total_amount < (select max(total_amount) from retail) 
order by total_amount desc limit 1; 
-----------------------------------------------------------------------------
29.	Find products whose total sales > average product sales. ;

select product_name, sum(total_amount) as product_sale from retail group by product_name
having sum(total_amount) > (select avg(product_total) from (select sum(total_amount) as product_total 
from retail group by product_name) 
as avg_of_each_product);
-----------------------------------------------------------------------------
30.	Retrieve sales where total_amount > average of that store. ;

select * from retail r1
where total_amount > (select avg(total_amount) from retail r2
where r1.store_id =r2.store_id);
------------------------------------------------------------------------------
31.	Create a store_details table and perform INNER JOIN to display sales with store manager name. ;

use project;
create table Store_details (
store_id varchar(10) primary key,
Manager_Name varchar(15),
store_name varchar(25),
Headoffice varchar(25),
store_mail varchar(30) unique
);
Select* from Store_details;
insert into store_details values 
('S101','Sufina banu','sufi traders','Pondicherry','sufinabanu@gmail.com');
insert into store_details values
('S102','Prem','PLM Enterprises', 'Chennai','Plmenterprises@gmail.com'),
('S103', 'Arjun', 'SK logistics', 'cuddlore', 'SKlogistics01@gmail.com'),
('S104', 'Kratose', 'store world', 'Madurai', 'Storeworld@gmail.com'),
('S105', 'Zuse', 'Thunder Retail', 'Thindivanam', 'Thundereils2002@gmail.com');
insert into store_details values 
('S106', 'Vikram Reddy',  'VR Trading Co.', 'Hyderabad', 'vrtrading103@gmail.com'),
('S107', 'Sneha Iyer',    'Iyer & Sons Retail', 'Mumbai', 'iyersons104@gmail.com'),
('S108', 'Arjun Mehta',   'Mehta Distributors','Delhi',  'mehtadist105@gmail.com');

select
r.sale_id,
r.sale_date,
r.store_id,
sd.Manager_name,
r.product_category,
r.product_name,
r.total_amount from retail r inner join Store_details sd on r.store_id = sd.store_id;
----------------------------------------------------------------------------------------------
32.	Display all sales along with store details using LEFT JOIN. ;

select* from retail r left join store_details sd on r.store_id = sd.store_id;
----------------------------------------------------------------------------------------------
33.	Retrieve stores with no sales using RIGHT JOIN. ;
Select 
sd.store_id,
sd.manager_name,
sd.store_name,
sd.headoffice,
sd.store_mail from retail r right join store_details sd on r.store_id = sd.Store_id
where r.store_id is null;
-----------------------------------------------------------------------------------------------
34.	Find sales where store city = 'Chennai' using JOIN. ;

select r.*
from retail r join store_details sd on r.store_id =sd.store_id
where r.store_location = 'chennai';
-------------------------------------------------------------------------------------------------
35.	Display store_id, manager_name, and total sales using JOIN and GROUP BY. ;

select r.store_id,
sd.manager_name,
sum(total_amount) as total_sales
from retail r join store_details sd on r.store_id = sd.store_id group by r.store_id, sd.manager_name
order by r.store_id;
---------------------------------------------------------------------------------------------------
36.	Find stores selling more than one product category using JOIN.;

select r.store_id,sd.store_name, sd.manager_name, 
count(distinct r.Product_category) as no_of_category from retail r
join store_details sd on r.store_id =sd.store_id group by r.store_id
having count(r.Product_category) > 1 order by r.store_id;
---------------------------------------------------------------------------------
37.	Retrieve only Electronics sales along with store manager using JOIN. ;

select r.store_id, r.sale_date, sd.manager_name, r.product_category, r.product_name, r.total_amount from retail r
join store_details sd on r.store_id = sd.store_id
where r.Product_category= 'Electronics';
--------------------------------------------------------------------------------
38.	Display store_name and number of sales using JOIN.;

select sd.store_name, count(r.store_id) as no_of_sales from retail r
join store_details sd on r.store_id = sd.store_id 
group by sd.store_name;
---------------------------------------------------------------------------------
39.	Create a view for high-value sales (total_amount > 10000). ;

create view high_value_sales as
select r.store_id, r.sale_date, sd.store_name,sd.manager_name, r.store_location, r.product_category, r.total_amount
from retail r join store_details sd on r.store_id = sd.store_id
where total_amount > 10000;

select * from high_value_sales order by total_amount desc;
-------------------------------------------------------------------------------------------
40.	Display customers who purchased both Electronics and Clothing. ;

CREATE TABLE customer_order (
    Order_id INT UNIQUE, 
    customer_id INT, 
    Customer_name VARCHAR(15), 
    product_category VARCHAR(15), 
    total_amount INT
);

INSERT INTO customer_order (Order_id, customer_id, Customer_name, product_category, total_amount) VALUES
(1, 101, 'Prem', 'electronics', 10000),
(3, 101, 'Prem', 'clothing', 2000),
(2, 102, 'Arjun', 'clothing', 1500),
(6, 102, 'Arjun', 'electronics', 25000),
(4, 103, 'Kratose', 'home', 4000),
(8, 103, 'Kratose', 'clothing', 2200),
(5, 104, 'Zuse', 'electronics', 15000),
(9, 104, 'Zuse', 'home', 5000),
(7, 105, 'Sufina', 'clothing', 1800),
(10, 105, 'Sufina', 'electronics', 12000);

select customer_id, customer_name from customer_order
where product_category in ('electronics','clothing')
group by customer_name, customer_id
having count( distinct product_category)= 2;
------------------------------------------------------------------------------------------------------
41.	Assign row numbers to sales per store using window function. ;

select sale_id,
sale_date,
store_id,
total_amount,
row_number() over (partition by store_id order by total_amount desc) as row_num
from retail;
------------------------------------------------------------------------------------
42.	Find running total (cumulative sales) per store using window function. ;

select sale_id, sale_date, store_id, total_amount,
sum(total_amount) over (partition by store_id order by sale_date) as total_per_store
from retail;
-----------------------------------------------------------------------------------
43.	Rank stores based on total revenue using RANK(). ;

select store_id,  total_revenue,
rank() over (order by total_revenue desc ) as revenue_rank
from ( select store_id, sum(total_amount) as total_revenue from retail group by store_id) as total_per_store;
------------------------------------------------------------------------------------
44.	Use a CTE to find top 3 stores with highest sales.;

with highest_sales as (
select store_id, sum(total_amount) as highest_revenue,
dense_rank() over (order by sum(total_amount) desc) as Top_Rank
from retail
group by store_id)
select * from highest_sales
where top_rank <=3;
-----------------------------------------------------------------------------------------
45.	Find top 5 products with highest revenue. ;

select* from (select product_name, sum(total_amount) as high_reve_by_prod, 
dense_rank() over (order by sum(total_amount) desc) as TOP_5_product
from retail group by product_name) as product_revenue	
where top_5_product <=5;
-----------------------------------------------------------------------------------------
46.	Identify store with highest revenue. ;

select 
store_id, sum(total_amount) as high_revenue 
from retail
group by store_id  order by high_revenue limit 1 ;	
-----------------------------------------------------------------------------------------
47.	Find most used payment_method. ;

select payment_method, count(*) as count_of_payment
from retail
group by payment_method order by (count_of_payment) desc limit 1;
-------------------------------------------------------------------------------------------
48.	Detect customers who only used COD (no UPI/Card). ;
 use project;
create table cus_order ( Order_id int unique, customer_id int, customer_name varchar (20), 
Payment_method varchar(10), total_amount int);

select* from cus_order;
insert into cus_order values 
(1, 103, 'kratose', 'upi', 3000),
(2, 106, 'vikram', 'card', 800),
(3, 105, 'sufina', 'upi', 2500),
(4, 105, 'sufina', 'upi', 1500),
(5, 101, 'prem', 'upi', 3000),
(6, 104, 'zuse', 'upi', 1500),
(7, 101, 'prem', 'card', 3000),
(8, 101, 'prem', 'cod', 800),
(9, 102, 'arjun', 'cod', 500),
(10, 105, 'sufina', 'cod', 3000),
(11, 101, 'prem', 'upi', 500),
(12, 105, 'sufina', 'card', 2000);

select customer_id, customer_name
from cus_order
group by customer_id, customer_name 
having count(distinct payment_method)=1
and max(payment_method) = 'cod'
-----------------------------------------------------------------------------------------------
49.	Find daily total sales. ;

select Sale_date, total_amount, 
sum(total_amount) over (partition by sale_date order by sale_date asc) as sales_per_day
from retail
order by Sale_date;
---------------------------------------------------------------------------------------------
50.	Create a trigger: when inserting a sale, ensure total_amount = quantity × price. ;

delimiter //
create trigger check_total_amount
before insert on retail
for each row
begin
   if new.total_amount != new.quantity * new.price then
   signal sqlstate '45000'
   set message_text = 'total_amount mst be equal quantity * price';
end if;
end//
delimiter ;


   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   







































 








 
 
 
 

 
 
 

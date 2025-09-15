create table products_stage like dirty_products;

insert into products_stage 
select *
from dirty_products;

select *
from products_stage;

select product_name, category, storage_condition
from products_stage
group by product_name, category, storage_condition;
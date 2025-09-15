-- Data Cleaning

-- 1. Dirty_customers
select *
from dirty_customers;
select *
from clean_customers;
-- Create a duplicated table to insert clean data
create table clean_customers like dirty_customers;
-- Copy data
insert into clean_customers select * from dirty_customers;

-- Duplicate check
select customer_name, count(*)
from dirty_customers
group by customer_name
having count(*) > 1;
-- Entity resolution
select country
from dirty_customers
where country like 'U.S%' or country like 'US%' or country like 'United S%';

-- Replacing U.S.A, United States to USA
update clean_customers
set country = case
    when country in ('U.S.A.', 'United States') then 'USA'
    else country
end;

-- replace '' to null in avg_order_size_kg
update clean_customers
set avg_order_size_kg = case
    when avg_order_size_kg = '' then avg_order_size_kg is null
    else avg_order_size_kg
end;

-- update agv_order_size_kg for values accidently updated with wrong values.
UPDATE clean_customers AS c
INNER JOIN dirty_customers AS d
  ON c.customer_id = d.customer_id
SET
  c.avg_order_size_kg = d.avg_order_size_kg;



-- median value of avg_order_size_kg 
WITH OrderedCustomers AS (
  SELECT
    avg_order_size_kg,
    ROW_NUMBER() OVER (ORDER BY avg_order_size_kg) AS row_asc,
    COUNT(*) OVER () AS total_rows
  FROM clean_customers
)
SELECT
  AVG(avg_order_size_kg) AS median
FROM OrderedCustomers
WHERE
  row_asc IN ((total_rows + 1) / 2, (total_rows + 2) / 2);
-- 25 is median value

-- replacing null values with 25 in avg_order_size in clean_customers
update clean_customers
set avg_order_size_kg = coalesce(avg_order_size_kg, 0)

  
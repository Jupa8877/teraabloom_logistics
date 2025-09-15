-- data cleaning
create table disruptions_stage as
select * from dirty_disruptions;

insert into disruptions_stage
select *
from dirty_disruptions;

-- checking null values per each column
select count(*)
from disruptions_stage
where 
    supplier_id is null
    or disruption_date is null
    or reason is null
    or duration_days is null;
    
select reason
from disruptions_stage
group by reason;


select *
from disruptions_stage;

select *
from dirty_disruptions;
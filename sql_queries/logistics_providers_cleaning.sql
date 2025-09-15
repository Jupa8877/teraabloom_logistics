-- Data cleaning

-- creating a stage table for logistics_providers
create table logistics_providers_stage like dirty_logistics_providers;
-- insert data into the stage table
insert into logistics_providers_stage
select *
from dirty_logistics_providers;

-- checking null value
select *
from logistics_providers_stage
where 
    (provider_id is null or provider_id = '')
    or (provider_name is null or provider_name = '') 
    or (mode_specialty is null or mode_specialty = '')
    or (avg_reliability_score is null or avg_reliability_score = '')
    or (avg_cost_per_kg_usd is null or avg_cost_per_kg_usd = '')
    or (region_served is null or region_served = '');

update logistics_providers_stage
set avg_cost_per_kg_usd = case
    when avg_cost_per_kg_usd = '' then null
    else avg_cost_per_kg_usd
    end;



SHOW COLUMNS FROM logistics_providers_stage;
DESCRIBE logistics_providers_stage;




select *
from logistics_providers_stage;

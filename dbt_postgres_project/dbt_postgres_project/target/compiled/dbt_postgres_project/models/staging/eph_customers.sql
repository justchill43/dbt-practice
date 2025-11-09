
select  
    customer_id,
    lower(first_name) as first_name,
    lower(last_name) as last_name,
    lower(email) as email,
    created_at::timestamp as created_at

from "dbt_learn"."public"."raw_customers"
where 
    status = 'active'

{{config( materialized="ephemeral")}}
select  
    customer_id,
    lower(first_name) as first_name,
    lower(last_name) as last_name,
    lower(email) as email,
    created_at::timestamp as created_at

from {{ source('public', 'raw_customers') }}
where {{ is_active_user('status') }}
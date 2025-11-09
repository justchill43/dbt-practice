{{ config(
    materialized='incremental',
    unique_key='order_id'  
) }}

with orders as (

    select
        order_id,
        customer_id,
        order_date::date as order_date,
        lower(status) as status,
        total_amount::numeric(10,2) as total_amount

    from {{ source('public', 'raw_orders') }}
    {% if is_incremental() %}
  -- only pull new or updated rows
  where order_date > (select coalesce(max(order_date),'2025-08-01') from {{ this }})
{% endif %}

)

select * from orders

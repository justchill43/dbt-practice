

with orders as (

    select
        order_id,
        customer_id,
        order_date::date as order_date,
        lower(status) as status,
        total_amount::numeric(10,2) as total_amount

    from "dbt_learn"."public"."raw_orders"
    
  -- only pull new or updated rows
  where order_date > (select coalesce(max(order_date),'2025-08-01') from "dbt_learn"."analytics"."stg_orders")


)

select * from orders
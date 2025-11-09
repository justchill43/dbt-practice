
  create view "dbt_learn"."analytics"."stg_payments__dbt_tmp"
    
    
  as (
    with payments as (

    select
        payment_id,
        order_id,
        payment_date::date as payment_date,
        payment_method,
        amount::numeric(10,2) as amount,
        lower(status) as status

    from "dbt_learn"."public"."raw_payments"

)

select * from payments
  );
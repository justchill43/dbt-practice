
      
        
        
        delete from "dbt_learn"."analytics"."stg_orders" as DBT_INTERNAL_DEST
        where (order_id) in (
            select distinct order_id
            from "stg_orders__dbt_tmp232928922321" as DBT_INTERNAL_SOURCE
        );

    

    insert into "dbt_learn"."analytics"."stg_orders" ("order_id", "customer_id", "order_date", "status", "total_amount")
    (
        select "order_id", "customer_id", "order_date", "status", "total_amount"
        from "stg_orders__dbt_tmp232928922321"
    )
  
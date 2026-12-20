with source as (

    select * from {{ source('northvale','raw_orders') }}
),

renamed as (
    select o_orderkey as order_id,
    o_custkey as customer_id,
    cast(o_orderdate as timestamp) as ordered_at,
    cast(o_orderdate as date) as order_date,
    lower(trim(o_orderstatus)) as order_status,
    cast(o_totalprice /100.0 as decimal(16,2)) as shipping_amount
    from source
)

select * from renamed
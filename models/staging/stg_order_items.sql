
with source as (

    select * from {{ source('northvale','raw_order_items') }}
),

renamed as (
    select 
    l_orderkey as order_item_id,
    l_partkey as order_part_id,
    l_suppkey as order_Supply_id,
    l_linenumber as order_linenumber,
    l_quantity  as order_quantity,
    cast(l_extendedprice / 100.0 as decimal(16,2)) as unit_price,
    cast(l_quantity * l_extendedprice / 100.0 as decimal(16,2)) as line_amount,
    l_discount   as order_discount
    from source
)

select * from renamed


{{config(
    materialized='incremental',
    unique_key='block_timestamp',
    incremental_strategy='merge'
)}}
select * from {{ source('btc','btc')}}
{%if is_incremental()%}
where block_timestamp > (select max(block_timestamp) from {{this}})
{%endif%}
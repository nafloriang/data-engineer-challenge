{{ config(materialized='view') }}

with source_data as (
    select raw_record, loaded_at
    from {{ source('landing', 'LANDING_POSTS') }}
),
parsed as (
    select
        raw_record:id::number as post_id,
        raw_record:userId::number as user_id,
        raw_record:title::string as post_title,
        raw_record:body::string as post_body,
        loaded_at as record_loaded_at
    from source_data
)
select
    {{ dbt_utils.generate_surrogate_key(['post_id']) }} as hk_post_h,
    {{ dbt_utils.generate_surrogate_key(['user_id']) }} as hk_user_h,
    {{ dbt_utils.generate_surrogate_key(['user_id', 'post_id']) }} as hk_user_post_l,
    post_id,
    user_id,
    post_title,
    post_body,
    record_loaded_at,
    'JSONPLACEHOLDER' as record_source
from parsed

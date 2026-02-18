{{ config(materialized='view') }}

with source_data as (
    select raw_record, loaded_at
    from {{ source('landing', 'LANDING_USERS') }}
),
parsed as (
    select
        raw_record:id::number as user_id,
        raw_record:name::string as user_name,
        raw_record:username::string as username,
        raw_record:email::string as email,
        raw_record:phone::string as phone,
        raw_record:website::string as website,
        raw_record:address:city::string as city,
        raw_record:company:name::string as company_name,
        loaded_at as record_loaded_at
    from source_data
)
select
    {{ dbt_utils.generate_surrogate_key(['user_id']) }} as hk_user_h,
    user_id,
    user_name,
    username,
    email,
    phone,
    website,
    city,
    company_name,
    record_loaded_at,
    'JSONPLACEHOLDER' as record_source
from parsed

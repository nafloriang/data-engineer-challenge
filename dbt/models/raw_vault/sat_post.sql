{{ config(materialized='incremental', unique_key='HK_POST_H||LDTS') }}

{%- set source_model = 'stg_posts' -%}
{%- set src_pk = 'HK_POST_H' -%}
{%- set src_hashdiff = 'HD_POST_S' -%}
{%- set src_payload = ['POST_TITLE', 'POST_BODY'] -%}
{%- set src_ldts = 'RECORD_LOADED_AT' -%}
{%- set src_source = 'RECORD_SOURCE' -%}

with payload as (
    select
        *,
        {{ dbt_utils.generate_surrogate_key(src_payload) }} as HD_POST_S
    from {{ ref(source_model) }}
)

{{ automate_dv.sat(
    src_pk=src_pk,
    src_hashdiff=src_hashdiff,
    src_payload=src_payload,
    src_ldts=src_ldts,
    src_source=src_source,
    source_model='payload'
) }}

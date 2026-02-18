{{
  config(
    materialized='incremental',
    unique_key='HK_POST_H'
  )
}}

{%- set source_model = 'stg_posts' -%}
{%- set src_pk = 'HK_POST_H' -%}
{%- set src_nk = 'POST_ID' -%}
{%- set src_ldts = 'RECORD_LOADED_AT' -%}
{%- set src_source = 'RECORD_SOURCE' -%}

{{ automate_dv.hub(
    src_pk=src_pk,
    src_nk=src_nk,
    src_ldts=src_ldts,
    src_source=src_source,
    source_model=source_model
) }}

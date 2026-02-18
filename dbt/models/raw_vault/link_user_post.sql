{{
  config(
    materialized='incremental',
    unique_key='HK_USER_POST_L'
  )
}}

{%- set source_model = 'stg_posts' -%}
{%- set src_pk = 'HK_USER_POST_L' -%}
{%- set src_fk = ['HK_USER_H', 'HK_POST_H'] -%}
{%- set src_ldts = 'RECORD_LOADED_AT' -%}
{%- set src_source = 'RECORD_SOURCE' -%}

{{ automate_dv.link(
    src_pk=src_pk,
    src_fk=src_fk,
    src_ldts=src_ldts,
    src_source=src_source,
    source_model=source_model
) }}

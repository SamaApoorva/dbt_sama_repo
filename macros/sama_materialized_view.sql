{% macro sama_materialized_view(args) %}

    {% set var %}
    create or replace materialized view sama_vw
    as 
    (
        select * from {{ref('dim_host_cleansed')}}
    )
    {% endset %}
    {% do run_query(var) %}

    {% endmacro %}
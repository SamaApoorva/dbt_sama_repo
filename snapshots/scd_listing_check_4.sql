{% snapshot scd_listing_check_4 %}
 
{{
    config(
        target_schema= 'DBT_DEPLOY_SCHEMA',
        unique_key= 'id',
        strategy= 'check',
        check_cols= ['id','listing_url','name'],
        hard_deletes= 'invalidate'
    )
}}
 
 
select * from {{source('RAW_SOURCE_LAYER','LISTINGS')}}
 
{% endsnapshot %}
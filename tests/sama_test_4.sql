select count(*), listing_id from {{ref('dim_listing_cleansed')}}
group by listing_id having count(*)>1
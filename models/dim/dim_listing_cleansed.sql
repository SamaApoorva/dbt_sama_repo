with cte_1 as
 
(
select
* from
{{ref('src_listing')}}
)
select
listing_id,
listing_url,
listing_name,
room_type,
CASE WHEN (minimum_nights = 0 ) THEN 1
ELSE minimum_nights END as minimum_nights,
host_id,
REPLACE(price_str,'$','') as price_str,
created_at,
updated_at
from
cte_1

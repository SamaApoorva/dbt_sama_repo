with cte_2 as
(
select * from {{source('RAW_SOURCE_LAYER','REVIEWS')}}
)
select
LISTING_ID ,
DATE as review_date,
REVIEWER_NAME,
COMMENTS as review_text,
SENTIMENT as review_sentiment
from
cte_2

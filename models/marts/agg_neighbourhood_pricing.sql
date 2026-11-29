select
    neighbourhood,
    count(listing_id) as number_of_listings,
    round(avg(price)::numeric, 2) as avg_price,
    round(min(price)::numeric, 2) as min_price,
    round(max(price)::numeric, 2) as max_price,
    round(avg(review_scores_rating)::numeric, 2) as avg_rating
from {{ ref('dim_listings') }}
group by neighbourhood
order by number_of_listings desc

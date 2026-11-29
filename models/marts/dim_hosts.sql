select
    host_id,
    host_name,
    count(listing_id) as number_of_listings,
    round(avg(price)::numeric, 2) as avg_price,
    sum(coalesce(review_count, 0)) as total_reviews,
    round(avg(review_scores_rating)::numeric, 2) as avg_rating
from {{ ref('dim_listings') }}
group by host_id, host_name

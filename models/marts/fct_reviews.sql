select
    r.review_id,
    r.listing_id,
    l.listing_name,
    l.neighbourhood,
    l.property_type,
    r.review_date,
    r.reviewer_id,
    r.reviewer_name,
    r.comments
from {{ ref('stg_reviews') }} r
left join {{ ref('dim_listings') }} l
    on r.listing_id = l.listing_id

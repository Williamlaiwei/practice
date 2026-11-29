select
    listing_id,
    id as review_id,
    date as review_date,
    reviewer_id,
    reviewer_name,
    comments
from {{ source('raw_airbnb', 'raw_reviews') }}

select
    id as listing_id,
    name as listing_name,
    host_id,
    host_name,
    neighbourhood_cleansed as neighbourhood,
    property_type,
    room_type,
    accommodates,
    bedrooms,
    beds,
    cast(replace(replace(price, '$', ''), ',', '') as numeric) as price,
    minimum_nights,
    maximum_nights,
    number_of_reviews,
    review_scores_rating
from {{ source('raw_airbnb', 'raw_listings') }}

with reviews_agg as (
    select
        listing_id,
        count(review_id) as review_count,
        min(review_date) as first_review_date,
        max(review_date) as last_review_date
    from {{ ref('stg_reviews') }}
    group by listing_id
)

select
    l.listing_id,
    l.listing_name,
    l.host_id,
    l.host_name,
    l.neighbourhood,
    l.property_type,
    l.room_type,
    l.accommodates,
    l.bedrooms,
    l.beds,
    l.price,
    l.minimum_nights,
    l.maximum_nights,
    l.number_of_reviews,
    l.review_scores_rating,
    coalesce(r.review_count, 0) as review_count,
    r.first_review_date,
    r.last_review_date
from {{ ref('stg_listings') }} l
left join reviews_agg r
    on l.listing_id = r.listing_id

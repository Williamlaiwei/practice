@'
# Taipei Airbnb — dbt Project

dbt project built with Inside Airbnb Taipei open data (CC BY 4.0).
Source: https://insideairbnb.com/taipei/

## Models

- `stg_listings` — clean listings, price cleaned from "$100" to numeric
- `stg_reviews` — clean reviews, one row per review
- `dim_listings` — one row per listing, with review_count, first/last review date
- `dim_hosts` — one row per host, 1,378 hosts
- `fct_reviews` — one row per review, 242,159 reviews
- `agg_neighbourhood_pricing` — one row per neighbourhood, avg/min/max price

## Findings

- Most listings: 萬華區 1,640
- Highest avg price: 南港區 $4,778
- 499 listings have no price in source data
- Price outliers: 信義區 max $226,454, 中正區 max $109,053

## How to run

```bash
dbt run --profiles-dir ../profiles
dbt test --profiles-dir ../profiles
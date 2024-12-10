WITH dim_campaigns AS (
  SELECT
    ID,
    SEQ,
    NAME,
    TIER_NAME,
    OWNER
  FROM {{ ref('dim_campaigns') }}
), aggregation_1 AS (
  SELECT
    SEQ
  FROM dim_campaigns
  GROUP BY
    SEQ
)
SELECT
  *
FROM aggregation_1
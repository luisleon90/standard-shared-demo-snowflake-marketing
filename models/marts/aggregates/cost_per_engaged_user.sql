WITH int_engaged_users AS (
  SELECT
    *
  FROM {{ ref('int_engaged_users') }}
), ad_spend_per_adv AS (
  SELECT
    *
  FROM {{ ref('sales', 'ad_spend_per_adv') }}
), join_1 AS (
  SELECT
    int_engaged_users.USER_ID,
    int_engaged_users.TOTAL_ENGAGEMENT,
    ad_spend_per_adv.TOTAL_AD_SPEND
  FROM int_engaged_users
  JOIN ad_spend_per_adv
    ON int_engaged_users.USER_ID = ad_spend_per_adv.ADVERTISER_ID
), formula_1 AS (
  SELECT
    USER_ID,
    TOTAL_ENGAGEMENT,
    TOTAL_AD_SPEND,
    TOTAL_AD_SPEND / NULLIF(TOTAL_ENGAGEMENT, 0) AS COST_PER_ENGAGED_USER
  FROM join_1
), cost_per_engaged_user AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM cost_per_engaged_user
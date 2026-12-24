-- daily promo
select
    avg(sales) filter (where promo = '1') /
    nullif(avg(sales) filter (where promo = '0'), 0) - 1 as promo_uplift
from train
where open = '1'
  and day_of_week::int between 1 and 5;
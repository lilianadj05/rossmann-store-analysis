with median_sales as(
select s.store, s.store_type, s.assortment,
PERCENTILE_CONT(0.5) within group (order by t.sales) as med_sales
from train t
left join store s
on t.store = s.store
where t.open='1' and s.store_type='b'
group by 1,2,3
),
peer as(
select m.store_type, m.assortment,
count(*) as peer_stores,
PERCENTILE_CONT(0.5) within group (order by m.med_sales) as peer_med_sales,
PERCENTILE_CONT(0.25) within group (order by m.med_sales) as peer_q1_sales
from median_sales m
group by 1,2
),
flagged as (
select m.store,
case when m.med_sales <= p.peer_q1_sales then 1 else 0 end as is_under
from median_sales m
join peer p
on m.store_type = p.store_type and m.assortment = p.assortment
),
agg as (
select v.what, v.what_value,
--s.store_type, s.assortment,
count(distinct f.store) filter (where f.is_under = 1) as under_stores,
count(distinct f.store) filter (where f.is_under = 0) as rest_stores,
avg(t.sales) filter (where f.is_under = 1) as under_sales,
avg(t.sales) filter (where f.is_under = 0) as rest_sales,
avg(t.customers) filter (where f.is_under = 1) as under_cust,
avg(t.customers) filter (where f.is_under = 0) as rest_cust,
sum(t.sales) filter (where f.is_under = 1) * 1.0
/ nullif(sum(t.customers) filter (where f.is_under = 1), 0) as under_spc,
sum(t.sales) filter (where f.is_under = 0) * 1.0
/ nullif(sum(t.customers) filter (where f.is_under = 0), 0) as rest_spc
from flagged f
join store s on f.store = s.store
join train t on f.store = t.store
 cross join lateral (values
 ('overall', 'all'),
 ('store type', s.store_type::text),
 ('promo2', s.promo2::text),
 ('promo', t.promo::text),
 ('state holiday', t.state_holiday::text)
 ) as v(what, what_value)
where t.open = '1'
group by 1,2
)
select what, what_value,
--store_type, assortment,
under_stores,
rest_stores,
under_sales,
rest_sales,
100.0 * (under_sales - rest_sales) / nullif(rest_sales, 0) as sales_pct_diff,
under_cust,
rest_cust,
100.0 * (under_cust - rest_cust) / nullif(rest_cust, 0) as cust_pct_diff,
under_spc,
rest_spc,
100.0 * (under_spc - rest_spc) / nullif(rest_spc, 0) as spc_pct_diff
from agg
order by what, what_value,
under_stores,
rest_stores,
under_sales,
rest_sales,
under_cust,
rest_cust,
under_spc,
rest_spc;
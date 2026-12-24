-- Flagged vs other stores, types a, c, d
with median_sales as (
    select s.store, s.store_type, s.assortment,
        case when s.store_type = 'b' then 'all' else s.assortment end as peer_group,
        percentile_cont(0.5) within group (order by t.sales) as med_sales
    from train t
    join store s on s.store = t.store
    where t.open = '1'
    group by 1, 2, 3, 4
),
peer as (
    select store_type, peer_group,
        percentile_cont(0.25) within group (order by med_sales) as peer_q1_sales
    from median_sales
    group by 1, 2
),
labelled as (
    select m.store,
        case when m.med_sales <= p.peer_q1_sales then 'flagged'
             else 'rest' end as grp
    from median_sales m
    join peer p
        on m.store_type = p.store_type and m.peer_group = p.peer_group
    where m.store_type <> 'b'
),
metrics as (
    select l.grp,
        count(distinct l.store) as stores,
        avg(t.sales) as sales,
        avg(t.customers) as customers,
        avg(t.sales * 1.0 / nullif(t.customers,0)) as spend
    from train t
    join labelled l on l.store = t.store
    where t.open = '1'
    group by 1
)
select
    f.stores as flagged_stores,
    r.stores as rest_stores,
    round((100.0 * (f.sales / r.sales - 1)), 1) as sales_pct_diff,
    round((100.0 * (f.customers / r.customers - 1)), 1) as cust_pct_diff,
    round((100.0 * (f.spend / r.spend - 1)), 1) as spend_pct_diff
from metrics f
join metrics r on f.grp = 'flagged' and r.grp = 'rest';
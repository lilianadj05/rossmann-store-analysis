# 🏪 Rossmann Store Performance & Promotion Analysis

**Which outlet segments underperform, and do promotions lift sales?**

📊 **[View the dashboard](https://datastudio.google.com/reporting/61f297c2-49d8-48ff-adae-bc162ad00677)**

## 📌 Project Overview

This project uses SQL to analyse daily sales for 1,115 Rossmann stores, identify stores that trail their peers, and compare sales with and without promotions. The results are summarised in a Looker Studio dashboard.

## 📊 Dataset

Rossmann Store Sales data from Kaggle, covering January 2013 to July 2015.

- `train`: daily sales, customers, opening status, promotions and holidays per store
- `store`: store type, assortment, competitor distance and Promo2 details

The raw data is not included in this repository.

## 🔍 Key Findings

1. **Store types:** types a, c and d have similar average daily sales per store (about 6,800 to 6,900). Type b is much higher (about 10,100) but has only 17 stores.
2. **Underperformers:** 282 stores are in the bottom quartile of their peer group. In types a, c and d, they have 40% lower sales than the other stores, with 38% fewer customers and 3% lower spend per customer.
3. **Daily promo:** average sales are 38.8% higher on weekday promo days than on non-promo weekdays.
4. **Promo2:** no consistent sales gain. Among 2014 joiners in four comparable groups, sales growth was about 0.5 points lower than for non-participants (range: -5.0 to +5.5 points).

## 📈 Method

1. **Cleaning:** used open days only for sales comparisons.
2. **Exploration:** compared sales and customers by store type, assortment, competitor distance, day, month, year and holiday.
3. **Underperformers:** took each store's median daily sales and flagged those at or below the 25th percentile of their peer group. Peers share store type and assortment; type b is grouped by store type only because its groups are small.
4. **Daily promo:** compared weekdays only, because promos do not run on weekends.
5. **Promo2:** compared January to July 2013 with January to July 2015 for stores that joined in 2014 against non-participants.

## 💡 Recommendation

Test traffic-building offers in some flagged stores, keep similar stores as a comparison group, then compare customers, sales and margin.

## ⚠️ Limitations

- No profit, margin or promotion cost data, so the analysis cannot show whether promotions pay off.
- The differences are observational and do not prove cause.
- A bottom quartile flags about 25% of each peer group by design. It shows relative performance, not failure.
- 180 stores have no data for July to December 2014.
- Type b and some Promo2 groups are very small.

## 🛠️ Tools

SQL (PostgreSQL), Google Sheets, Looker Studio

## 📁 Repository Structure

```
├── README.md
├── dashboard.png
└── sql/
    ├── 02_underperforming_stores.sql
    ├── 03_daily_promo.sql
    └── 04_promo2.sql
```

## 👨‍💻 Author

**Liliana Djaja Witama** | Undergraduate Data Science Student at BINUS University

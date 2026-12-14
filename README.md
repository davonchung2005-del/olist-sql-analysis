# Olist E-Commerce Analysis with SQL

This project analyses orders, payments, products, reviews and sellers with about 99,000 orders from a Brazilian online marketplace using SQL. The goal was to find out where the revenue comes from (categories, states, sellers, months), how customers pay and how much they spend per order, and how delivery delays relate to customer ratings. 

## Data
[Brazilian E-Commerce Public Dataset by Olist and Kaggle][https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce], 2016-2018. 
The raw files are not included in this repository. 

## Data quality
- The CSV import stored missing values as empty text. I converted them to NULL (see `cleaning.sql`).
- 2,965 orders have no customer delivery date, so they can't be judged as late or on time. The delivery analysis excludes them.
- 610 products have no category, name, description or photo information. They don't appear in the category ranking.
- About 88% of reviews have no title and 59% no message. The score analysis is unaffected because it uses only `review_score`.

## Key findings
- **Late orders get much worse reviews:** 6.8% of delivered orders arrived late, and their average score was 2.27, compared with 4.29 for on-time orders. Warning customers early and reducing delays are worth testing.
- **Growth levelled off:** monthly revenue was 8.4 times higher in November 2017 than in January 2017, then stayed roughly flat from January to August 2018. Finding new sources of growth should be a priority.
- **Demand is concentrated in São Paulo:** the state accounts for about 42% of orders. It is a natural place to test delivery or marketing improvements.
- **Credit cards dominate payments:** they make up about 74% of payments, followed by boleto at about 19%. Both need to work reliably at checkout.


## How to run

1. Download the dataset from Kaggle and put the CSV files in `data/`.
2. In the project folder, run `sqlite3 olist.db`, then:

```
.read schema.sql
.import --csv --skip 1 data/olist_orders_dataset.csv orders
.import --csv --skip 1 data/olist_customers_dataset.csv customers
.import --csv --skip 1 data/olist_sellers_dataset.csv sellers
.import --csv --skip 1 data/product_category_name_translation.csv category_translation
.import --csv --skip 1 data/olist_products_dataset.csv products
.import --csv --skip 1 data/olist_order_items_dataset.csv order_items
.import --csv --skip 1 data/olist_order_payments_dataset.csv order_payments
.import --csv --skip 1 data/olist_order_reviews_dataset.csv order_reviews
.read cleaning.sql
```

3. The analysis queries are in `analysis.sql`.



## Dashboard

[Interactive Tableau dashboard](https://public.tableau.com/app/profile/davon.chung/viz/OlistE-CommerceOverview/Olistoverview): monthly revenue (excluding cancelled and unavailable orders), late delivery rate and review scores.

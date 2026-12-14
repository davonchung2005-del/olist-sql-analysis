# Olist E-Commerce Analysis with SQL

This project analyses orders, payments, products, reviews and sellers with about 99,000 orders from a Brazilian online marketplace using SQL. The goal was to find out where the revenue comes from (categories, states, sellers, months), how customers pay and how much they spend per order, and how delivery delays relate to customer ratings. 

## Data
[Brazilian E-Commerce Public Dataset by Olist and Kaggle][https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce], 2016. 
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

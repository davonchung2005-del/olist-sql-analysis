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

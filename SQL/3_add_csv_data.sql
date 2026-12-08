
--copy com
\copy olist_customers_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_customers_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

--\copy olist_geolocation_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_geolocation_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_products_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_products_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_sellers_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_sellers_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_orders_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_orders_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_order_items_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_order_items_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_order_payments_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_order_payments_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy olist_order_reviews_dataset FROM 'C:/Users/asus/Downloads/archive (2)/olist_order_reviews_dataset.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\copy product_category_name_translation FROM 'C:/Users/asus/Downloads/archive (2)/product_category_name_translation.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

select * from olist_customers_dataset;
ALTER TABLE workspace.silver.customers ALTER COLUMN customer_id SET NOT NULL;
ALTER TABLE workspace.silver.orders ALTER COLUMN order_id SET NOT NULL;
ALTER TABLE workspace.silver.products ALTER COLUMN product_id SET NOT NULL;
ALTER TABLE workspace.silver.sellers ALTER COLUMN seller_id SET NOT NULL;

ALTER TABLE workspace.silver.customers ADD CONSTRAINT customers_pk PRIMARY KEY (customer_id);
ALTER TABLE workspace.silver.orders ADD CONSTRAINT orders_pk PRIMARY KEY (order_id);
ALTER TABLE workspace.silver.products ADD CONSTRAINT products_pk PRIMARY KEY (product_id);
ALTER TABLE workspace.silver.sellers ADD CONSTRAINT sellers_pk PRIMARY KEY (seller_id);

ALTER TABLE workspace.silver.orders ADD CONSTRAINT orders_customers_fk FOREIGN KEY (customer_id) REFERENCES workspace.silver.customers (customer_id);
ALTER TABLE workspace.silver.order_items ADD CONSTRAINT items_orders_fk FOREIGN KEY (order_id) REFERENCES workspace.silver.orders (order_id);
ALTER TABLE workspace.silver.order_items ADD CONSTRAINT items_products_fk FOREIGN KEY (product_id) REFERENCES workspace.silver.products (product_id);
ALTER TABLE workspace.silver.order_items ADD CONSTRAINT items_sellers_fk FOREIGN KEY (seller_id) REFERENCES workspace.silver.sellers (seller_id);
ALTER TABLE workspace.silver.order_payments ADD CONSTRAINT payments_orders_fk FOREIGN KEY (order_id) REFERENCES workspace.silver.orders (order_id);
ALTER TABLE workspace.silver.order_reviews ADD CONSTRAINT reviews_orders_fk FOREIGN KEY (order_id) REFERENCES workspace.silver.orders (order_id);



SELECT COUNT(*)
FROM workspace.silver.orders o
LEFT ANTI JOIN workspace.silver.customers c
ON o.customer_id = c.customer_id;

SELECT COUNT(*)
FROM workspace.silver.order_items i
LEFT ANTI JOIN workspace.silver.orders o
ON i.order_id = o.order_id;




SELECT COUNT(*)
FROM workspace.silver.order_items i
LEFT ANTI JOIN workspace.silver.products p
ON i.product_id = p.product_id;



SELECT COUNT(*)
FROM workspace.silver.order_items i
LEFT ANTI JOIN workspace.silver.sellers s
ON i.seller_id = s.seller_id;



SELECT COUNT(*)
FROM workspace.silver.order_payments p
LEFT ANTI JOIN workspace.silver.orders o
ON p.order_id = o.order_id;

SELECT COUNT(*)
FROM workspace.silver.order_reviews r
LEFT ANTI JOIN workspace.silver.orders o
ON r.order_id = o.order_id;
SELECT * FROM pizza_sales_alanaysis.order;

CREATE TABLE orders (
   id INT,
   date date 
   );
   
   ALTER TABLE orders 
   ADD column time TIME AFTER date;
   
   ALTER TABLE orders
   ADD primary key (id);
   
   desc orders;
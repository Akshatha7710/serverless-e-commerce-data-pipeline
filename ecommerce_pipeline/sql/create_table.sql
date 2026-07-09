CREATE EXTERNAL TABLE IF NOT EXISTS pipeline_db.amazon_orders (
    orderid string,
    orderdate string,
    customerid string,
    customername string,
    productid string,
    productname string,
    category string,
    brand string,
    quantity int,
    unitprice double,
    discount double,
    tax double,
    shippingcost double,
    totalamount double,
    paymentmethod string,
    orderstatus string,
    city string,
    state string,
    country string,
    sellerid string
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION 's3://ecommerce-data-pipeline-akshatha/raw/';
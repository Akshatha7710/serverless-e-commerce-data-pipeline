UNLOAD (
    SELECT 
        customerid,
        customername,
        SUM(totalamount) AS total_spent,
        COUNT(orderid) AS total_orders
    FROM amazon_orders
    GROUP BY customerid, customername
)
TO 's3://ecommerce-data-pipeline-akshatha/processed/customer_summary/'
WITH (format='TEXTFILE', field_delimiter=',');
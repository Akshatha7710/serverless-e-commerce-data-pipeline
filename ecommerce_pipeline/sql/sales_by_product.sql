UNLOAD (
    SELECT 
        productname,
        SUM(totalamount) AS total_sales
    FROM amazon_orders
    GROUP BY productname
)
TO 's3://ecommerce-data-pipeline-akshatha/processed/sales_by_product/'
WITH (format='TEXTFILE', field_delimiter=',');
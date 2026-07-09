UNLOAD (
    SELECT 
        date_format(date_parse(orderdate, '%Y-%m-%d'), '%Y-%m') AS month,
        SUM(totalamount) AS total_sales
    FROM amazon_orders
    GROUP BY date_format(date_parse(orderdate, '%Y-%m-%d'), '%Y-%m')
)
TO 's3://ecommerce-data-pipeline-akshatha/processed/sales_by_month/'
WITH (format='TEXTFILE', field_delimiter=',');
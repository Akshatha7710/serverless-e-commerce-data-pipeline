UNLOAD (
    SELECT 
        category,
        SUM(totalamount) AS total_sales
    FROM amazon_orders
    GROUP BY category
)
TO 's3://ecommerce-data-pipeline-akshatha/processed/sales_by_category/'
WITH (format='TEXTFILE', field_delimiter=',');
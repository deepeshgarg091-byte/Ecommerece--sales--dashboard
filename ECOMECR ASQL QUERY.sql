select * from ecommerce_data;
select category,  product_name, sum(sales) As total_revanue from ecommerce_data group by category,product_name order by total_revanue asc limit 5;
select category,  product_name, sum(sales) As total_revanue from ecommerce_data group by category,product_name order by total_revanue desc limit 5;
select product_name,customer_name, count(quantity) as order_quantity from ecommerce_data group by product_name,customer_name order by order_quantity asc limit 5;
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    SUM(Sales) AS Total_Sales,
    LAG(SUM(Sales)) OVER (ORDER BY DATE_FORMAT(Order_Date, '%Y-%m')) AS Previous_Month_Sales,
    ROUND(
        (
            SUM(Sales) -
            LAG(SUM(Sales)) OVER (ORDER BY DATE_FORMAT(Order_Date, '%Y-%m'))
        ) * 100 /
        LAG(SUM(Sales)) OVER (ORDER BY DATE_FORMAT(Order_Date, '%Y-%m')),
        2
    ) AS MoM_Growth_Percentage
FROM ecommerce_data
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;

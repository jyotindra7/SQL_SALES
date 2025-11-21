/*Identify which region has the highest average order profit, 
and determine the single most profitable category within that best-performing region*/
WITH TopRegion AS (
    
    SELECT
        Region,
        AVG(Profit) AS Avg_Region_Profit
    FROM
        ecommerce_sales_data_2024_2025
    GROUP BY
        Region
    ORDER BY
        Avg_Region_Profit DESC
    LIMIT 1
)
SELECT
    es.Region,
    es.Category,
    SUM(es.Profit) AS Total_Category_Profit
FROM
    ecommerce_sales_data_2024_2025 AS es
JOIN
    TopRegion AS tr ON es.Region = tr.Region
GROUP BY
    es.Region, es.Category
ORDER BY
    Total_Category_Profit DESC
LIMIT 1;


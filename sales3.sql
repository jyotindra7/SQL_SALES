WITH TopDiscountedCategories AS (
    SELECT
        `Sub-Category`,
        AVG(Discount) AS Average_Discount
    FROM
        ecommerce_sales_data_2024_2025 
        GROUP BY
        `Sub-Category` 
        ORDER BY
        Average_Discount DESC
    LIMIT 3
)
SELECT
    tdc.`Sub-Category`, 
    tdc.Average_Discount,
    SUM(es.Sales) AS Total_Sales_From_Top_3
FROM
    ecommerce_sales_data_2024_2025 AS es 
    JOIN
    TopDiscountedCategories AS tdc
    ON es.`Sub-Category` = tdc.`Sub-Category` 
    GROUP BY
    tdc.`Sub-Category`, 
    tdc.Average_Discount
ORDER BY
    tdc.Average_Discount DESC;
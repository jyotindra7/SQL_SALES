WITH CustomerRanks AS (
    SELECT
        "Customer Name",
        SUM(Profit) AS Total_Profit,
        SUM(Sales) AS Total_Sales,
        AVG(Discount) AS Average_Discount,
        DENSE_RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank
    FROM
        ecommerce_sales_data_2024_2025
    GROUP BY
        "Customer Name"
)
SELECT
    "Customer Name",
    Total_Profit,
    Total_Sales,
    ROUND(Average_Discount, 2) AS Average_Discount
FROM
    CustomerRanks
WHERE
    Profit_Rank <= 5
ORDER BY
    Profit_Rank;
SELECT
    "Customer Name",
    SUM(Profit) AS Customer_Total_Profit
FROM
    ecommerce_sales_data_2024_2025
GROUP BY
    "Customer Name"
HAVING
	 SUM(Profit) > (
        SELECT AVG(Total_Profit_Per_Customer)
        FROM (
            SELECT
                SUM(Profit) AS Total_Profit_Per_Customer
            FROM
                ecommerce_sales_data_2024_2025
            GROUP BY
                "Customer Name"
        ) AS AllCustomerProfits
    )
ORDER BY
    Customer_Total_Profit DESC;
-- Global E-Commerce Supply Chain Optimization Project
-- Strategic Analysis: Regional Performance & Market Tier Ranking

SELECT 
    Region,
    COUNT(OrderID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    RANK() OVER (ORDER BY SUM(Quantity) DESC) AS Regional_Rank
FROM 
    fact_transactions
GROUP BY 
    Region;
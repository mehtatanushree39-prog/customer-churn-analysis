 Customer Churn Analysis

 1. Total customers
SELECT COUNT(*) AS Total_Customers FROM customers_clean;

2. Total churned
SELECT COUNT(*) AS Total_Churned FROM customers_clean WHERE Churn = 'Yes';

3. Churn rate
SELECT ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate FROM customers_clean;

 4. Churn by Contract
SELECT Contract, COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Pct
FROM customers_clean GROUP BY Contract;

 5. Churn by InternetService
SELECT InternetService, COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Pct
FROM customers_clean GROUP BY InternetService;

 6. Churn by PaymentMethod
SELECT PaymentMethod, COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Pct
FROM customers_clean GROUP BY PaymentMethod;

 7. Churn by PaperlessBilling
SELECT PaperlessBilling, COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Pct
FROM customers_clean GROUP BY PaperlessBilling;

8.High-risk group
SELECT Contract, InternetService, PaymentMethod, COUNT(*) AS Total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Pct
FROM customers_clean
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) > 100
ORDER BY Churn_Pct DESC LIMIT 10;









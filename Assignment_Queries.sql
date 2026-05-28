USE AssignmentDB;
GO

SELECT 
    c.Customer_ID AS CustomerTable_ID,
    c.Name,
    c.State,
    t.Transaction_ID,
    t.Customer_ID AS TransactionTable_ID,
    t.Amount,
    t.Date
FROM [dbo].[customer_ID] c
FULL OUTER JOIN [dbo].[Transaction_ID] t 
    ON c.Customer_ID = t.Customer_ID;

    USE AssignmentDB;
GO

SELECT 
    c.Customer_ID,
    c.Name,
    SUM(CAST(t.Amount AS DECIMAL(18,2))) AS Total_Transaction_Amount
FROM [dbo].[customer_ID] c
INNER JOIN [dbo].[Transaction_ID] t 
    ON c.Customer_ID = t.Customer_ID
GROUP BY c.Customer_ID, c.Name
HAVING SUM(CAST(t.Amount AS DECIMAL(18,2))) = (
    SELECT MAX(Sub.Total_Spent)
    FROM (
        SELECT SUM(CAST(Amount AS DECIMAL(18,2))) AS Total_Spent
        FROM [dbo].[Transaction_ID]
        GROUP BY Customer_ID
    ) AS Sub
);

USE AssignmentDB;
GO

SELECT Customer_ID, Name, State
FROM [dbo].[customer_ID]
WHERE State = 'Lagos'

UNION

SELECT Customer_ID, Name, State
FROM [dbo].[customer_ID]
WHERE State = 'Edo';

USE AssignmentDB;
GO

SELECT 
    Transaction_ID,
    Customer_ID,
    Amount,
    Date,
    RANK() OVER (ORDER BY CAST(Amount AS INT) DESC) AS [Rank],
    LAG(Amount) OVER (ORDER BY Date) AS [Previous_Transaction_Amount],
    LEAD(Amount) OVER (ORDER BY Date) AS [Next_Transaction_Amount]
FROM [dbo].[Transaction_ID]
ORDER BY Date ASC;




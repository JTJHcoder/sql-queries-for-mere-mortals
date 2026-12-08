UPDATE Order_Details
SET QuotedPrice = ROUND(QuotedPrice * .95, 2)
WHERE (OrderNumber IN
    (SELECT Orders.OrderNumber
    FROM Orders
    WHERE Orders.CustomerID IN 
        (SELECT O2.CustomerID
        FROM Orders AS O2
        INNER JOIN Order_Details 
            ON O2.OrderNumber=Order_Details.OrderNumber
        WHERE O2.OrderDate BETWEEN '10/1/2012' AND '10/31/2012'
        GROUP BY O2.CustomerID
        HAVING SUM(Order_Details.QuotedPrice*Order_Details.QuantityOrdered)>50000)))



-- No dot notation in update it seems. 
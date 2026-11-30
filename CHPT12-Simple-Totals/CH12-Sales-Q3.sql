SELECT SUM(Order_Details.QuantityOrdered) AS Qty,SUM(Order_Details.QuotedPrice) AS TotalPrice
FROM Order_Details
WHERE Order_Details.OrderNumber=8
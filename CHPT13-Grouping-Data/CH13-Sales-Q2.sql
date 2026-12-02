SELECT Products.ProductName, SUM(Order_Details.QuantityOrdered*Order_Details.QuotedPrice) AS TotalSales
FROM Products 
INNER JOIN Order_Details
    ON Order_Details.ProductNumber = Products.ProductNumber
GROUP BY Products.ProductName
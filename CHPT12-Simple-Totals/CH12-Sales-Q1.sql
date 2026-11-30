SELECT AVG(Products.RetailPrice) AS Average_Mountain_Bike_Retail_Price
FROM Products
WHERE Products.ProductName LIKE '%Mountain Bike'
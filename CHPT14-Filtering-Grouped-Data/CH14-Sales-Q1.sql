SELECT Vendors.VendName, AVG(Product_Vendors.DaysToDeliver) AS AverageNumDays
FROM Vendors
INNER JOIN Product_Vendors
    ON Vendors.VendorID=Product_Vendors.VendorID
GROUP BY Vendors.VendName
HAVING AVG(Product_Vendors.DaysToDeliver) >=
    (SELECT AVG(Product_Vendors.DaysToDeliver) AS AvgTot
    FROM Product_Vendors)
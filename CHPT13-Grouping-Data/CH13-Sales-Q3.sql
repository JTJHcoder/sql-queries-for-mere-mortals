SELECT Vendors.VendName, COUNT(Product_Vendors.ProductNumber) AS NumOfProductsSold
FROM Vendors
INNER JOIN Product_Vendors
    ON Vendors.VendorID=Product_Vendors.VendorID
GROUP BY Vendors.VendName
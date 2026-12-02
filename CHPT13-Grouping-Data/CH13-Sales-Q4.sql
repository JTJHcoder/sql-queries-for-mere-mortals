SELECT Vendors.VendName, 
    (SELECT COUNT(Product_Vendors.ProductNumber) 
    FROM Product_Vendors 
    WHERE Product_Vendors.VendorID=Vendors.VendorID) AS NumOfProductSold
FROM Vendors
ORDER BY Vendors.VendName

/*
If i want include null entries in the count then COUNT(*)
*/
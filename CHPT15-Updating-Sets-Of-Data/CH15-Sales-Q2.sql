UPDATE Products 
SET RetailPrice = ROUND(1.35 * 
(SELECT DISTINCT WholesalePrice 
FROM Product_Vendors 
WHERE Product_Vendors.ProductNumber = Products.ProductNumber 
AND WholesalePrice = 
    (SELECT MAX(WholesalePrice) 
    FROM Product_Vendors 
    WHERE Product_Vendors.ProductNumber = Products.ProductNumber)), 0) -- end of the round funct

WHERE RetailPrice < 1.35 * --This where is for the UPDATE query we only update those not updated i guess it the point
    (SELECT DISTINCT WholesalePrice 
    FROM Product_Vendors    
    WHERE Product_Vendors.ProductNumber = Products.ProductNumber 
    AND WholesalePrice = 
        (SELECT MAX(WholesalePrice) 
        FROM Product_Vendors 
        WHERE Product_Vendors.ProductNumber = Products.ProductNumber)
    ) 
    AND CategoryID = 1 ; -- Additional condition for the update query
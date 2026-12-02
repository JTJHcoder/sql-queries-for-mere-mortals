SELECT Vendors.VendName, AVG(Product_Vendors.DaysToDeliver) AS AverageNumOfDays
FROM Product_Vendors
INNER JOIN Vendors
    ON Product_Vendors.VendorID=Vendors.VendorID
GROUP BY Vendors.VendName 

/*
Group by asks the question under what set of values do i perform this avg or aggregate function on. 
So in this case we average each group of set of vendName.

Subsequenly HAVING clause can then help to filter out the set of things we want to group by. 
e.g like ohh we only want sets of vendors that are Start with "A" for example.

Contrast this with ORDER BY which just sorts right like in order. Group is asking okay 
what are the subsets of things I want to classify and what function to perform under each category.

Here we ignore null values though.

*/
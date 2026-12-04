SELECT COUNT(SingleProductO.OrderNumber) AS NumSingleProductO
FROM 
    (SELECT Order_Details.OrderNumber
    FROM Order_Details
    GROUP BY Order_Details.OrderNumber
    HAVING COUNT(Order_Details.ProductNumber)=1) AS SingleProductO

/*
The Having clause can use any column that is within the from clause. Here we only group the order numbers
that have count of product = 1


Then the outer query Counts these number of rows.
*/
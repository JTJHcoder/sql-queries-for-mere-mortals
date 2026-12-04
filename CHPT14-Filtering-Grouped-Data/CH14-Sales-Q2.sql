/*
Sol took from the model ans. Woah tough qn
*/

SELECT Products.ProductName, SUM(Order_Details.QuotedPrice * Order_Details.QuantityOrdered) AS TotalSales
FROM Products 
INNER JOIN Order_Details 
  ON Products.ProductNumber = Order_Details.ProductNumber
GROUP BY Products.CategoryID, Products.ProductName
HAVING (SUM(Order_Details.QuotedPrice * Order_Details.QuantityOrdered) >
    (SELECT AVG(SumCategory)
    FROM       
        (SELECT P2.CategoryID, SUM(OD2.QuotedPrice * OD2.QuantityOrdered) AS SumCategory
        FROM Products AS P2 
        INNER JOIN    Order_Details AS OD2 
            ON P2.ProductNumber = OD2.ProductNumber
        GROUP BY P2.CategoryID, P2.ProductNumber) AS S
    WHERE S.CategoryID = Products.CategoryID
    GROUP BY S.CategoryID));

/*
According to AI. 
 
============================================================================
   EXPLANATORY NOTES
   ============================================================================
   * GOAL:
     - Find products whose total sales beat the average product sales within 
       their own category.

   * EXECUTION FLOW (Inside -> Out):
     1. Innermost Subquery (S): Calculates total sales per individual product 
        first, keeping CategoryID attached to tag its group.
     2. Middle Subquery: Averages those product totals for just one category.
     3. Outer Query: Calculates each product's total sales and keeps only those 
        that beat their category's average.

   * KEY CONCEPTS & TRICKY PARTS:
     - Why two subqueries? SQL forbids nesting aggregates like AVG(SUM(...)). 
       Subquery 'S' must calculate the SUM first before the next layer can AVG it.
     - Inner GROUP BY (P2.CategoryID, P2.ProductNumber): ProductNumber separates 
       each product's sales; CategoryID labels which category the total belongs to.
     - Outer GROUP BY (P.CategoryID, P.ProductName): CategoryID must be included 
       (even though it is not in SELECT) so the HAVING subquery can match 
       S.CategoryID = P.CategoryID.
     - HAVING vs. WHERE: WHERE filters raw rows before math; HAVING filters 
       grouped results after SUM() is calculated.
   ============================================================================ */

/*
We need the group by category, product 
so that it only sums the sales for a single product in a single category. 
Order no matter

Then for the outer one we find the avg of all products in a single category.

So even if its not being selected group by is still needed to specify the grouping to do
agrreegate func. Reason so roundabout is also cause we cant nest aggregate directly
AVG(SUM()) for example is not allowed.
*/
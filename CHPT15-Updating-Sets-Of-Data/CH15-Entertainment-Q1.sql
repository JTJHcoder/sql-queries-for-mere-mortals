UPDATE    Engagements
SET              ContractPrice = ROUND(ContractPrice * 0.98, 0)
WHERE     (CustomerID IN
              (SELECT     Engagements.CustomerID
               FROM          Engagements
               WHERE      (Engagements.StartDate <= '10/31/2012') 
                 AND (Engagements.EndDate >= '10/1/2012')
               GROUP BY Engagements.CustomerID
               HAVING      SUM(Engagements.ContractPrice) > 3000));

-- We WHERE by customerID in the where since that is the entry in the Engagements table.
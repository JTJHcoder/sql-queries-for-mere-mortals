SELECT Agents.AgtFirstName,Agents.AgtLastName,
    SUM(Engagements.ContractPrice) AS TotContractPrice, 
    SUM(Engagements.ContractPrice*Agents.CommissionRate) AS TotComission
FROM Agents
INNER JOIN Engagements
    ON Agents.AgentID=Engagements.AgentID
GROUP BY Agents.AgtFirstName, Agents.AgtLastName
HAVING SUM(Engagements.ContractPrice*Agents.CommissionRate) > 1000
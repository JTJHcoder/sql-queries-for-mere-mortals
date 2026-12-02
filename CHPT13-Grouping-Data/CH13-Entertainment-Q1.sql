SELECT Agents.AgtFirstName, Agents.AgtLastName, SUM(Engagements.ContractPrice) AS TotalContractPrice, 
    SUM(Engagements.ContractPrice*Agents.CommissionRate) AS TotalCommission
FROM Agents
INNER JOIN Engagements
    ON Agents.AgentID=Engagements.AgentID
GROUP BY Agents.AgtFirstName, Agents.AgtLastName
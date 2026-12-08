UPDATE    Agents
SET          CommissionRate = CommissionRate + 0.005
WHERE     (AgentID IN
            (SELECT     AgentID
             FROM          Engagements
             GROUP BY AgentID
             HAVING      SUM(ContractPrice) > 20000));



/*
UPDATE Agents
SET CommissionRate = (1.05*CommissionRate)
WHERE AgentID IN (
    SELECT Agents.AgentID
    FROM Agents INNER JOIN Engagements ON Agents.AgentID = Engagements.AgentID
    GROUP BY Agents.AgentID
    HAVING SUM(Engagements.ContractPrice) > 20000
)

My attempt seems doable. Ahhh but then dont need the agents table actually in the subquery
since engagements alone is enough.
*/ 
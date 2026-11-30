SELECT Engagements.EngagementNumber
FROM Engagements
WHERE Engagements.ContractPrice >= (
    SELECT AVG(Engagements.ContractPrice)
    FROM Engagements
)
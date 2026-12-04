SELECT Entertainers.EntertainerID, Entertainers.EntStageName
FROM Entertainers
WHERE Entertainers.EntertainerID IN
    (SELECT E1.EntertainerID
    FROM Engagements AS E1
    INNER JOIN Engagements AS E2
        ON E1.EntertainerID = E2.EntertainerID --Same entertainer
    WHERE E1.EngagementNumber<>E2.EngagementNumber -- Different engagements within a single entertainer
        AND (E1.StartDate<=E2.EndDate AND E1.EndDate>=E2.StartDate) -- Overlap result
    GROUP BY E1.EntertainerID
    HAVING COUNT(*)>2) 
/*
Doesnt rly make a difference here COUNT(*) or COUNT(EntertainerID) since unlikely null will appear.
Inner joins and the date filtering will remove most of the null
*/
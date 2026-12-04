SELECT Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName,
    AVG(Bowler_Scores.RawScore) AS AverageScore
FROM Bowlers
INNER JOIN Bowler_Scores
    ON Bowlers.BowlerID=Bowler_Scores.BowlerID
GROUP BY Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName
HAVING AVG(Bowler_Scores.RawScore) > 
    (SELECT AVG(BS2.RawScore)
    FROM Bowler_Scores AS BS2)
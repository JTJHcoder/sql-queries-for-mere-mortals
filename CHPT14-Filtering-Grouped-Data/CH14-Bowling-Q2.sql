SELECT Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName,
    AVG(Bowler_Scores.RawScore) AS AverageScore
FROM Bowlers
INNER JOIN Bowler_Scores
    ON Bowlers.BowlerID=Bowler_Scores.BowlerID --This gives all the bowler scores data for each bowler spanning multiple rows
GROUP BY Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName
HAVING AVG(Bowler_Scores.RawScore) > 155
SELECT Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName, 
    AVG(Bowler_Scores.RawScore) AS AverageScore
FROM Bowlers
INNER JOIN Bowler_Scores
    ON Bowlers.BowlerID=Bowler_Scores.BowlerID
GROUP BY Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName
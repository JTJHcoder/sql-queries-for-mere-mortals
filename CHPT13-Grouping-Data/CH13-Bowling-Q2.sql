SELECT Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName,
    AVG(Bowler_Scores.RawScore) AS Average, 
    CAST(ROUND(0.90*(200-AVG(Bowler_Scores.RawScore)),0) AS int) AS Handicap
FROM Bowlers
INNER JOIN Bowler_Scores
    ON Bowlers.BowlerID=Bowler_Scores.BowlerID
GROUP BY  Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName
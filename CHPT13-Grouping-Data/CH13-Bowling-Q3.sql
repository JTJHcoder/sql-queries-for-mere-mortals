SELECT Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName,
    (SELECT MAX(Bowler_Scores.RawScore)
    FROM Bowler_Scores
    WHERE Bowler_Scores.BowlerID = Bowlers.BowlerID) AS HighestRawScore
FROM Bowlers
ORDER BY Bowlers.BowlerFirstName, Bowlers.BowlerMiddleInit, Bowlers.BowlerLastName
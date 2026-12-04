SELECT COUNT(*)
FROM 

(SELECT Bowlers.BowlerID, Teams.TeamID, Bowler_Scores.RawScore
FROM Teams
INNER JOIN Bowlers
    ON Teams.CaptainID=Bowlers.BowlerID
INNER JOIN Bowler_Scores
    ON Bowlers.BowlerID=Bowler_Scores.BowlerID) 
AS Capt

GROUP BY Capt.BowlerID, Capt.TeamID
HAVING MAX(Capt.RawScore) >
(SELECT MAX(BS2.RawScore)
FROM Bowler_Scores AS BS2
INNER JOIN Bowlers AS B2
    ON B2.BowlerID = BS2.BowlerID
WHERE Capt.TeamID = B2.TeamID
    AND B2.BowlerID<>Capt.BowlerID)


/*
"Is the captain's personal best higher than every teammate's personal best?"
According to Google AI this seems to be what the question is asking


Still dont really get thoguh prob look at the model sol later.
*/

--Solution by the book
/*
SELECT     Teams.TeamID, Bowlers.BowlerID, Bowlers.BowlerFirstName, Bowlers.BowlerLastName, MAX(Bowler_Scores.RawScore) 
                      AS MaxOfRawScore
FROM         Bowlers INNER JOIN
                      Bowler_Scores ON Bowlers.BowlerID = Bowler_Scores.BowlerID INNER JOIN
                      Teams ON Bowlers.BowlerID = Teams.CaptainID
GROUP BY Teams.TeamID, Bowlers.BowlerID, Bowlers.BowlerFirstName, Bowlers.BowlerLastName
HAVING      (MAX(Bowler_Scores.RawScore) >
                          (SELECT     MAX(RawScore)
                            FROM          (Teams AS T2 INNER JOIN
                                                   Bowlers AS B2 ON T2.TeamID = B2.TeamID) INNER JOIN
                                                   Bowler_Scores ON B2.BowlerID = Bowler_Scores.BowlerID
                            WHERE      T2.TeamID = Teams.TeamID AND B2.BowlerID <> Bowlers.BowlerID));
*/
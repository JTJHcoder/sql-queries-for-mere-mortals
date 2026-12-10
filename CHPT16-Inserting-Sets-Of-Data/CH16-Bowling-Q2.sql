--Lost here too.
INSERT INTO Tournaments
                      (TourneyID, TourneyDate, TourneyLocation)
SELECT     TourneyID + 25 AS Expr1, DateAdd(d, 728, TourneyDate) AS Expr2, TourneyLocation
FROM         Tournaments
WHERE     (TourneyDate BETWEEN '1/1/2012' AND '12/31/2012');

INSERT INTO Tourney_Matches
                      (TourneyID, Lanes, OddLaneTeamID, EvenLaneTeamID)
SELECT     TourneyID + 25 AS NewTourneyID, Lanes, OddLaneTeamID, EvenLaneTeamID
FROM         Tourney_Matches;

/*
Hmmm not sure what the Expr1 and Expr2 means hmm the +25 is to add to the tourneyID.
But the +728 hmmm idk what that is for.
*/
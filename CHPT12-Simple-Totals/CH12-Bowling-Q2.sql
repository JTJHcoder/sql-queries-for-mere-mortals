SELECT Tournaments.TourneyLocation
FROM Tournaments
WHERE TourneyDate = (
    SELECT MIN(TourneyDate)
    FROM Tournaments
)
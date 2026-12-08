UPDATE Bowlers
SET BowlerCity =                      
    (SELECT City
    FROM WAZips
    WHERE Bowlers.BowlerZip = WAZips.ZIP), 
    BowlerState =
    (SELECT State
    FROM WAZips
    WHERE Bowlers.BowlerZip = WAZips.ZIP)
WHERE (BowlerCity <>
    (SELECT City
    FROM WAZips
    WHERE Bowlers.BowlerZip = WAZips.ZIP)) OR
    (BowlerState <>
    (SELECT State
    FROM WAZips
    WHERE Bowlers.BowlerZip = WAZips.ZIP));

/*
Not sure where the WAZips come from prob from a previous query.
*/
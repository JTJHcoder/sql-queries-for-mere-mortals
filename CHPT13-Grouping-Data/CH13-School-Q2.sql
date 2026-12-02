SELECT Staff.StfFirstName,Staff.StfLastname,COUNT(Classes.ClassID) AS ClassCount
FROM Staff
INNER JOIN Faculty_Classes
    ON Staff.StaffID=Faculty_Classes.StaffID
INNER JOIN Classes
    ON Faculty_Classes.ClassID=Classes.ClassID
GROUP BY Staff.StfFirstName, Staff.StfLastname

/*
This ignores teachers that have no class to teach. Empty entries.
*/
SELECT Staff.StfFirstName,Staff.StfLastname,
(SELECT COUNT(Classes.ClassID) 
FROM Classes
INNER JOIN Faculty_Classes
    ON Classes.ClassID=Faculty_Classes.ClassID
WHERE Faculty_Classes.StaffID=Staff.StaffID) AS NumClass
FROM Staff
ORDER BY Staff.StfFirstName,Staff.StfLastname

/*
We include the ones with no entry or null as count of 0. 

If we want to include null then use COUNT(*).
*/
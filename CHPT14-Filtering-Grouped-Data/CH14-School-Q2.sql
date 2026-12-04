SELECT Staff.StfFirstName,Staff.StfLastname,
    (SELECT COUNT(Classes.ClassID)
    FROM Classes
    INNER JOIN Faculty_Classes
        ON Classes.ClassID=Faculty_Classes.ClassID
    WHERE Staff.StaffID = Faculty_Classes.StaffID
    ) AS ClassCount
FROM Staff
WHERE
    (SELECT COUNT(C2.ClassID)
    FROM Classes AS C2   
    INNER JOIN Faculty_Classes AS FC2
        ON FC2.ClassID = C2.ClassID
    WHERE FC2.StaffID = Staff.StaffID
    ) < 3

/*
I am only referencing a single staff table here. the same staff table for all.

The inner join is within the subquery and also cause count converts and empty inner join result to 
an entry value of 0 so it has a row in the end. Therefore this accounts for it.
*/
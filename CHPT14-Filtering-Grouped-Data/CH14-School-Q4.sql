SELECT Faculty.StaffID, Faculty.Title,COUNT(Classes.ClassID) AS ClassesUnderStaff
FROM Classes
INNER JOIN Faculty_Classes
    ON Classes.ClassID=Faculty_Classes.ClassID
INNER JOIN Faculty
    ON Faculty_Classes.StaffID = Faculty.StaffID
GROUP BY Faculty.StaffID, Faculty.Title
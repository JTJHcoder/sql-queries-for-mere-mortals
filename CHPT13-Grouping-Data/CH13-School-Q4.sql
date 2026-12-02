SELECT Staff.StfFirstName,Staff.StfLastname,COUNT(Classes.ClassID) AS ClassCount
FROM Staff
LEFT OUTER JOIN Faculty_Classes
    ON Staff.StaffID=Faculty_Classes.StaffID
LEFT OUTER JOIN Classes
    ON Faculty_Classes.ClassID=Classes.ClassID
GROUP BY Staff.StfFirstName, Staff.StfLastname

/*
In this case we dont filter out rows where the staff has no classes. As we use outer join
Therefore we can get COUNT of null entries.

If i use count(*) then it includes null entries so classCount is 1 instead of 0.
*/
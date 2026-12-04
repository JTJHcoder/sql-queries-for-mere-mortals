SELECT Categories.CategoryDescription, COUNT(Pcat.StaffID) AS NumOfProf
FROM Categories
LEFT OUTER JOIN
    (SELECT Faculty.StaffID,Faculty_Categories.CategoryID
    FROM Faculty_Categories
    FULL OUTER JOIN Faculty
        ON Faculty_Categories.StaffID=Faculty.StaffID
    WHERE Faculty.Title = 'Professor')  
    AS PCat --Gives only professor categories

    ON Categories.CategoryID=PCat.CategoryID
GROUP BY Categories.CategoryDescription 
HAVING COUNT(Pcat.StaffID) < 3

/*
Ensure that all categories are present with the left outer join
*/
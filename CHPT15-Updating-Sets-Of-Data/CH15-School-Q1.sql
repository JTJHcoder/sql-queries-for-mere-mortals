UPDATE    Staff
SET              Salary = ROUND(Salary * 1.05, 0)
WHERE     (StaffID IN
                          (SELECT     StaffID
                            FROM          Faculty
                            WHERE      Faculty.Status = 'Full Time' AND Faculty.Tenured = 1));


/*
Notice how in update there is no dot cause we always only update one table. under UPDATE
So every column is under that. no point dotting.


UPDATE Staff
SET Salary = ROUND(1.05*Salary,0)
WHERE StaffID IN (
    SELECT Faculty.StaffID
    FROM Faculty
    WHERE Faculty.Status = 'Full Time'
        AND Faculty.Tenured = 1
)

^^ My solution Generally seems right but take note of ROUND.
*/
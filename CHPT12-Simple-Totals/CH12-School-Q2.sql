SELECT Staff.StfLastname, Staff.StfFirstName
FROM Staff
WHERE Staff.DateHired = (
    SELECT MIN(Staff.DateHired)
    FROM Staff
)
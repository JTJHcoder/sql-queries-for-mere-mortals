INSERT INTO Students
                      (StudFirstName, StudLastName, StudStreetAddress, StudCity, StudState, StudZipCode, StudAreaCode, StudPhoneNumber)
SELECT     StfFirstName, StfLastname, StfStreetAddress, StfCity, StfState, StfZipCode, StfAreaCode, StfPhoneNumber
FROM         Staff
WHERE     (StfFirstName = 'Tim') AND (StfLastname = 'Smith');

/*
Seems like only the common columns were listed. Things like birthday are left out.

INSERT INTO Students
    (StudFirstName,StudLastName,StudStreetAddress,
    StudCity,StudCity,StudState,StudZipCode,StudAreaCode,
    StudPhoneNumber,StudBirthDate,StudGender,StudGender,
    StudMaritalStatus,StudMajor)
    SELECT StfFirstName,StfLastName,StfStreetAddress, 
        StfCity,StfCity,StfState,StfZipCode,StfAreaCode,
        StfPhoneNumber,
    FROM Staff
    WHERE StfFirstName='Tim' AND StfLastname='Smith'
*/
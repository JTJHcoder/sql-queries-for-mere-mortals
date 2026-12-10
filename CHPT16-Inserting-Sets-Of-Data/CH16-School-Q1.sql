INSERT INTO Students
                      (StudFirstName, StudLastName, StudStreetAddress, StudCity, StudState, StudZipCode, StudAreaCode, StudPhoneNumber)
SELECT     'Angel' AS StudFirstName, StudLastName, StudStreetAddress, StudCity, StudState, StudZipCode, StudAreaCode, StudPhoneNumber
FROM         Students
WHERE     (StudFirstName = 'John') AND (StudLastName = 'Kennedy');


/*
Not sure if the AS is neccessary I think its not needed.


INSERT INTO Students
    (StudFirstName,StudLastName,StudStreetAddress,
    StudCity,StudState,StudZipCode,StudAreaCode,
    StudPhoneNumber,StudBirthDate,StudGender,
    StudMaritalStatus,StudMajor)
    SELECT ('Angel','Kennedy')
    FROM Students
    WHERE StudFirstName='John' AND StudLastName = 'Kennedy'
*/
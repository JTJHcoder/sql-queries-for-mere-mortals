INSERT INTO Customers
                      (CustFirstName, CustLastName, CustStreetAddress, CustCity, CustState, CustZipCode, CustPhoneNumber)
SELECT     AgtFirstName, AgtLastName, AgtStreetAddress, AgtCity, AgtState, AgtZipCode, AgtPhoneNumber
FROM         Agents
WHERE     (AgtFirstName = 'Marianne') AND (AgtLastName = 'Wier');


/*
Hmm I guess close enough but 
seems like we ignore all of the key values and assume it will handle itself. Like AgentID, CustomerID

NOT SURE why we dont just use literal value to insert the name also.

INSERT INTO Customers
    (CustFirstName,CustLastName,CustStreetAddress,
    CustCity, CustState, CustZipCode,CustPhoneNumber)
    SELECT 
    FROM Agents
*/
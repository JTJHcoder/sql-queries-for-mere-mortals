INSERT INTO Customers
                      (CustFirstName, CustLastName, CustStreetAddress, CustCity, CustState, CustZipCode, CustAreaCode, CustPhoneNumber)
VALUES     ('Mary', 'Baker', '7834 W 32nd Ct', 'Bothell', 'WA', '98011', 425, '555-9876');



/*
Looks right but i guess right now it doesnt set to auto-increment. typically would work though.
My sol below also seems close enough.


INSERT INTO Customers
    (CustFirstName,CustLastName,CustStreetAddress,
    CustCity,CustState,CustState,
    CustZipCode,CustAreaCode,CustPhoneNumber)
VALUES 
    ('Baker','Mary','7834 W 32nd Ct.,Botbell',
    'WA', 98011, 425, '555-9876')
*/
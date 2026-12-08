UPDATE    Staff
SET              StfAreaCode = '360'
WHERE     (StfZipCode IN ('98270', '98271'));

/*
UPDATE Staff
SET StfAreaCode = 360
WHERE StfZipCode = 98270 OR StfZipCode = 98271

I guess cause the data type records it as string maybe thats why
*/
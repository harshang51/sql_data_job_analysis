create table employee(
    EmpID INT,
    FirstName VARCHAR,
    LastName CHAR,
    StartDate VARCHAR,
    ExitDate VARCHAR,
    Title VARCHAR,
    ADEmail VARCHAR
);

SELECT FirstName
from employeeINSERT INTO employee (
    empid,
    firstname,
    lastname,
    startdate,
    exitdate,
    title,
    ademail
  )

LIMIT 10;
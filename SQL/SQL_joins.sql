CREATE TABLE Employees1 (
    EmployeeID INT,
    FirstName VARCHAR(50),
    DepartmentID INT,
    Salary INT,
    ManagerID INT
);

INSERT INTO Employees1 VALUES
(1, 'Rahul', 10, 60000, NULL),
(2, 'Amit', 20, 75000, 1),
(3, 'Priya', 10, 80000, 1),
(4, 'Neha', 30, 45000, 2),
(5, 'Karan', NULL, 50000, 2),
(6, 'Sneha', 40, 90000, 1),
(7, 'Raj', 20, 65000, 2);

select * from employees1;



CREATE TABLE Departments1 (
    DepartmentID INT,
    DepartmentName VARCHAR(50)
);

INSERT INTO Departments1 VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance'),
(50, 'Marketing'),
(60, 'Operations');

select * from departments1;


SELECT
    e.EmployeeID,
    e.FirstName,
    d.DepartmentName
FROM Employees1 e
INNER JOIN Departments1 d
    ON e.DepartmentID = d.DepartmentID;


SELECT
    e.EmployeeID,
    e.FirstName,
    d.DepartmentName
FROM Employees1 e
LEFT JOIN Departments1 d
    ON e.DepartmentID = d.DepartmentID;


SELECT
    e.FirstName,
    d.DepartmentName
FROM Employees1 e
RIGHT JOIN Departments1 d
    ON e.DepartmentID = d.DepartmentID;


SELECT
    e.EmployeeID,
    e.FirstName,
    d.DepartmentName
FROM Employees1 e
FULL OUTER JOIN Departments1 d
    ON e.DepartmentID = d.DepartmentID;



SELECT
    e.FirstName,
    d.DepartmentName
FROM Employees1 e
CROSS JOIN Departments1 d;
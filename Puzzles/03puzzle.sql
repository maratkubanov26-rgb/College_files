use puzzles;

CREATE TABLE if not exists EmployeePayRecord (
    EmployeeID  INT auto_increment not null,
    FiscalYear  INT not null,
    primary key (EmployeeID, FiscalYear),
    StartDate   DATE not null,
    EndDate     DATE CHECK (EndDate >= StartDate),
    PayRate     decimal(10,2) not null CHECK (PayRate > 0)
);
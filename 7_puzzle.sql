CREATE TABLE Candidates (
    CandidateID INT NOT NULL,
    Description VARCHAR(50) NOT NULL
);

INSERT INTO Candidates (CandidateID, Description)
VALUES
    (1001, 'Geologist'),
    (1001, 'Astrogator'),
    (1001, 'Biochemist'),
    (1001, 'Technician'),
    (2002, 'Surgeon'),
    (2002, 'Machinist'),
    (2002, 'Geologist'),
    (3003, 'Geologist'),
    (3003, 'Astrogator'),
    (4004, 'Selenologist');


CREATE TABLE Requirements (
    Description VARCHAR(50) NOT NULL
);

INSERT INTO Requirements (Description)
VALUES
    ('Geologist'),
    ('Astrogator'),
    ('Technician');

-- =====================================================================
-- UniHustle  |  Apache Derby (Java DB) schema
-- Database : unihustleDB   User/Password : app / app
-- Run in NetBeans: Services > Databases > jdbc:derby://localhost:1527/unihustleDB
--                  > right click > Execute Command...  (paste & Run, or "Run File")
-- =====================================================================

-- (Optional) Uncomment to reset everything, in this order:
-- DROP TABLE JobApplication;
-- DROP TABLE JobVacancy;
-- DROP TABLE Status;
-- DROP TABLE JobType;
-- DROP TABLE JobApprove;
-- DROP TABLE Employer;
-- DROP TABLE Employee;
-- DROP TABLE Admin;

CREATE TABLE Admin (
    adminID     INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    password    VARCHAR(255) NOT NULL,          -- stores PBKDF2 hash (too long for varchar(50))
    adminName   VARCHAR(200) NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE,
    photo       BLOB(2M),                       -- profile picture (max 2 MB), NULL = no picture
    photoType   VARCHAR(50),                    -- e.g. image/png
    PRIMARY KEY (adminID)
);

CREATE TABLE Employee (
    employeeID   INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    employeeName VARCHAR(120) NOT NULL,
    password     VARCHAR(255) NOT NULL,
    email        VARCHAR(255) NOT NULL UNIQUE,
    photo        BLOB(2M),                      -- profile picture (max 2 MB), NULL = no picture
    photoType    VARCHAR(50),                   -- e.g. image/png
    PRIMARY KEY (employeeID)
);

CREATE TABLE Employer (
    employerID   INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    employerName VARCHAR(120) NOT NULL,
    password     VARCHAR(255) NOT NULL,
    email        VARCHAR(255) NOT NULL UNIQUE,
    photo        BLOB(2M),                      -- profile picture (max 2 MB), NULL = no picture
    photoType    VARCHAR(50),                   -- e.g. image/png
    PRIMARY KEY (employerID)
);

CREATE TABLE JobType (
    jobTypeID   INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    description VARCHAR(30) NOT NULL,
    PRIMARY KEY (jobTypeID)
);

CREATE TABLE JobApprove (
    jobApproveID INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    description  VARCHAR(30) NOT NULL,
    PRIMARY KEY (jobApproveID)
);

CREATE TABLE Status (
    statusID    INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    description VARCHAR(120) NOT NULL,
    PRIMARY KEY (statusID)
);

CREATE TABLE JobVacancy (
    jobID          INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    adminID        INTEGER,                       -- admin who approved/rejected (NULL while pending)
    employerID     INTEGER NOT NULL,
    jobTypeID      INTEGER NOT NULL,
    jobApproveID   INTEGER NOT NULL DEFAULT 1,    -- 1 = Pending
    location       VARCHAR(100) NOT NULL,
    jobTitle       VARCHAR(255) NOT NULL,
    salary         VARCHAR(50)  NOT NULL,         -- added: the UI shows pay (e.g. RM 9.50 / hour)
    jobDescription VARCHAR(1000) NOT NULL,
    postDate       DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (jobID),
    FOREIGN KEY (adminID)      REFERENCES Admin(adminID),
    FOREIGN KEY (employerID)   REFERENCES Employer(employerID) ON DELETE CASCADE,
    FOREIGN KEY (jobTypeID)    REFERENCES JobType(jobTypeID),
    FOREIGN KEY (jobApproveID) REFERENCES JobApprove(jobApproveID)
);

CREATE TABLE JobApplication (
    applicationID INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1),
    employeeID    INTEGER NOT NULL,
    jobID         INTEGER NOT NULL,
    statusID      INTEGER NOT NULL DEFAULT 1,     -- 1 = Pending
    PRIMARY KEY (applicationID),
    FOREIGN KEY (employeeID) REFERENCES Employee(employeeID) ON DELETE CASCADE,
    FOREIGN KEY (jobID)      REFERENCES JobVacancy(jobID)    ON DELETE CASCADE,
    FOREIGN KEY (statusID)   REFERENCES Status(statusID),
    CONSTRAINT uq_employee_job UNIQUE (employeeID, jobID)   -- one application per job
);

-- ---------- Lookup data (IDs MUST be 1,2,3... in this order) ----------
INSERT INTO JobApprove (description) VALUES ('Pending');      -- 1
INSERT INTO JobApprove (description) VALUES ('Approved');     -- 2
INSERT INTO JobApprove (description) VALUES ('Rejected');     -- 3

INSERT INTO Status (description) VALUES ('Pending');          -- 1
INSERT INTO Status (description) VALUES ('Accepted');         -- 2
INSERT INTO Status (description) VALUES ('Rejected');         -- 3

INSERT INTO JobType (description) VALUES ('Part-Time');
INSERT INTO JobType (description) VALUES ('Freelance / Gig');
INSERT INTO JobType (description) VALUES ('Internship');
INSERT INTO JobType (description) VALUES ('Remote');
INSERT INTO JobType (description) VALUES ('Event / Temporary');

-- The default admin account (admin@unihustle.com / admin123) is created
-- automatically on first startup by AppInitListener (password must be hashed in Java).

-- IST 270 Week 13, In-Class Workshop

-- Part 1: Inspect the starting rows
SELECT * FROM Tutors ORDER BY TutorID;      -- 2 tutors: Grace Hopper, Alan Turing
SELECT * FROM Students ORDER BY StudentID;  -- 3 students: Ada, Katherine, Marie

-- Part 2: Insert a tutor with the pgAdmin data editor
-- added Dorothy Vaughan, dorothy@example.com
SELECT * FROM Tutors ORDER BY TutorID;

-- Part 3: Insert a tutor with SQL
INSERT INTO Tutors (FirstName, LastName, Email)
VALUES ('Annie', 'Easley', 'annie@example.com');

SELECT * FROM Tutors ORDER BY TutorID;

-- Part 4: Insert several students at once
INSERT INTO Students (FirstName, LastName, Major) VALUES
('Mary', 'Jackson', 'Mathematics'),
('Mae', 'Jemison', 'Engineering');

SELECT * FROM Students
WHERE (FirstName = 'Mary' AND LastName = 'Jackson')
   OR (FirstName = 'Mae'  AND LastName = 'Jemison');

-- Part 5: (FAIL test)
INSERT INTO Tutors (FirstName, LastName, Email)
VALUES ('New', 'Tutor', 'grace@navy.mil');

-- Part 6: Update and delete safely
-- 6.1 Find Katherine Johnson's actual StudentID
SELECT * FROM Students
WHERE FirstName = 'Katherine' AND LastName = 'Johnson';

-- Katherine's StudentID is 2. I checked and then updated it
SELECT * FROM Students WHERE StudentID = 2;

UPDATE Students
SET Major = 'Applied Mathematics'
WHERE StudentID = 2;

SELECT * FROM Students
WHERE FirstName = 'Katherine' AND LastName = 'Johnson';

-- 6.2 Find Marie Curie's StudentID
SELECT * FROM Students
WHERE FirstName = 'Marie' AND LastName = 'Curie';

-- Marie's StudentID was 3. I checked and deleted it
SELECT * FROM Students WHERE StudentID = 3;

DELETE FROM Students
WHERE StudentID = 3;

SELECT * FROM Students ORDER BY StudentID;

-- Part 7: Workshop challenge
-- Check the parent tables' IDs first
SELECT * FROM Tutors ORDER BY TutorID;
SELECT * FROM Students ORDER BY StudentID;

-- Subjects
INSERT INTO Subjects (SubjectName) VALUES
('Database Design'),
('Python'),
('Calculus');

SELECT * FROM Subjects ORDER BY SubjectID;
-- Result: 1 = Database Design, 2 = Python, 3 = Calculus

INSERT INTO TutorSubjects (TutorID, SubjectID) VALUES
(1, 1),
(1, 2),
(2, 3);

SELECT * FROM TutorSubjects ORDER BY TutorID, SubjectID;

INSERT INTO Appointments (AppointmentDateTime, Location, TutorID, StudentID) VALUES
('2026-11-16 14:00-05', 'Library Room 101', 1, 1),
('2026-11-17 10:30-05', 'Library Room 101', 2, 4);

SELECT * FROM Appointments ORDER BY AppointmentDateTime;

-- Questions: 

-- Q1: Which appointments are in a location I chose?
SELECT * FROM Appointments
WHERE Location = 'Library Room 101'
ORDER BY AppointmentDateTime;

-- Q2: Which SubjectIDs are linked to one tutor? Find the TutorID first.
SELECT TutorID FROM Tutors
WHERE FirstName = 'Grace' AND LastName = 'Hopper';

-- Grace's TutorID is 1
SELECT SubjectID FROM TutorSubjects
WHERE TutorID = 1
ORDER BY SubjectID;

-- Q3: Which students have Mathematics as their major?
SELECT * FROM Students
WHERE Major = 'Mathematics';

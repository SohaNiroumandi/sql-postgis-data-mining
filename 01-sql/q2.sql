-- Oracle (LiveSQL)
CREATE TABLE Enrollment ( 
    enrol_num INTEGER NOT NULL, 
    sid number NOT NULL, 
    className varchar(50) NOT NULL, 
    grade varchar(1) NOT NULL, 
    PRIMARY KEY(enrol_num)     
);

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(1, 123, 'Synthesis algorithms', 'A');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(2, 123, 'EDM synthesis', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(3, 123, 'MIDI controllers', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(4, 662, 'Sound mixing', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(5, 662, 'EDM synthesis', 'A');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(6, 662, 'Electronic Music Fundamentals', 'A');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(7, 662, 'MIDI controllers', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(8, 345, 'MIDI controllers', 'A');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(9, 345, 'Electronic Music Fundamentals', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(10, 345, 'EDM synthesis', 'A');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(11, 555, 'EDM synthesis', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(12, 555, 'Electronic Music Fundamentals', 'B');

INSERT INTO Enrollment(enrol_num, sid, className, grade) VALUES(13, 213, 'Electronic Music Fundamentals', 'A');

SELECT className, COUNT(className) AS Total_num 
FROM Enrollment 
GROUP BY className 
ORDER BY Total_num DESC;


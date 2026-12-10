-- Oracle (LiveSQL)
CREATE TABLE instructor_subject 
(subject_nu INTEGER NOT NULL, 
 ClassName CHAR(50) NOT NULL, 
 InstName CHAR(10) NOT NULL, 
 PRIMARY KEY(subject_nu));

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (1,'Aleph', 'MIDI controllers');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (2,'Aleph', 'Sound mixing');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (3,'Aleph', 'Synthesis algorithms');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (4,'Bit', 'EDM synthesis');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (5,'Bit', 'Electronic Music Fundamentals');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (6,'Bit', 'Sound mixing');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (7,'Bit', 'Sound mixing');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (8,'CRC', 'EDM synthesis');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (9,'CRC', 'Electronic Music Fundamentals');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (10,'Dat', 'MIDI controllers');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (11,'Dat', 'EDM synthesis');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (12,'Dat', 'Electronic Music Fundamentals');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (13,'Emscr', 'MIDI controllers');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (14,'Emscr', 'Synthesis algorithms');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (15,'Emscr', 'Electronic Music Fundamentals');

INSERT INTO instructor_subject (subject_nu, InstName, ClassName) VALUES (16,'Emscr', 'EDM synthesis');

SELECT InstName 
FROM instructor_subject 
WHERE ClassName IN ('Electronic Music Fundamentals', 'MIDI controllers', 'EDM synthesis') 
GROUP BY InstName 
HAVING COUNT(DISTINCT ClassName) = 3;


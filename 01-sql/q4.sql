-- Oracle (LiveSQL)
CREATE TABLE instructors ( 
  instructor_id INT, 
  instructor_name VARCHAR2(100), 
  hourly_rate NUMBER(10, 2) 
);

CREATE TABLE classes ( 
  class_id INT, 
  class_name VARCHAR2(100), 
  instructor_id INT, 
  student_count INT 
);

INSERT INTO instructors (instructor_id, instructor_name, hourly_rate) 
VALUES (1, 'Dat', 20.00);

INSERT INTO instructors (instructor_id, instructor_name, hourly_rate) 
VALUES (2, 'John', 18.50);

INSERT INTO instructors (instructor_id, instructor_name, hourly_rate) 
VALUES (3, 'Alice', 22.75);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (1, 'Electronic Music Fundamentals', 1, 20);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (2, 'EDM Synthesis', 1, 20);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (3, 'MIDI Controllers', 1, 15);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (4, 'Guitar Basics', 2, 30);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (5, 'Piano Lessons', 3, 25);

INSERT INTO classes (class_id, class_name, instructor_id, student_count) 
VALUES (6, 'Music Theory', 3, 18);

SELECT MAX(instructor_bonus) AS highest_bonus 
FROM ( 
  SELECT instructors.instructor_name, instructors.hourly_rate * SUM(classes.student_count) * 0.1 AS instructor_bonus 
  FROM instructors 
  JOIN classes ON instructors.instructor_id = classes.instructor_id 
  GROUP BY instructors.instructor_name, instructors.hourly_rate 
) bonus_table;


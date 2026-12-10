-- Oracle (LiveSQL)
CREATE TABLE project 
(nu INTEGER NOT NULL, 
 PID CHAR(10) NOT NULL, 
 Step INTEGER NOT NULL, 
 Status CHAR(10) NOT NULL, 
 PRIMARY KEY(nu));

 INSERT INTO project (nu, PID, Step, Status) VALUES (1, 'P100', 0, 'C');

 INSERT INTO project (nu, PID, Step, Status) VALUES (2, 'P100', 1, 'W');

 INSERT INTO project (nu, PID, Step, Status) VALUES (3, 'P100', 2, 'W');

 INSERT INTO project (nu, PID, Step, Status) VALUES (4, 'P201', 0, 'C');

 INSERT INTO project (nu, PID, Step, Status) VALUES (5, 'P201', 1, 'C');

 INSERT INTO project (nu, PID, Step, Status) VALUES (6, 'P333', 0, 'W');

 INSERT INTO project (nu, PID, Step, Status) VALUES (7, 'P333', 1, 'W');

 INSERT INTO project (nu, PID, Step, Status) VALUES (8, 'P333', 2, 'W');

 INSERT INTO project (nu, PID, Step, Status) VALUES (9, 'P333', 3, 'W');

SELECT PID AS p1 
FROM project  
WHERE Step = 0 AND Status = 'C' AND PID IN (SELECT PID FROM project WHERE Status = 'W' AND step = 1);


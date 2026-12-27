use online_course_platform;
INSERT INTO Category (category_id, name) 
VALUES
(1, 'Programming'),
(2, 'Web Development'),
(3, 'Data Science'),
(4, 'Databases'),
(5, 'Cybersecurity');
INSERT INTO User (user_id, name, email, role) 
VALUES
(1, 'Ahmed Ali', 'ahmed@gmail.com', 'instructor'),
(2, 'Sara Mahmoud', 'sara@gmail.com', 'instructor'),
(3, 'Omar Hassan', 'omar@gmail.com', 'student'),
(4, 'Mona Adel', 'mona@gmail.com', 'student'),
(5, 'Youssef Tarek', 'youssef@gmail.com', 'student'),
(6, 'Nour Ibrahim', 'nour@gmail.com', 'student');
INSERT INTO Course (course_id, title, price, category_id, user_id) 
VALUES
(1, 'Python Basics', 500, 1, 1),
(2, 'Java OOP', 650, 1, 1),
(3, 'SQL Fundamentals', 400, 4, 2),
(4, 'HTML & CSS', 300, 2, 2),
(5, 'Data Analysis', 750, 3, 1);
INSERT INTO Enrollment (user_id, course_id, enrollment_date, completion_percentage) VALUES
(3, 1, '2026-10-01', 100),
(3, 3, '2026-10-05', 50),
(4, 1, '2026-10-02', 80),
(5, 1, '2026-10-10', 20),
(6, 1, '2026-11-01', 30),
(6, 3, '2026-10-15', 90);
UPDATE Enrollment
SET completion_percentage = 75
WHERE user_id = 3 AND course_id = 3;
DELETE FROM Enrollment
WHERE user_id = 5 AND course_id = 2;


















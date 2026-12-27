USE online_course_platform;

-- List enrolled students with completion percentage above 60% ordered from highest to lowest.
SELECT u.name student_name, c.title course_title, e.completion_percentage
FROM Enrollment AS e
JOIN User AS u ON e.user_id = u.user_id
JOIN Course AS c ON e.course_id = c.course_id
WHERE e.completion_percentage > 60
ORDER BY e.completion_percentage DESC;

-- Show each student enrollment with category name and days since enrollment.
SELECT u.name student_name, c.title course_title, cat.name category_name, DATEDIFF(CURDATE(), e.enrollment_date) days_enrolled
FROM Enrollment AS e
JOIN User AS u ON e.user_id = u.user_id
JOIN Course AS c ON e.course_id = c.course_id
JOIN Category AS cat ON c.category_id = cat.category_id
WHERE u.role = 'student'
ORDER BY days_enrolled DESC;

-- Calculate total enrolled students and total revenue per course ordered by revenue.
SELECT c.title course_title, COUNT(e.user_id)  total_students, COUNT(e.user_id) * c.price total_revenue
FROM Course AS c
LEFT JOIN Enrollment AS e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title, c.price
ORDER BY total_revenue DESC;

-- Count courses and calculate average course price per category.
SELECT cat.name category_name, COUNT(c.course_id)  courses_count, AVG(c.price)  avg_price
FROM Category AS cat
JOIN Course AS c ON cat.category_id = c.category_id
GROUP BY cat.category_id, cat.name
ORDER BY courses_count DESC;

-- Find courses priced higher than the average price of all courses.
SELECT course_id, title, price
FROM Course AS c
WHERE price > (SELECT AVG(price) FROM Course)
ORDER BY price DESC;

-- Find courses that have no enrolled students yet.
SELECT course_id, title, price
FROM Course AS c
WHERE course_id NOT IN (SELECT course_id FROM Enrollment)
ORDER BY title ASC;
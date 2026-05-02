SELECT 
    i.full_name AS instructor_name,
    COUNT(c.course_id) AS total_courses
FROM Instructors i
LEFT JOIN Courses c 
    ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.full_name;
SELECT 
    c.course_name,
    COUNT(e.enrollment_id) * c.price AS total_revenue
FROM Courses c
LEFT JOIN Enrollments e 
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.price;
SELECT 
    s.full_name AS student_name,
    e.semester,
    COUNT(e.course_id) AS total_courses
FROM Students s
JOIN Enrollments e 
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name, e.semester
HAVING COUNT(e.course_id) >= 3;
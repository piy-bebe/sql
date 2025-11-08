-- Задание 1
SELECT n.number, l.letter
FROM numbers AS n, letters AS l;
-- Задание 1 / второй вариант
SELECT n.number, l.letter
FROM numbers AS n
CROSS JOIN letters AS l;

-- Задание 2
SELECT s.name
FROM students AS s
LEFT JOIN exams AS e ON (s.id = e.student_id)
WHERE
	e.student_id IS NULL;

-- Задание 3
UPDATE exams AS e
SET
	mark = mark - 1
FROM students AS s
WHERE
	e.student_id = s.id
	AND s.name = 'Иванов';


-- Задание 4
DELETE FROM exams AS e
USING students AS s
WHERE
	e.student_id = s.id
	AND
	s.name = 'Петров';

-- Задание 5
SELECT f1.name film1, f2.name film2, f1.duration
FROM films AS f1
INNER JOIN films AS f2 ON (f1.duration = f2.duration AND f1.name < f2.name);

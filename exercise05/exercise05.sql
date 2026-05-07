USE session03;

CREATE TABLE students05(
	id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);
SELECT * FROM students05;

CREATE TABLE teachers(
	id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);
SELECT * FROM teachers;

CREATE TABLE courses(
	id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description VARCHAR(150),
    price DECIMAL(10,2) NOT NULL,
    teacher_id INT,
		FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);
SELECT * FROM courses;

CREATE TABLE enrollments(
	id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
		FOREIGN KEY (student_id) REFERENCES students05(id),
        FOREIGN KEY (course_id) REFERENCES courses(id)
);
SELECT * FROM enrollments;
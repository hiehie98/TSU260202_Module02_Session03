CREATE DATABASE session03;
USE session03;

CREATE TABLE classes(
	class_id INT PRIMARY KEY,
    class_name VARCHAR(150) UNIQUE NOT NULL,
    teacher VARCHAR(150) NOT NULL
);

CREATE TABLE students(
	stu_id INT PRIMARY KEY,
    stu_name VARCHAR(150) NOT NULL,
    birthday DATETIME NOT NULL,
    address VARCHAR(150) NOT NULL,
    class_id INT,
		FOREIGN KEY (class_id) REFERENCES classes(class_id)
);
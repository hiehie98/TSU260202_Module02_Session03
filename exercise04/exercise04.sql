USE session03;

CREATE TABLE users(
	id INT PRIMARY KEY,
    user_name VARCHAR(150) UNIQUE,
    user_password VARCHAR(10) NOT NULL,
    email VARCHAR(150) UNIQUE,
    user_status VARCHAR(150) DEFAULT "active"
);

SELECT * FROM users;

ALTER TABLE users
ADD CONSTRAINT check_status
CHECK (user_status IN ("active", "inactive"));

DROP TABLE users;
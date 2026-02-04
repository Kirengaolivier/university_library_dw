--Date Dimension
CREATE TABLE dim_time (
    time_key INT AUTO_INCREMENT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter VARCHAR(2),
    year INT
);

--Student Dimension
CREATE TABLE dim_student (
    student_key INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    user_type VARCHAR(20),
    level VARCHAR(20)
);

--Department Dimension
CREATE TABLE dim_department (
    department_key INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) UNIQUE NOT NULL
);

--Resource Dimension
CREATE TABLE dim_resource (
    resource_key INT AUTO_INCREMENT PRIMARY KEY,
    resource_type VARCHAR(30),
    book_category VARCHAR(50)
);
--Room Dimension
CREATE TABLE dim_room (
    room_key INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20),
    time_slot VARCHAR(20),
    purpose VARCHAR(50)
);


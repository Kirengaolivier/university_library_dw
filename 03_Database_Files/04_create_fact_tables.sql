CREATE TABLE library_usage_fact (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,

    time_key INT NOT NULL,
    student_key INT NOT NULL,
    department_key INT NOT NULL,
    resource_key INT NOT NULL,
    room_key INT,

    loan_duration_days INT,
    download_count INT,
    booking_duration_hours DECIMAL(4,1),

    CONSTRAINT fk_time FOREIGN KEY (time_key)
        REFERENCES dim_time(time_key),

    CONSTRAINT fk_student FOREIGN KEY (student_key)
        REFERENCES dim_student(student_key),

    CONSTRAINT fk_department FOREIGN KEY (department_key)
        REFERENCES dim_department(department_key),

    CONSTRAINT fk_resource FOREIGN KEY (resource_key)
        REFERENCES dim_resource(resource_key),

    CONSTRAINT fk_room FOREIGN KEY (room_key)
        REFERENCES dim_room(room_key)
);

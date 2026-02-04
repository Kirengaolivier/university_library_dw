-- =========================================
-- Sample Data for Library Data Warehouse
-- =========================================

USE library_dw;

-- -----------------------------
-- Insert into dim_time
-- -----------------------------
INSERT INTO dim_time (time_key, full_date, day, month, month_name, quarter, year)
VALUES
(1, '2024-01-15', 15, 1, 'January', 1, 2024),
(2, '2024-02-10', 10, 2, 'February', 1, 2024),
(3, '2024-03-20', 20, 3, 'March', 1, 2024),
(4, '2024-04-05', 5, 4, 'April', 2, 2024);

-- -----------------------------
-- Insert into dim_department
-- -----------------------------
INSERT INTO dim_department (department_key, department_name, faculty)
VALUES
(1, 'Computer Science', 'Science and Technology'),
(2, 'Engineering', 'Engineering'),
(3, 'Business Administration', 'Business');

-- -----------------------------
-- Insert into dim_student
-- -----------------------------
INSERT INTO dim_student (student_key, student_id, gender, user_type)
VALUES
(1, 'STU001', 'Male', 'Undergraduate'),
(2, 'STU002', 'Female', 'Postgraduate'),
(3, 'STU003', 'Female', 'Undergraduate');

-- -----------------------------
-- Insert into dim_resource
-- -----------------------------
INSERT INTO dim_resource (resource_key, resource_type, format)
VALUES
(1, 'Textbook', 'Physical'),
(2, 'Journal', 'Digital'),
(3, 'E-Book', 'Digital');

-- -----------------------------
-- Insert into dim_room
-- -----------------------------
INSERT INTO dim_room (room_key, room_number, time_slot)
VALUES
(1, 'Room A', '08:00 - 10:00'),
(2, 'Room B', '10:00 - 12:00'),
(3, 'Room C', '14:00 - 16:00');

-- -----------------------------
-- Insert into library_usage_fact
-- -----------------------------
INSERT INTO library_usage_fact
(fact_id, time_key, student_key, department_key, resource_key, room_key,
 loan_duration_days, download_count, booking_hours)
VALUES
(1, 1, 1, 1, 1, 1, 7, 0, 2),
(2, 2, 2, 2, 2, 2, 0, 5, 0),
(3, 3, 3, 1, 3, 3, 0, 3, 0),
(4, 4, 1, 3, 1, 1, 10, 0, 3);

-- =========================================
-- End of Sample Data
-- =========================================

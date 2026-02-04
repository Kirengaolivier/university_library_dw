-- Staging table for Book Transactions
CREATE TABLE stg_book_transactions (
    transaction_id INT,
    student_id VARCHAR(20),
    book_isbn VARCHAR(20),
    checkout_date DATE,
    return_date DATE,
    department VARCHAR(50),
    book_category VARCHAR(50)
);

-- Staging table for Digital Usage
CREATE TABLE stg_digital_usage (
    usage_date DATE,
    user_type VARCHAR(20),
    resource_type VARCHAR(30),
    faculty VARCHAR(50),
    download_count INT,
    duration_minutes INT
);

-- Staging table for Room Bookings
CREATE TABLE stg_room_bookings (
    booking_id INT,
    room_number VARCHAR(20),
    booking_date DATE,
    time_slot VARCHAR(20),
    student_id VARCHAR(20),
    duration_hours DECIMAL(4,1),
    purpose VARCHAR(50)
);

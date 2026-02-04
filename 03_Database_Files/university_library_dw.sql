-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 04, 2026 at 01:21 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university_library_dw`
--

-- --------------------------------------------------------

--
-- Table structure for table `book_transactions_stg`
--

CREATE TABLE `book_transactions_stg` (
  `TransactionID` int(11) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `BookISBN` varchar(20) DEFAULT NULL,
  `CheckoutDate` date DEFAULT NULL,
  `ReturnDate` date DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `BookCategory` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_transactions_stg`
--

INSERT INTO `book_transactions_stg` (`TransactionID`, `StudentID`, `BookISBN`, `CheckoutDate`, `ReturnDate`, `Department`, `BookCategory`) VALUES
(1001, 'STU-2024-001', '97801', '2024-01-15', '2026-01-04', 'Computer Science', 'TextBook'),
(1002, 'STU-2024-002', '975991', '2024-02-15', '2026-01-05', 'Computer Science', 'Research'),
(1003, 'STU-2024-003', '1346991', '2025-01-15', '2026-01-01', 'Computer Science', 'TextBook'),
(1004, 'STU-2024-004', '345991', '2025-10-09', '2026-01-07', 'Electronics', 'Fiction'),
(1005, 'STU-2024-005', '80134', '2023-01-16', '2026-01-08', 'Computer Science', 'TextBook'),
(1006, 'STU-2024-006', '134685', '2024-01-16', '2026-01-02', 'Computer Science', 'Research'),
(1007, 'STU-2024-007', '346851', '2026-12-12', '2026-01-10', 'Computer Science', 'TextBook'),
(1008, 'STU-2024-008', '3466771', '2024-11-04', '2026-01-03', 'Computer Science', 'TextBook'),
(1009, 'STU-2024-009', '15991', '2025-05-17', '2026-01-12', 'Telecommunication', 'Reference'),
(10010, 'STU-2024-0010', '1341', '2026-01-04', '2026-01-13', 'Civil Engineering ', 'Fiction'),
(1001, 'STU-2024-001', '97801', '2024-01-15', '2026-01-04', 'Computer Science', 'TextBook');

-- --------------------------------------------------------

--
-- Stand-in structure for view `cs_library_usage`
-- (See below for the actual view)
--
CREATE TABLE `cs_library_usage` (
`FactID` int(11)
,`DateKey` int(11)
,`StudentKey` int(11)
,`ItemKey` int(11)
,`RoomKey` int(11)
,`DownloadCount` int(11)
,`Duration_Minutes` float
,`BookingDurationHours` float
);

-- --------------------------------------------------------

--
-- Table structure for table `digital_usage_stg`
--

CREATE TABLE `digital_usage_stg` (
  `Date` date DEFAULT NULL,
  `UserType` varchar(50) DEFAULT NULL,
  `ResourceType` varchar(50) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT NULL,
  `Duration_Minutes` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `digital_usage_stg`
--

INSERT INTO `digital_usage_stg` (`Date`, `UserType`, `ResourceType`, `Faculty`, `DownloadCount`, `Duration_Minutes`) VALUES
('2024-01-15', 'Student', 'E-Book', 'English', 10, 30),
('2024-01-15', 'Grad Student', 'Journal', 'English', 15, 30),
('2024-02-15', 'Student', 'Journal', 'English', 6, 40),
('2024-02-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-01-14', 'Faculty', 'E-Book', 'English', 10, 45),
('2024-05-15', 'Student', 'E-Book', 'Engineering', 5, 30),
('2025-12-23', 'Faculty', 'E-Book', 'Engineering', 10, 25),
('2024-07-15', 'Grad Student', 'E-Book', 'English', 4, 30),
('2024-08-15', 'Student', 'E-Book', 'Engineering', 2, 15),
('2024-09-15', 'Grad Student', 'Journal', 'Engineering', 10, 30),
('2024-01-15', 'Student', 'E-Book', 'English', 10, 30),
('2024-01-15', 'Grad Student', 'Journal', 'English', 15, 30);

-- --------------------------------------------------------

--
-- Table structure for table `dim_date`
--

CREATE TABLE `dim_date` (
  `DateKey` int(11) NOT NULL,
  `Date` date DEFAULT NULL,
  `Day` int(11) DEFAULT NULL,
  `Month` int(11) DEFAULT NULL,
  `Year` int(11) DEFAULT NULL,
  `Weekday` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_date`
--

INSERT INTO `dim_date` (`DateKey`, `Date`, `Day`, `Month`, `Year`, `Weekday`) VALUES
(1, '2024-01-15', 15, 1, 2024, 'Monday'),
(2, '2024-02-15', 15, 2, 2024, 'Thursday'),
(3, '2025-01-14', 14, 1, 2025, 'Tuesday'),
(4, '2024-05-15', 15, 5, 2024, 'Wednesday'),
(5, '2025-12-23', 23, 12, 2025, 'Tuesday'),
(6, '2024-07-15', 15, 7, 2024, 'Monday'),
(7, '2024-08-15', 15, 8, 2024, 'Thursday'),
(8, '2024-09-15', 15, 9, 2024, 'Sunday'),
(9, '2025-01-15', 15, 1, 2025, 'Wednesday'),
(10, '2025-10-09', 9, 10, 2025, 'Thursday'),
(11, '2023-01-16', 16, 1, 2023, 'Monday'),
(12, '2024-01-16', 16, 1, 2024, 'Tuesday'),
(13, '2026-12-12', 12, 12, 2026, 'Saturday');

-- --------------------------------------------------------

--
-- Table structure for table `dim_item`
--

CREATE TABLE `dim_item` (
  `ItemKey` int(11) NOT NULL,
  `ItemID` varchar(50) DEFAULT NULL,
  `ItemType` varchar(20) DEFAULT NULL,
  `Category` varchar(50) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_item`
--

INSERT INTO `dim_item` (`ItemKey`, `ItemID`, `ItemType`, `Category`, `Faculty`) VALUES
(1, '97801', 'Book', 'TextBook', NULL),
(2, '975991', 'Book', 'Research', NULL),
(3, '1346991', 'Book', 'TextBook', NULL),
(4, '345991', 'Book', 'Fiction', NULL),
(5, '80134', 'Book', 'TextBook', NULL),
(6, '134685', 'Book', 'Research', NULL),
(7, '346851', 'Book', 'TextBook', NULL),
(8, '3466771', 'Book', 'TextBook', NULL),
(9, '15991', 'Book', 'Reference', NULL),
(10, '1341', 'Book', 'Fiction', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dim_room`
--

CREATE TABLE `dim_room` (
  `RoomKey` int(11) NOT NULL,
  `RoomNumber` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_room`
--

INSERT INTO `dim_room` (`RoomKey`, `RoomNumber`) VALUES
(2, 'R-102'),
(3, 'R-103'),
(4, 'R-104'),
(6, 'R-106'),
(7, 'R-107'),
(1, 'R101'),
(5, 'R105'),
(8, 'R108');

-- --------------------------------------------------------

--
-- Table structure for table `dim_student`
--

CREATE TABLE `dim_student` (
  `StudentKey` int(11) NOT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_student`
--

INSERT INTO `dim_student` (`StudentKey`, `StudentID`, `Department`) VALUES
(106, 'STU-2024-001', 'Computer Science'),
(107, 'STU-2024-002', 'Computer Science'),
(108, 'STU-2024-003', 'Computer Science'),
(109, 'STU-2024-004', 'Engineering'),
(110, 'STU-2024-005', 'Computer Science'),
(111, 'STU-2024-006', 'Computer Science'),
(112, 'STU-2024-007', 'Computer Science'),
(113, 'STU-2024-008', 'Computer Science'),
(114, 'STU-2024-009', 'Engineering'),
(115, 'STU-2024-0010', 'Engineering '),
(121, 'STU-2024-011', NULL),
(122, 'STU-2024-010', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fact_libraryusage`
--

CREATE TABLE `fact_libraryusage` (
  `FactID` int(11) NOT NULL,
  `DateKey` int(11) DEFAULT NULL,
  `StudentKey` int(11) DEFAULT NULL,
  `ItemKey` int(11) DEFAULT NULL,
  `RoomKey` int(11) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT 0,
  `Duration_Minutes` float DEFAULT 0,
  `BookingDurationHours` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fact_libraryusage`
--

INSERT INTO `fact_libraryusage` (`FactID`, `DateKey`, `StudentKey`, `ItemKey`, `RoomKey`, `DownloadCount`, `Duration_Minutes`, `BookingDurationHours`) VALUES
(1, 1, 106, 1, NULL, NULL, NULL, NULL),
(2, 2, 107, 2, NULL, NULL, NULL, NULL),
(3, 9, 108, 3, NULL, NULL, NULL, NULL),
(4, 10, 109, 4, NULL, NULL, NULL, NULL),
(5, 11, 110, 5, NULL, NULL, NULL, NULL),
(6, 12, 111, 6, NULL, NULL, NULL, NULL),
(7, 13, 112, 7, NULL, NULL, NULL, NULL),
(8, 14, 113, 8, NULL, NULL, NULL, NULL),
(9, 15, 114, 9, NULL, NULL, NULL, NULL),
(10, 16, 115, 10, NULL, NULL, NULL, NULL),
(11, 1, 106, 1, NULL, NULL, NULL, NULL),
(12, 2, 107, 2, NULL, NULL, NULL, NULL),
(13, 9, 108, 3, NULL, NULL, NULL, NULL),
(14, 10, 109, 4, NULL, NULL, NULL, NULL),
(15, 11, 110, 5, NULL, NULL, NULL, NULL),
(16, 12, 111, 6, NULL, NULL, NULL, NULL),
(17, 13, 112, 7, NULL, NULL, NULL, NULL),
(18, 14, 113, 8, NULL, NULL, NULL, NULL),
(19, 15, 114, 9, NULL, NULL, NULL, NULL),
(20, 16, 115, 10, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `room_bookings_stg`
--

CREATE TABLE `room_bookings_stg` (
  `BookingID` int(11) DEFAULT NULL,
  `RoomNumber` varchar(10) DEFAULT NULL,
  `BookingDate` date DEFAULT NULL,
  `TimeSlot` varchar(20) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `DurationHours` float DEFAULT NULL,
  `Purpose` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_bookings_stg`
--

INSERT INTO `room_bookings_stg` (`BookingID`, `RoomNumber`, `BookingDate`, `TimeSlot`, `StudentID`, `DurationHours`, `Purpose`) VALUES
(5001, 'R101', '2024-03-15', '08:00-12:00', 'STU-2024-011', 2, 'Study'),
(5002, 'R101', '2024-08-02', '08:00-12:00', 'STU-2024-002', 5, 'Group Project'),
(5003, 'R101', '2024-03-17', '08:00-12:00', 'STU-2024-003', 2, 'Study'),
(5004, 'R-102', '2025-10-19', '08:00-12:00', 'STU-2024-011', 4, 'Meeting'),
(5005, 'R-103', '2024-03-19', '08:00-12:00', 'STU-2024-005', 8, 'Study'),
(5006, 'R-104', '2024-03-20', '13:00-17:00', 'STU-2024-006', 2, 'Group Project'),
(5007, 'R105', '2024-03-15', '08:00-10:00', 'STU-2024-007', 2, 'Study'),
(5008, 'R-106', '2024-03-22', '08:00-12:00', 'STU-2024-007', 3, 'Group study'),
(5009, 'R-107', '2024-03-23', '08:00-10:00', 'STU-2024-009', 2, 'Meeting'),
(50010, 'R108', '2024-03-24', '09:00-11:00', 'STU-2024-010', 2, 'Study');

-- --------------------------------------------------------

--
-- Table structure for table `stg_book_transactions`
--

CREATE TABLE `stg_book_transactions` (
  `TransactionID` int(11) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `BookISBN` varchar(20) DEFAULT NULL,
  `CheckoutDate` varchar(50) DEFAULT NULL,
  `ReturnDate` varchar(50) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `BookCategory` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_book_transactions`
--

INSERT INTO `stg_book_transactions` (`TransactionID`, `StudentID`, `BookISBN`, `CheckoutDate`, `ReturnDate`, `Department`, `BookCategory`) VALUES
(0, 'StudentID', 'BookISBN', 'CheckoutDate', 'ReturnDate', 'Department', 'BookCategory'),
(1001, 'STU-2024-001', '97801', '15/01/2024', '04/01/2026', 'Computer science', 'TextBook'),
(1002, 'STU-2024-002', '975991', '15/02/2024', '05/01/2026', 'CS', 'Research'),
(1003, 'STU-2024-003', '1346991', '15/01/2025', '', 'Computer science', 'TextBook'),
(1004, 'STU-2024-004', '345991', '2025-09-10', '07/01/2026', 'Electronics', 'Fiction'),
(1005, 'STU-2024-005', '80134', '16-01-2023', '08/01/2026', 'Computer science', 'TextBook'),
(1006, 'STU-2024-006', '134685', 'Jan 16, 2024', '', 'CS', 'Research'),
(1007, 'STU-2024-007', '346851', 'Dec 12,2025', '10/01/2026', 'Computer science', 'TextBook'),
(1008, 'STU-2024-008', '3466771', 'Nov 04, 2024', '', 'Computer science', 'TextBook'),
(1009, 'STU-2024-009', '15991', '17/05/2025', '12/01/2026', 'Telecommunication', 'Reference'),
(10010, 'STU-2024-0010', '1341', '04-01-2026', '13/01/2026', 'Civil Engineering ', 'Fiction');

-- --------------------------------------------------------

--
-- Table structure for table `stg_digital_usage`
--

CREATE TABLE `stg_digital_usage` (
  `Date` varchar(50) DEFAULT NULL,
  `UserType` varchar(30) DEFAULT NULL,
  `ResourceType` varchar(30) DEFAULT NULL,
  `Faculty` varchar(50) DEFAULT NULL,
  `DownloadCount` int(11) DEFAULT NULL,
  `Duration_Minutes` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_digital_usage`
--

INSERT INTO `stg_digital_usage` (`Date`, `UserType`, `ResourceType`, `Faculty`, `DownloadCount`, `Duration_Minutes`) VALUES
('Date', 'UserType', 'ResourceType', 'Faculty', 0, 0),
('01/15/2024', 'Student', 'E-book', 'English', 10, 30),
(' 2024-15-01', 'Grad Student', 'Journal', 'English', 15, 30),
(' 2024-15-02', 'Student', 'Journal', 'English', 6, 40),
('2024./15/02', 'Student', 'E-book', 'Engineering', 5, 30),
('Jan 14, 2025', 'Faculty', 'E-book', 'English', 10, 0),
(' 2024-15-05', 'Student', 'e-Book', 'Eng', 5, 30),
('Dec 23, 2025', 'faculty', 'E-book', 'Engineering', 10, 25),
(' 2024-15-07', 'Grad Student', 'e-Book', 'English', 4, 30),
(' 2024-15-08', 'Student', 'E-book', 'Eng', 2, 15),
(' 2024-15-09', 'Grad Student', 'Journal', 'Engineering', 10, 30);

-- --------------------------------------------------------

--
-- Table structure for table `stg_room_bookings`
--

CREATE TABLE `stg_room_bookings` (
  `BookingID` int(11) DEFAULT NULL,
  `RoomNumber` varchar(20) DEFAULT NULL,
  `BookingDate` varchar(50) DEFAULT NULL,
  `TimeSlot` varchar(50) DEFAULT NULL,
  `StudentID` varchar(20) DEFAULT NULL,
  `DurationHours` varchar(20) DEFAULT NULL,
  `Purpose` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stg_room_bookings`
--

INSERT INTO `stg_room_bookings` (`BookingID`, `RoomNumber`, `BookingDate`, `TimeSlot`, `StudentID`, `DurationHours`, `Purpose`) VALUES
(0, 'RoomNumber', 'BookingDate', 'TimeSlot', 'StudentID', 'DurationHours', 'Purpose'),
(5001, 'R101', '15/03/2024', 'Morning', '', '2', 'Study'),
(5002, 'Room101', '02/08/2024', 'Morning', 'STU-2024-002', '5', 'Group Project'),
(5003, 'R-101', '17/03/2024', 'AM', 'STU-2024-003', '2', 'Study'),
(5004, 'R-102', 'Oct 19, 2025', 'Morning', '', '4', 'Meeting'),
(5005, 'R-103', '19/03/2024', 'Morning', 'STU-2024-005', '8', 'Study'),
(5006, 'R-104', '20/03/2024', 'PM', 'STU-2024-006', '2', 'Group Project'),
(5007, 'R105', '15-Mar-24', '8AM-10AM', 'STU-2024-007', '2', 'Study'),
(5008, 'R-106', '22/03/2024', 'Morning', 'STU-2024-007', '3', 'Group study'),
(5009, 'R-107', '23/03/2024', '8AM-10AM', 'STU-2024-009', '2', 'Meeting'),
(50010, 'Room108', '24/03/2024', '9AM-11AM', 'STU-2024-010', '2', 'Study');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_masked`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_masked` (
`StudentKey` int(11)
,`masked_student_id` varchar(10)
,`department` varchar(50)
);

-- --------------------------------------------------------

--
-- Structure for view `cs_library_usage`
--
DROP TABLE IF EXISTS `cs_library_usage`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `cs_library_usage`  AS SELECT `f`.`FactID` AS `FactID`, `f`.`DateKey` AS `DateKey`, `f`.`StudentKey` AS `StudentKey`, `f`.`ItemKey` AS `ItemKey`, `f`.`RoomKey` AS `RoomKey`, `f`.`DownloadCount` AS `DownloadCount`, `f`.`Duration_Minutes` AS `Duration_Minutes`, `f`.`BookingDurationHours` AS `BookingDurationHours` FROM (`fact_libraryusage` `f` join `dim_student` `s` on(`f`.`StudentKey` = `s`.`StudentKey`)) WHERE `s`.`Department` = 'Computer Science' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_masked`
--
DROP TABLE IF EXISTS `vw_student_masked`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_masked`  AS SELECT `dim_student`.`StudentKey` AS `StudentKey`, concat('STU-xxxx',right(`dim_student`.`StudentKey`,2)) AS `masked_student_id`, `dim_student`.`Department` AS `department` FROM `dim_student` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dim_date`
--
ALTER TABLE `dim_date`
  ADD PRIMARY KEY (`DateKey`),
  ADD UNIQUE KEY `Date` (`Date`);

--
-- Indexes for table `dim_item`
--
ALTER TABLE `dim_item`
  ADD PRIMARY KEY (`ItemKey`),
  ADD UNIQUE KEY `ItemID` (`ItemID`,`ItemType`);

--
-- Indexes for table `dim_room`
--
ALTER TABLE `dim_room`
  ADD PRIMARY KEY (`RoomKey`),
  ADD UNIQUE KEY `RoomNumber` (`RoomNumber`);

--
-- Indexes for table `dim_student`
--
ALTER TABLE `dim_student`
  ADD PRIMARY KEY (`StudentKey`),
  ADD UNIQUE KEY `StudentID` (`StudentID`);

--
-- Indexes for table `fact_libraryusage`
--
ALTER TABLE `fact_libraryusage`
  ADD PRIMARY KEY (`FactID`),
  ADD KEY `fk_date` (`DateKey`),
  ADD KEY `fk_student` (`StudentKey`),
  ADD KEY `fk_item` (`ItemKey`),
  ADD KEY `fk_room` (`RoomKey`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dim_date`
--
ALTER TABLE `dim_date`
  MODIFY `DateKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `dim_item`
--
ALTER TABLE `dim_item`
  MODIFY `ItemKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `dim_room`
--
ALTER TABLE `dim_room`
  MODIFY `RoomKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `dim_student`
--
ALTER TABLE `dim_student`
  MODIFY `StudentKey` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `fact_libraryusage`
--
ALTER TABLE `fact_libraryusage`
  MODIFY `FactID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

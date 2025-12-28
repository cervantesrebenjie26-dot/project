-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 08, 2025 at 02:19 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bms`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts_log`
--

CREATE TABLE `accounts_log` (
  `AccID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `asstance_program`
--

CREATE TABLE `asstance_program` (
  `ProgramID` int(11) NOT NULL,
  `Program_name` varchar(50) NOT NULL,
  `Description` varchar(100) DEFAULT NULL,
  `Status` varchar(50) NOT NULL,
  `Amount` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `beneficiary_record`
--

CREATE TABLE `beneficiary_record` (
  `f_ProgramID` int(11) NOT NULL,
  `PersonType_ID` int(11) NOT NULL,
  `f_Released_byAccID` int(11) NOT NULL,
  `Date_Granted` date NOT NULL,
  `Status` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blotter_records`
--

CREATE TABLE `blotter_records` (
  `Id_blotter` int(11) NOT NULL,
  `PersonType_ID` int(11) NOT NULL,
  `fName_reporterID` int(11) NOT NULL,
  `Report_description` varchar(255) DEFAULT NULL,
  `Date_reported` date NOT NULL,
  `Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `designated_position`
--

CREATE TABLE `designated_position` (
  `Position_ID` int(11) NOT NULL,
  `Position_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `eligibility_criteria`
--

CREATE TABLE `eligibility_criteria` (
  `CriteriaID` int(11) NOT NULL,
  `f_ProgramID` int(11) NOT NULL,
  `Criteria_Description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `household_number`
--

CREATE TABLE `household_number` (
  `Household_num` int(11) NOT NULL,
  `f_Purok_id` int(11) NOT NULL,
  `Income_bracket` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `incidents_info`
--

CREATE TABLE `incidents_info` (
  `Id` int(11) NOT NULL,
  `Incidents_description` varchar(100) NOT NULL,
  `Date_time_incidents` datetime NOT NULL,
  `Status` varchar(25) DEFAULT NULL,
  `f_accID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `occupation_type`
--

CREATE TABLE `occupation_type` (
  `Id` int(11) NOT NULL,
  `Occupation_Name` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `person`
--

CREATE TABLE `person` (
  `Person_ID` int(11) NOT NULL,
  `Incidents_ID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `person_type`
--

CREATE TABLE `person_type` (
  `PersonType_ID` int(11) NOT NULL,
  `Lastname` varchar(50) NOT NULL,
  `Firstname` varchar(50) NOT NULL,
  `Middlename` varchar(50) DEFAULT NULL,
  `Birthdate` date NOT NULL,
  `Gender` varchar(50) DEFAULT NULL,
  `Civil_Status` varchar(50) NOT NULL,
  `Students` varchar(50) NOT NULL,
  `IsPerson_PPPP` int(11) NOT NULL,
  `IsPerson_Singleparent` int(11) DEFAULT NULL,
  `IsPerson_PWD` int(11) DEFAULT NULL,
  `IsPerson_Seniorcitizen` int(11) NOT NULL,
  `f_Household_num` int(11) NOT NULL,
  `f_Designated_PosID` int(11) NOT NULL,
  `Contact_info` varchar(15) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pppp`
--

CREATE TABLE `pppp` (
  `PersonType_ID` int(11) NOT NULL,
  `Date_registered` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purok_info`
--

CREATE TABLE `purok_info` (
  `Purok_Id` int(11) NOT NULL,
  `Purok_type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pwd`
--

CREATE TABLE `pwd` (
  `PersonType_ID` int(11) NOT NULL,
  `PWDType` varchar(55) NOT NULL,
  `Date_Registration` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reporter_info`
--

CREATE TABLE `reporter_info` (
  `reporterID` int(11) NOT NULL,
  `Name_reporter` varchar(50) NOT NULL,
  `Address` varchar(55) NOT NULL,
  `Conact_num` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `resident_profession`
--

CREATE TABLE `resident_profession` (
  `RPID` int(11) NOT NULL,
  `PersonType_ID` int(11) NOT NULL,
  `f_Occupation_TypeID` int(11) NOT NULL,
  `Status` varchar(25) DEFAULT NULL,
  `Date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `senior_citizen`
--

CREATE TABLE `senior_citizen` (
  `PersonType_ID` int(11) NOT NULL,
  `Date_registered` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `single_parent`
--

CREATE TABLE `single_parent` (
  `PersonType_ID` int(11) NOT NULL,
  `No_ofChild` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts_log`
--
ALTER TABLE `accounts_log`
  ADD PRIMARY KEY (`AccID`);

--
-- Indexes for table `asstance_program`
--
ALTER TABLE `asstance_program`
  ADD PRIMARY KEY (`ProgramID`);

--
-- Indexes for table `beneficiary_record`
--
ALTER TABLE `beneficiary_record`
  ADD PRIMARY KEY (`f_ProgramID`,`PersonType_ID`),
  ADD KEY `PersonType_ID` (`PersonType_ID`),
  ADD KEY `f_Released_byAccID` (`f_Released_byAccID`);

--
-- Indexes for table `blotter_records`
--
ALTER TABLE `blotter_records`
  ADD PRIMARY KEY (`Id_blotter`),
  ADD KEY `PersonType_ID` (`PersonType_ID`),
  ADD KEY `fName_reporterID` (`fName_reporterID`);

--
-- Indexes for table `designated_position`
--
ALTER TABLE `designated_position`
  ADD PRIMARY KEY (`Position_ID`);

--
-- Indexes for table `eligibility_criteria`
--
ALTER TABLE `eligibility_criteria`
  ADD PRIMARY KEY (`CriteriaID`),
  ADD KEY `f_ProgramID` (`f_ProgramID`);

--
-- Indexes for table `household_number`
--
ALTER TABLE `household_number`
  ADD PRIMARY KEY (`Household_num`),
  ADD KEY `f_Purok_id` (`f_Purok_id`);

--
-- Indexes for table `incidents_info`
--
ALTER TABLE `incidents_info`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `f_accID` (`f_accID`);

--
-- Indexes for table `occupation_type`
--
ALTER TABLE `occupation_type`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `person`
--
ALTER TABLE `person`
  ADD PRIMARY KEY (`Person_ID`),
  ADD KEY `Incidents_ID` (`Incidents_ID`);

--
-- Indexes for table `person_type`
--
ALTER TABLE `person_type`
  ADD PRIMARY KEY (`PersonType_ID`),
  ADD KEY `f_Household_num` (`f_Household_num`),
  ADD KEY `f_Designated_PosID` (`f_Designated_PosID`);

--
-- Indexes for table `pppp`
--
ALTER TABLE `pppp`
  ADD PRIMARY KEY (`PersonType_ID`);

--
-- Indexes for table `purok_info`
--
ALTER TABLE `purok_info`
  ADD PRIMARY KEY (`Purok_Id`);

--
-- Indexes for table `pwd`
--
ALTER TABLE `pwd`
  ADD PRIMARY KEY (`PersonType_ID`);

--
-- Indexes for table `reporter_info`
--
ALTER TABLE `reporter_info`
  ADD PRIMARY KEY (`reporterID`);

--
-- Indexes for table `resident_profession`
--
ALTER TABLE `resident_profession`
  ADD PRIMARY KEY (`RPID`),
  ADD KEY `PersonType_ID` (`PersonType_ID`),
  ADD KEY `f_Occupation_TypeID` (`f_Occupation_TypeID`);

--
-- Indexes for table `senior_citizen`
--
ALTER TABLE `senior_citizen`
  ADD PRIMARY KEY (`PersonType_ID`);

--
-- Indexes for table `single_parent`
--
ALTER TABLE `single_parent`
  ADD PRIMARY KEY (`PersonType_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts_log`
--
ALTER TABLE `accounts_log`
  MODIFY `AccID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `asstance_program`
--
ALTER TABLE `asstance_program`
  MODIFY `ProgramID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blotter_records`
--
ALTER TABLE `blotter_records`
  MODIFY `Id_blotter` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designated_position`
--
ALTER TABLE `designated_position`
  MODIFY `Position_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `eligibility_criteria`
--
ALTER TABLE `eligibility_criteria`
  MODIFY `CriteriaID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `household_number`
--
ALTER TABLE `household_number`
  MODIFY `Household_num` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `incidents_info`
--
ALTER TABLE `incidents_info`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `occupation_type`
--
ALTER TABLE `occupation_type`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `person`
--
ALTER TABLE `person`
  MODIFY `Person_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `person_type`
--
ALTER TABLE `person_type`
  MODIFY `PersonType_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pppp`
--
ALTER TABLE `pppp`
  MODIFY `PersonType_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purok_info`
--
ALTER TABLE `purok_info`
  MODIFY `Purok_Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pwd`
--
ALTER TABLE `pwd`
  MODIFY `PersonType_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reporter_info`
--
ALTER TABLE `reporter_info`
  MODIFY `reporterID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `resident_profession`
--
ALTER TABLE `resident_profession`
  MODIFY `RPID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `senior_citizen`
--
ALTER TABLE `senior_citizen`
  MODIFY `PersonType_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `single_parent`
--
ALTER TABLE `single_parent`
  MODIFY `PersonType_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `beneficiary_record`
--
ALTER TABLE `beneficiary_record`
  ADD CONSTRAINT `beneficiary_record_ibfk_1` FOREIGN KEY (`f_ProgramID`) REFERENCES `asstance_program` (`ProgramID`),
  ADD CONSTRAINT `beneficiary_record_ibfk_2` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`),
  ADD CONSTRAINT `beneficiary_record_ibfk_3` FOREIGN KEY (`f_Released_byAccID`) REFERENCES `accounts_log` (`AccID`);

--
-- Constraints for table `blotter_records`
--
ALTER TABLE `blotter_records`
  ADD CONSTRAINT `blotter_records_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`),
  ADD CONSTRAINT `blotter_records_ibfk_2` FOREIGN KEY (`fName_reporterID`) REFERENCES `reporter_info` (`reporterID`);

--
-- Constraints for table `eligibility_criteria`
--
ALTER TABLE `eligibility_criteria`
  ADD CONSTRAINT `eligibility_criteria_ibfk_1` FOREIGN KEY (`f_ProgramID`) REFERENCES `asstance_program` (`ProgramID`);

--
-- Constraints for table `household_number`
--
ALTER TABLE `household_number`
  ADD CONSTRAINT `household_number_ibfk_1` FOREIGN KEY (`f_Purok_id`) REFERENCES `purok_info` (`Purok_Id`);

--
-- Constraints for table `incidents_info`
--
ALTER TABLE `incidents_info`
  ADD CONSTRAINT `incidents_info_ibfk_1` FOREIGN KEY (`f_accID`) REFERENCES `accounts_log` (`AccID`);

--
-- Constraints for table `person`
--
ALTER TABLE `person`
  ADD CONSTRAINT `person_ibfk_1` FOREIGN KEY (`Incidents_ID`) REFERENCES `incidents_info` (`Id`);

--
-- Constraints for table `person_type`
--
ALTER TABLE `person_type`
  ADD CONSTRAINT `person_type_ibfk_1` FOREIGN KEY (`f_Household_num`) REFERENCES `household_number` (`Household_num`),
  ADD CONSTRAINT `person_type_ibfk_2` FOREIGN KEY (`f_Designated_PosID`) REFERENCES `designated_position` (`Position_ID`);

--
-- Constraints for table `pppp`
--
ALTER TABLE `pppp`
  ADD CONSTRAINT `pppp_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`);

--
-- Constraints for table `pwd`
--
ALTER TABLE `pwd`
  ADD CONSTRAINT `pwd_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`);

--
-- Constraints for table `resident_profession`
--
ALTER TABLE `resident_profession`
  ADD CONSTRAINT `resident_profession_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`),
  ADD CONSTRAINT `resident_profession_ibfk_2` FOREIGN KEY (`f_Occupation_TypeID`) REFERENCES `occupation_type` (`Id`);

--
-- Constraints for table `senior_citizen`
--
ALTER TABLE `senior_citizen`
  ADD CONSTRAINT `senior_citizen_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`);

--
-- Constraints for table `single_parent`
--
ALTER TABLE `single_parent`
  ADD CONSTRAINT `single_parent_ibfk_1` FOREIGN KEY (`PersonType_ID`) REFERENCES `person_type` (`PersonType_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

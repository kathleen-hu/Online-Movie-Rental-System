-- Import into a fresh MySQL server.
-- MySQL dump 10.13  Distrib 8.4.13, for macos15 (arm64)
--
-- Host: localhost    Database: 3Movies4Rent
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `3Movies4Rent`
--

CREATE DATABASE `3Movies4Rent` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `3Movies4Rent`;

--
-- Table structure for table `ACCOUNT`
--

DROP TABLE IF EXISTS `ACCOUNT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ACCOUNT` (
  `AccountNumber` int NOT NULL,
  `CustomerID` char(11) NOT NULL,
  `AccountType` char(11) NOT NULL,
  `AccountCreationDate` date NOT NULL,
  PRIMARY KEY (`AccountNumber`),
  KEY `CustomerID` (`CustomerID`),
  CONSTRAINT `account_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `CUSTOMER` (`CustomerID`) ON UPDATE CASCADE,
  CONSTRAINT `account_chk_1` CHECK ((`AccountType` in (_utf8mb4'Lim',_utf8mb4'Unlim1',_utf8mb4'Unlim2',_utf8mb4'Unlim3')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ACCOUNT`
--

LOCK TABLES `ACCOUNT` WRITE;
/*!40000 ALTER TABLE `ACCOUNT` DISABLE KEYS */;
INSERT INTO `ACCOUNT` VALUES (1,'444-44-4444','Unlim2','2006-10-01'),(2,'222-22-2222','Lim','2006-10-15');
/*!40000 ALTER TABLE `ACCOUNT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ACTOR`
--

DROP TABLE IF EXISTS `ACTOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ACTOR` (
  `ActorID` int NOT NULL,
  `ActorName` char(50) DEFAULT NULL,
  `Gender` char(1) DEFAULT NULL,
  `Age` int DEFAULT NULL,
  `Rating` int DEFAULT NULL,
  PRIMARY KEY (`ActorID`),
  CONSTRAINT `actor_chk_1` CHECK ((`Gender` in (_utf8mb4'M',_utf8mb4'F'))),
  CONSTRAINT `actor_chk_2` CHECK ((`Age` >= 0)),
  CONSTRAINT `actor_chk_3` CHECK (((`Rating` >= 1) and (`Rating` <= 5)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ACTOR`
--

LOCK TABLES `ACTOR` WRITE;
/*!40000 ALTER TABLE `ACTOR` DISABLE KEYS */;
INSERT INTO `ACTOR` VALUES (1,'Al Pacino','M',63,5),(2,'Tim Robbins','M',53,2);
/*!40000 ALTER TABLE `ACTOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CUSTOMER`
--

DROP TABLE IF EXISTS `CUSTOMER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CUSTOMER` (
  `PersonID` int NOT NULL,
  `CustomerID` char(11) NOT NULL,
  `EmailAddress` char(50) DEFAULT NULL,
  `CreditCardNumber` char(19) DEFAULT NULL,
  `Rating` int DEFAULT NULL,
  PRIMARY KEY (`CustomerID`),
  UNIQUE KEY `PersonID` (`PersonID`),
  CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`PersonID`) REFERENCES `PERSON` (`PersonID`) ON UPDATE CASCADE,
  CONSTRAINT `customer_chk_1` CHECK (((`Rating` >= 1) and (`Rating` <= 5)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CUSTOMER`
--

LOCK TABLES `CUSTOMER` WRITE;
/*!40000 ALTER TABLE `CUSTOMER` DISABLE KEYS */;
INSERT INTO `CUSTOMER` VALUES (1,'111-11-1111','syang@cs.sunysb.edu','1234-5678-1234-5678',1),(2,'222-22-2222','vicdu@cs.sunysb.edu','5678-1234-5678-1234',1),(3,'333-33-3333','jsmith@ic.sunysb.edu','2345-6789-2345-6789',1),(4,'444-44-4444','pml@cs.sunysb.edu','6789-2345-6789-2345',1);
/*!40000 ALTER TABLE `CUSTOMER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EMPLOYEE`
--

DROP TABLE IF EXISTS `EMPLOYEE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EMPLOYEE` (
  `SocialSecurityNumber` char(11) NOT NULL,
  `PersonID` int NOT NULL,
  `StartDate` date DEFAULT NULL,
  `HourlyRate` int DEFAULT NULL,
  `EmployeeType` char(25) NOT NULL,
  PRIMARY KEY (`SocialSecurityNumber`),
  UNIQUE KEY `PersonID` (`PersonID`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`PersonID`) REFERENCES `PERSON` (`PersonID`) ON UPDATE CASCADE,
  CONSTRAINT `employee_chk_1` CHECK ((`HourlyRate` >= 0)),
  CONSTRAINT `employee_chk_2` CHECK ((`EmployeeType` in (_utf8mb4'Manager',_utf8mb4'CustomerRepresentative')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EMPLOYEE`
--

LOCK TABLES `EMPLOYEE` WRITE;
/*!40000 ALTER TABLE `EMPLOYEE` DISABLE KEYS */;
INSERT INTO `EMPLOYEE` VALUES ('123-45-6789',5,'2005-11-01',60,'CustomerRepresentative'),('789-12-3456',6,'2006-02-02',50,'Manager');
/*!40000 ALTER TABLE `EMPLOYEE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FEATURES`
--

DROP TABLE IF EXISTS `FEATURES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FEATURES` (
  `MovieID` int NOT NULL,
  `ActorID` int NOT NULL,
  PRIMARY KEY (`MovieID`,`ActorID`),
  KEY `ActorID` (`ActorID`),
  CONSTRAINT `features_ibfk_1` FOREIGN KEY (`MovieID`) REFERENCES `MOVIE` (`MovieID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `features_ibfk_2` FOREIGN KEY (`ActorID`) REFERENCES `ACTOR` (`ActorID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FEATURES`
--

LOCK TABLES `FEATURES` WRITE;
/*!40000 ALTER TABLE `FEATURES` DISABLE KEYS */;
INSERT INTO `FEATURES` VALUES (1,1),(3,1),(1,2);
/*!40000 ALTER TABLE `FEATURES` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `HANDLEDBY`
--

DROP TABLE IF EXISTS `HANDLEDBY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HANDLEDBY` (
  `OrderID` int NOT NULL,
  `SocialSecurityNumber` char(11) NOT NULL,
  PRIMARY KEY (`OrderID`),
  KEY `SocialSecurityNumber` (`SocialSecurityNumber`),
  CONSTRAINT `handledby_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `ORDERR` (`OrderID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `handledby_ibfk_2` FOREIGN KEY (`SocialSecurityNumber`) REFERENCES `EMPLOYEE` (`SocialSecurityNumber`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `HANDLEDBY`
--

LOCK TABLES `HANDLEDBY` WRITE;
/*!40000 ALTER TABLE `HANDLEDBY` DISABLE KEYS */;
INSERT INTO `HANDLEDBY` VALUES (1,'123-45-6789'),(2,'123-45-6789'),(3,'123-45-6789'),(4,'123-45-6789'),(5,'123-45-6789'),(6,'123-45-6789'),(7,'123-45-6789'),(8,'123-45-6789'),(9,'123-45-6789'),(10,'123-45-6789'),(11,'123-45-6789'),(12,'123-45-6789'),(13,'123-45-6789'),(14,'123-45-6789'),(15,'123-45-6789');
/*!40000 ALTER TABLE `HANDLEDBY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LOGIN_USER`
--

DROP TABLE IF EXISTS `LOGIN_USER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LOGIN_USER` (
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Role` enum('customer','representative','manager') NOT NULL,
  `AccountNumber` int DEFAULT NULL,
  `EmployeeSSN` char(11) DEFAULT NULL,
  PRIMARY KEY (`Username`),
  KEY `AccountNumber` (`AccountNumber`),
  KEY `EmployeeSSN` (`EmployeeSSN`),
  CONSTRAINT `login_user_ibfk_1` FOREIGN KEY (`AccountNumber`) REFERENCES `ACCOUNT` (`AccountNumber`) ON DELETE CASCADE,
  CONSTRAINT `login_user_ibfk_2` FOREIGN KEY (`EmployeeSSN`) REFERENCES `EMPLOYEE` (`SocialSecurityNumber`) ON DELETE CASCADE,
  CONSTRAINT `login_user_chk_1` CHECK ((((`Role` = _utf8mb4'customer') and (`AccountNumber` is not null) and (`EmployeeSSN` is null)) or ((`Role` in (_utf8mb4'representative',_utf8mb4'manager')) and (`AccountNumber` is null) and (`EmployeeSSN` is not null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LOGIN_USER`
--

LOCK TABLES `LOGIN_USER` WRITE;
/*!40000 ALTER TABLE `LOGIN_USER` DISABLE KEYS */;
INSERT INTO `LOGIN_USER` VALUES ('lewis','$2a$12$2tLYHP8HPJen6/JRsxlrb.E9nE41isZhasRg1rT1cq2.UaclhjkPG','customer',1,NULL),('manager','$2a$12$2tLYHP8HPJen6/JRsxlrb.E9nE41isZhasRg1rT1cq2.UaclhjkPG','manager',NULL,'789-12-3456'),('representative','$2a$12$2tLYHP8HPJen6/JRsxlrb.E9nE41isZhasRg1rT1cq2.UaclhjkPG','representative',NULL,'123-45-6789'),('victor','$2a$12$2tLYHP8HPJen6/JRsxlrb.E9nE41isZhasRg1rT1cq2.UaclhjkPG','customer',2,NULL);
/*!40000 ALTER TABLE `LOGIN_USER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MOVIE`
--

DROP TABLE IF EXISTS `MOVIE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MOVIE` (
  `MovieID` int NOT NULL,
  `MovieName` char(100) NOT NULL,
  `MovieType` char(10) NOT NULL,
  `DistributionFee` decimal(10,2) DEFAULT NULL,
  `NumberOfCopies` int NOT NULL,
  `Rating` int DEFAULT NULL,
  PRIMARY KEY (`MovieID`),
  CONSTRAINT `movie_chk_1` CHECK ((`MovieType` in (_utf8mb4'Comedy',_utf8mb4'Drama',_utf8mb4'Action',_utf8mb4'Foreign'))),
  CONSTRAINT `movie_chk_2` CHECK ((`DistributionFee` >= 0)),
  CONSTRAINT `movie_chk_3` CHECK ((`NumberOfCopies` >= 0)),
  CONSTRAINT `movie_chk_4` CHECK (((`Rating` >= 1) and (`Rating` <= 5)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MOVIE`
--

LOCK TABLES `MOVIE` WRITE;
/*!40000 ALTER TABLE `MOVIE` DISABLE KEYS */;
INSERT INTO `MOVIE` VALUES (1,'The Godfather','Drama',10000.00,3,5),(2,'Shawshank Redemption','Drama',1000.00,2,4),(3,'Borat','Comedy',500.00,1,3);
/*!40000 ALTER TABLE `MOVIE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ORDER_MOVIE`
--

DROP TABLE IF EXISTS `ORDER_MOVIE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ORDER_MOVIE` (
  `OrderID` int NOT NULL,
  `MovieID` int NOT NULL,
  PRIMARY KEY (`OrderID`),
  KEY `MovieID` (`MovieID`),
  CONSTRAINT `order_movie_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `ORDERR` (`OrderID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_movie_ibfk_2` FOREIGN KEY (`MovieID`) REFERENCES `MOVIE` (`MovieID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ORDER_MOVIE`
--

LOCK TABLES `ORDER_MOVIE` WRITE;
/*!40000 ALTER TABLE `ORDER_MOVIE` DISABLE KEYS */;
INSERT INTO `ORDER_MOVIE` VALUES (1,1),(5,1),(10,1),(15,1),(4,2),(6,2),(8,2),(12,2),(14,2),(2,3),(3,3),(7,3),(9,3),(11,3),(13,3);
/*!40000 ALTER TABLE `ORDER_MOVIE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ORDERR`
--

DROP TABLE IF EXISTS `ORDERR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ORDERR` (
  `OrderID` int NOT NULL,
  `OrderDateTime` datetime NOT NULL,
  `ReturnDateTime` datetime DEFAULT NULL,
  PRIMARY KEY (`OrderID`),
  CONSTRAINT `orderr_chk_1` CHECK (((`ReturnDateTime` is null) or (`ReturnDateTime` >= `OrderDateTime`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ORDERR`
--

LOCK TABLES `ORDERR` WRITE;
/*!40000 ALTER TABLE `ORDERR` DISABLE KEYS */;
INSERT INTO `ORDERR` VALUES (1,'2009-11-11 10:00:00','2009-11-14 00:00:00'),(2,'2009-11-11 18:15:00','2009-11-11 18:15:00'),(3,'2009-11-12 09:30:00','2026-12-08 22:17:04'),(4,'2009-11-21 22:22:00',NULL),(5,'2026-12-08 20:00:00','2026-12-08 20:07:38'),(6,'2026-12-08 20:07:38','2026-12-08 22:16:55'),(7,'2026-12-08 22:17:07','2026-12-08 23:40:37'),(8,'2026-12-08 23:40:34','2026-12-08 23:40:50'),(9,'2026-12-08 23:40:37','2026-12-08 23:40:49'),(10,'2026-12-08 23:40:49','2026-12-08 23:53:15'),(11,'2026-12-08 23:53:15','2026-12-08 23:53:18'),(12,'2026-12-08 23:53:18','2026-12-08 23:53:18'),(13,'2026-12-08 23:53:35','2026-12-08 23:53:38'),(14,'2026-12-08 23:53:38','2026-12-09 00:02:15'),(15,'2026-12-09 00:02:15',NULL);
/*!40000 ALTER TABLE `ORDERR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PERSON`
--

DROP TABLE IF EXISTS `PERSON`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PERSON` (
  `PersonID` int NOT NULL,
  `LastName` char(50) DEFAULT NULL,
  `FirstName` char(50) DEFAULT NULL,
  `Address` char(50) DEFAULT NULL,
  `City` char(50) DEFAULT NULL,
  `State` char(2) DEFAULT NULL,
  `ZipCode` char(10) DEFAULT NULL,
  `Telephone` char(15) DEFAULT NULL,
  PRIMARY KEY (`PersonID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PERSON`
--

LOCK TABLES `PERSON` WRITE;
/*!40000 ALTER TABLE `PERSON` DISABLE KEYS */;
INSERT INTO `PERSON` VALUES (1,'Yang','Shang','123 Success Street','Stony Brook','NY','11790','516-632-8959'),(2,'Du','Victor','456 Fortune Road','Stony Brook','NY','11790','516-632-4360'),(3,'Smith','John','789 Peace Blvd.','Los Angeles','CA','93536','315-443-4321'),(4,'Philip','Lewis','135 Knowledge Lane','Stony Brook','NY','11794','516-666-8888'),(5,'Smith','David','123 College road','Stony Brook','NY','11790','516-215-2345'),(6,'Warren','David','456 Sunken Street','Stony Brook','NY','11794','631-632-9987');
/*!40000 ALTER TABLE `PERSON` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PLACES`
--

DROP TABLE IF EXISTS `PLACES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PLACES` (
  `AccountNumber` int NOT NULL,
  `OrderID` int NOT NULL,
  PRIMARY KEY (`OrderID`),
  KEY `AccountNumber` (`AccountNumber`),
  CONSTRAINT `places_ibfk_1` FOREIGN KEY (`AccountNumber`) REFERENCES `ACCOUNT` (`AccountNumber`) ON UPDATE CASCADE,
  CONSTRAINT `places_ibfk_2` FOREIGN KEY (`OrderID`) REFERENCES `ORDERR` (`OrderID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PLACES`
--

LOCK TABLES `PLACES` WRITE;
/*!40000 ALTER TABLE `PLACES` DISABLE KEYS */;
INSERT INTO `PLACES` VALUES (1,1),(1,3),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(2,2),(2,4);
/*!40000 ALTER TABLE `PLACES` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QUEUES`
--

DROP TABLE IF EXISTS `QUEUES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QUEUES` (
  `AccountNumber` int NOT NULL,
  `MovieID` int NOT NULL,
  `QueuePosition` int NOT NULL,
  PRIMARY KEY (`AccountNumber`,`QueuePosition`),
  UNIQUE KEY `AccountNumber` (`AccountNumber`,`MovieID`),
  KEY `MovieID` (`MovieID`),
  CONSTRAINT `queues_ibfk_1` FOREIGN KEY (`AccountNumber`) REFERENCES `ACCOUNT` (`AccountNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `queues_ibfk_2` FOREIGN KEY (`MovieID`) REFERENCES `MOVIE` (`MovieID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `queues_chk_1` CHECK ((`QueuePosition` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QUEUES`
--

LOCK TABLES `QUEUES` WRITE;
/*!40000 ALTER TABLE `QUEUES` DISABLE KEYS */;
INSERT INTO `QUEUES` VALUES (1,2,1),(2,2,1),(1,3,2);
/*!40000 ALTER TABLE `QUEUES` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `RATES`
--

DROP TABLE IF EXISTS `RATES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RATES` (
  `AccountNumber` int NOT NULL,
  `MovieID` int NOT NULL,
  `Rating` int NOT NULL,
  PRIMARY KEY (`AccountNumber`,`MovieID`),
  KEY `MovieID` (`MovieID`),
  CONSTRAINT `rates_ibfk_1` FOREIGN KEY (`AccountNumber`) REFERENCES `ACCOUNT` (`AccountNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `rates_ibfk_2` FOREIGN KEY (`MovieID`) REFERENCES `MOVIE` (`MovieID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `rates_chk_1` CHECK (((`Rating` >= 1) and (`Rating` <= 5)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `RATES`
--

LOCK TABLES `RATES` WRITE;
/*!40000 ALTER TABLE `RATES` DISABLE KEYS */;
INSERT INTO `RATES` VALUES (1,1,5);
/*!40000 ALTER TABLE `RATES` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `V_MOVIE_AVAILABILITY`
--

DROP TABLE IF EXISTS `V_MOVIE_AVAILABILITY`;
/*!50001 DROP VIEW IF EXISTS `V_MOVIE_AVAILABILITY`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `V_MOVIE_AVAILABILITY` AS SELECT 
 1 AS `MovieID`,
 1 AS `MovieName`,
 1 AS `MovieType`,
 1 AS `DistributionFee`,
 1 AS `NumberOfCopies`,
 1 AS `Rating`,
 1 AS `CopiesOut`,
 1 AS `AvailableCopies`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database '3Movies4Rent'
--
/*!50003 DROP PROCEDURE IF EXISTS `assert_account` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `assert_account`(IN p_account INT, IN p_customer CHAR(11))
BEGIN
    DECLARE v_customer CHAR(11) DEFAULT NULL;
    SELECT CustomerID INTO v_customer FROM ACCOUNT
    WHERE AccountNumber = p_account FOR UPDATE;
    IF v_customer IS NULL OR p_customer IS NULL OR v_customer <> p_customer THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Account not found or not owned by this customer';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `delete_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `delete_customer`(IN p_customer CHAR(11))
BEGIN
    DECLARE v_person INT DEFAULT NULL;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    SELECT PersonID INTO v_person FROM CUSTOMER WHERE CustomerID = p_customer FOR UPDATE;
    IF v_person IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Customer not found'; END IF;
    DELETE FROM ACCOUNT WHERE CustomerID = p_customer;
    DELETE FROM CUSTOMER WHERE CustomerID = p_customer;
    DELETE FROM PERSON WHERE PersonID = v_person
      AND NOT EXISTS (SELECT 1 FROM EMPLOYEE WHERE PersonID = v_person);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `delete_employee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `delete_employee`(IN p_employee CHAR(11))
BEGIN
    DECLARE v_person INT DEFAULT NULL;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    SELECT PersonID INTO v_person FROM EMPLOYEE WHERE SocialSecurityNumber = p_employee FOR UPDATE;
    IF v_person IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Employee not found'; END IF;
    DELETE FROM EMPLOYEE WHERE SocialSecurityNumber = p_employee;
    DELETE FROM PERSON WHERE PersonID = v_person
      AND NOT EXISTS (SELECT 1 FROM CUSTOMER WHERE PersonID = v_person);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `edit_movie` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `edit_movie`(IN p_movie INT, IN p_name CHAR(100), IN p_type CHAR(10),
    IN p_fee DECIMAL(10,2), IN p_copies INT, IN p_rating INT)
BEGIN
    DECLARE v_existing INT DEFAULT NULL;
    DECLARE v_open INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    SELECT NumberOfCopies INTO v_existing FROM MOVIE WHERE MovieID = p_movie FOR UPDATE;
    IF v_existing IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie not found';
    END IF;
    SELECT COUNT(*) INTO v_open FROM ORDER_MOVIE om JOIN ORDERR o USING (OrderID)
    WHERE om.MovieID = p_movie AND o.ReturnDateTime IS NULL;
    IF p_copies IS NULL OR p_copies < v_open THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Copies cannot be less than outstanding rentals';
    END IF;
    UPDATE MOVIE SET MovieName = p_name, MovieType = p_type, DistributionFee = p_fee,
        NumberOfCopies = p_copies, Rating = p_rating WHERE MovieID = p_movie;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `fulfill_next` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `fulfill_next`(IN p_order INT, IN p_account INT, IN p_customer CHAR(11),
    IN p_rep CHAR(11), IN p_when DATETIME)
BEGIN
    DECLARE v_movie INT DEFAULT NULL;
    DECLARE v_plan CHAR(11);
    DECLARE v_limit INT;
    DECLARE v_open INT;
    DECLARE v_month INT;
    DECLARE v_copies INT;
    DECLARE v_last_position INT DEFAULT 0;
    DECLARE v_position INT;
    DECLARE v_done BOOL DEFAULT FALSE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    SELECT AccountType INTO v_plan FROM ACCOUNT WHERE AccountNumber = p_account;
    SET v_limit = CASE v_plan WHEN 'Unlim2' THEN 2 WHEN 'Unlim3' THEN 3 ELSE 1 END;
    SELECT COUNT(*) INTO v_open FROM PLACES p JOIN ORDERR o USING (OrderID)
    WHERE p.AccountNumber = p_account AND o.ReturnDateTime IS NULL;
    SELECT COUNT(*) INTO v_month FROM PLACES p JOIN ORDERR o USING (OrderID)
    WHERE p.AccountNumber = p_account
      AND o.OrderDateTime >= CAST(DATE_FORMAT(p_when, '%Y-%m-01') AS DATE)
      AND o.OrderDateTime < DATE_ADD(CAST(DATE_FORMAT(p_when, '%Y-%m-01') AS DATE), INTERVAL 1 MONTH);
    IF v_open < v_limit AND (v_plan <> 'Lim' OR v_month < 2) THEN
        candidates: LOOP
            SELECT MIN(QueuePosition) INTO v_position FROM QUEUES
            WHERE AccountNumber = p_account AND QueuePosition > v_last_position;
            IF v_position IS NULL THEN LEAVE candidates; END IF;
            SELECT MovieID INTO v_movie FROM QUEUES
            WHERE AccountNumber = p_account AND QueuePosition = v_position;
            SELECT NumberOfCopies INTO v_copies FROM MOVIE WHERE MovieID = v_movie FOR UPDATE;
            SELECT COUNT(*) INTO v_open FROM ORDER_MOVIE om JOIN ORDERR o USING (OrderID)
            WHERE om.MovieID = v_movie AND o.ReturnDateTime IS NULL;
            IF v_open < v_copies AND NOT EXISTS (
                SELECT 1 FROM PLACES p JOIN ORDERR o USING (OrderID) JOIN ORDER_MOVIE om USING (OrderID)
                WHERE p.AccountNumber = p_account AND om.MovieID = v_movie AND o.ReturnDateTime IS NULL
            ) THEN
                CALL rent_movie(p_order, p_account, p_customer, v_movie, p_rep, p_when);
                SET v_done = TRUE;
                LEAVE candidates;
            END IF;
            SET v_last_position = v_position;
        END LOOP;
    END IF;
    SELECT IF(v_done, 'rented', 'waiting') AS FulfillmentStatus,
           IF(v_done, p_order, NULL) AS NewOrderID, IF(v_done, v_movie, NULL) AS MovieID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `queue_add` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `queue_add`(IN p_account INT, IN p_customer CHAR(11), IN p_movie INT)
BEGIN
    DECLARE v_position INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    IF NOT EXISTS (SELECT 1 FROM MOVIE WHERE MovieID = p_movie) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie not found';
    END IF;
    IF EXISTS (SELECT 1 FROM QUEUES WHERE AccountNumber = p_account AND MovieID = p_movie) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie is already queued';
    END IF;
    SELECT COALESCE(MAX(QueuePosition), 0) + 1 INTO v_position
    FROM QUEUES WHERE AccountNumber = p_account;
    INSERT INTO QUEUES (AccountNumber, MovieID, QueuePosition) VALUES (p_account, p_movie, v_position);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `queue_move` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `queue_move`(IN p_account INT, IN p_customer CHAR(11), IN p_old INT, IN p_new INT)
BEGIN
    DECLARE v_max INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    SELECT MAX(QueuePosition) INTO v_max FROM QUEUES WHERE AccountNumber = p_account;
    IF p_old IS NULL OR p_new IS NULL OR v_max IS NULL OR p_old < 1 OR p_new < 1
        OR p_old > v_max OR p_new > v_max
        OR NOT EXISTS (SELECT 1 FROM QUEUES WHERE AccountNumber = p_account AND QueuePosition = p_old) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid queue position';
    END IF;
    UPDATE QUEUES SET QueuePosition = v_max + 1
    WHERE AccountNumber = p_account AND QueuePosition = p_old;
    IF p_new < p_old THEN
        UPDATE QUEUES SET QueuePosition = QueuePosition + 1
        WHERE AccountNumber = p_account AND QueuePosition >= p_new AND QueuePosition < p_old
        ORDER BY QueuePosition DESC;
    ELSEIF p_new > p_old THEN
        UPDATE QUEUES SET QueuePosition = QueuePosition - 1
        WHERE AccountNumber = p_account AND QueuePosition > p_old AND QueuePosition <= p_new
        ORDER BY QueuePosition;
    END IF;
    UPDATE QUEUES SET QueuePosition = p_new
    WHERE AccountNumber = p_account AND QueuePosition = v_max + 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `queue_remove` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `queue_remove`(IN p_account INT, IN p_customer CHAR(11), IN p_position INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    DELETE FROM QUEUES WHERE AccountNumber = p_account AND QueuePosition = p_position;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Queue position not found';
    END IF;
    UPDATE QUEUES SET QueuePosition = QueuePosition - 1
    WHERE AccountNumber = p_account AND QueuePosition > p_position ORDER BY QueuePosition;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rate_movie` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `rate_movie`(IN p_account INT, IN p_customer CHAR(11), IN p_movie INT, IN p_rating INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    IF p_rating IS NULL OR p_rating NOT BETWEEN 1 AND 5 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rating must be from 1 to 5';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM PLACES p JOIN ORDER_MOVIE om USING (OrderID)
        WHERE p.AccountNumber = p_account AND om.MovieID = p_movie) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only a movie rented by this account can be rated';
    END IF;
    IF EXISTS (SELECT 1 FROM RATES WHERE AccountNumber = p_account AND MovieID = p_movie) THEN
        UPDATE RATES SET Rating = p_rating WHERE AccountNumber = p_account AND MovieID = p_movie;
    ELSE
        INSERT INTO RATES (AccountNumber, MovieID, Rating) VALUES (p_account, p_movie, p_rating);
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rent_movie` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `rent_movie`(IN p_order INT, IN p_account INT,
    IN p_customer CHAR(11), IN p_movie INT, IN p_rep CHAR(11), IN p_when DATETIME)
BEGIN
    DECLARE v_plan CHAR(11);
    DECLARE v_created DATE;
    DECLARE v_role CHAR(25) DEFAULT NULL;
    DECLARE v_copies INT DEFAULT NULL;
    DECLARE v_open INT;
    DECLARE v_month INT;
    DECLARE v_limit INT;
    DECLARE v_position INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    SELECT AccountType, AccountCreationDate INTO v_plan, v_created
    FROM ACCOUNT WHERE AccountNumber = p_account;
    IF p_when IS NULL OR p_when < v_created THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rental date precedes account creation or is null';
    END IF;
    SELECT EmployeeType INTO v_role FROM EMPLOYEE
    WHERE SocialSecurityNumber = p_rep FOR SHARE;
    IF v_role IS NULL OR v_role <> 'CustomerRepresentative' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A customer representative must handle the rental';
    END IF;
    SELECT NumberOfCopies INTO v_copies FROM MOVIE WHERE MovieID = p_movie FOR UPDATE;
    IF v_copies IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie not found';
    END IF;
    SELECT COUNT(*) INTO v_open FROM PLACES p JOIN ORDERR o USING (OrderID)
    WHERE p.AccountNumber = p_account AND o.ReturnDateTime IS NULL;
    SET v_limit = CASE v_plan WHEN 'Unlim2' THEN 2 WHEN 'Unlim3' THEN 3 ELSE 1 END;
    IF v_open >= v_limit THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Concurrent rental limit reached';
    END IF;
    SELECT COUNT(*) INTO v_month FROM PLACES p JOIN ORDERR o USING (OrderID)
    WHERE p.AccountNumber = p_account
      AND o.OrderDateTime >= CAST(DATE_FORMAT(p_when, '%Y-%m-01') AS DATE)
      AND o.OrderDateTime < DATE_ADD(CAST(DATE_FORMAT(p_when, '%Y-%m-01') AS DATE), INTERVAL 1 MONTH);
    IF v_plan = 'Lim' AND v_month >= 2 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Limited plan monthly quota reached';
    END IF;
    SELECT COUNT(*) INTO v_open FROM ORDER_MOVIE om JOIN ORDERR o USING (OrderID)
    WHERE om.MovieID = p_movie AND o.ReturnDateTime IS NULL;
    IF v_open >= v_copies THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No copy of this movie is available';
    END IF;
    IF EXISTS (SELECT 1 FROM PLACES p JOIN ORDERR o USING (OrderID)
        JOIN ORDER_MOVIE om USING (OrderID)
        WHERE p.AccountNumber = p_account AND om.MovieID = p_movie AND o.ReturnDateTime IS NULL) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This account already holds the movie';
    END IF;
    INSERT INTO ORDERR (OrderID, OrderDateTime, ReturnDateTime) VALUES (p_order, p_when, NULL);
    INSERT INTO PLACES (AccountNumber, OrderID) VALUES (p_account, p_order);
    INSERT INTO ORDER_MOVIE (OrderID, MovieID) VALUES (p_order, p_movie);
    INSERT INTO HANDLEDBY (OrderID, SocialSecurityNumber) VALUES (p_order, p_rep);
    SELECT MIN(QueuePosition) INTO v_position FROM QUEUES
    WHERE AccountNumber = p_account AND MovieID = p_movie;
    IF v_position IS NOT NULL THEN
        DELETE FROM QUEUES WHERE AccountNumber = p_account AND QueuePosition = v_position;
        UPDATE QUEUES SET QueuePosition = QueuePosition - 1
        WHERE AccountNumber = p_account AND QueuePosition > v_position ORDER BY QueuePosition;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `return_movie` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `return_movie`(IN p_order INT, IN p_account INT,
    IN p_customer CHAR(11), IN p_when DATETIME)
BEGIN
    DECLARE v_movie INT DEFAULT NULL;
    DECLARE v_started DATETIME;
    DECLARE v_returned DATETIME;
    DECLARE v_dummy INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    CALL assert_account(p_account, p_customer);
    SELECT om.MovieID, o.OrderDateTime, o.ReturnDateTime
    INTO v_movie, v_started, v_returned
    FROM ORDERR o JOIN PLACES p USING (OrderID) JOIN ORDER_MOVIE om USING (OrderID)
    WHERE o.OrderID = p_order AND p.AccountNumber = p_account FOR UPDATE;
    IF v_movie IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rental not found for this account';
    END IF;
    IF v_returned IS NOT NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Movie has already been returned';
    END IF;
    IF p_when IS NULL OR p_when < v_started THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Return date must not precede rental date';
    END IF;
    SELECT NumberOfCopies INTO v_dummy FROM MOVIE WHERE MovieID = v_movie FOR UPDATE;
    UPDATE ORDERR SET ReturnDateTime = p_when WHERE OrderID = p_order;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `3Movies4Rent`
--

USE `3Movies4Rent`;

--
-- Final view structure for view `V_MOVIE_AVAILABILITY`
--

/*!50001 DROP VIEW IF EXISTS `V_MOVIE_AVAILABILITY`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `V_MOVIE_AVAILABILITY` AS select `m`.`MovieID` AS `MovieID`,`m`.`MovieName` AS `MovieName`,`m`.`MovieType` AS `MovieType`,`m`.`DistributionFee` AS `DistributionFee`,`m`.`NumberOfCopies` AS `NumberOfCopies`,`m`.`Rating` AS `Rating`,coalesce(`x`.`CopiesOut`,0) AS `CopiesOut`,(cast(`m`.`NumberOfCopies` as signed) - coalesce(`x`.`CopiesOut`,0)) AS `AvailableCopies` from (`MOVIE` `m` left join (select `om`.`MovieID` AS `MovieID`,count(0) AS `CopiesOut` from (`ORDER_MOVIE` `om` join `ORDERR` `o` on((`o`.`OrderID` = `om`.`OrderID`))) where (`o`.`ReturnDateTime` is null) group by `om`.`MovieID`) `x` on((`x`.`MovieID` = `m`.`MovieID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09  0:26:58

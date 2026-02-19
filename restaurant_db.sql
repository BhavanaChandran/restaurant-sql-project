-- MySQL dump 10.13  Distrib 9.3.0, for macos11.6 (arm64)
--
-- Host: localhost    Database: RestaurantDB
-- ------------------------------------------------------
-- Server version	9.6.0-commercial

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '8a973c5a-0c0c-11f1-a70f-d918e949b096:1-35';

--
-- Table structure for table `Categories`
--

DROP TABLE IF EXISTS `Categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categories` (
  `CategoryID` int NOT NULL AUTO_INCREMENT,
  `CategoryName` varchar(100) NOT NULL,
  `Description` text,
  `IsActive` tinyint(1) DEFAULT '1',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categories`
--

LOCK TABLES `Categories` WRITE;
/*!40000 ALTER TABLE `Categories` DISABLE KEYS */;
INSERT INTO `Categories` VALUES (1,'Starters','Appetizers and soups',1,'2026-02-19 12:52:39'),(2,'Main Course','Primary dishes',1,'2026-02-19 12:52:39'),(3,'Desserts','Sweet endings',1,'2026-02-19 12:52:39'),(4,'Beverages','Drinks and juices',1,'2026-02-19 12:52:39');
/*!40000 ALTER TABLE `Categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Customers`
--

DROP TABLE IF EXISTS `Customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Customers` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) NOT NULL,
  `LastName` varchar(100) NOT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `LoyaltyPoints` int DEFAULT '0',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`CustomerID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Customers`
--

LOCK TABLES `Customers` WRITE;
/*!40000 ALTER TABLE `Customers` DISABLE KEYS */;
INSERT INTO `Customers` VALUES (1,'Alice','Brown','alice@email.com','555-0101',9,'2026-02-19 12:54:29'),(2,'Bob','Davis','bob@email.com','555-0102',0,'2026-02-19 12:54:29');
/*!40000 ALTER TABLE `Customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MenuItems`
--

DROP TABLE IF EXISTS `MenuItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MenuItems` (
  `ItemID` int NOT NULL AUTO_INCREMENT,
  `CategoryID` int NOT NULL,
  `ItemName` varchar(150) NOT NULL,
  `Description` text,
  `Price` decimal(10,2) NOT NULL,
  `IsAvailable` tinyint(1) DEFAULT '1',
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ItemID`),
  KEY `FK_MenuItem_Category` (`CategoryID`),
  CONSTRAINT `FK_MenuItem_Category` FOREIGN KEY (`CategoryID`) REFERENCES `Categories` (`CategoryID`),
  CONSTRAINT `CHK_Price` CHECK ((`Price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MenuItems`
--

LOCK TABLES `MenuItems` WRITE;
/*!40000 ALTER TABLE `MenuItems` DISABLE KEYS */;
INSERT INTO `MenuItems` VALUES (1,1,'Spring Rolls',NULL,5.99,1,'2026-02-19 12:53:54'),(2,1,'Soup of the Day',NULL,4.50,1,'2026-02-19 12:53:54'),(3,2,'Grilled Chicken',NULL,14.99,1,'2026-02-19 12:53:54'),(4,2,'Pasta Carbonara',NULL,12.99,1,'2026-02-19 12:53:54'),(5,3,'Chocolate Cake',NULL,6.99,1,'2026-02-19 12:53:54'),(6,4,'Fresh Juice',NULL,3.99,1,'2026-02-19 12:53:54');
/*!40000 ALTER TABLE `MenuItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `OrderAuditLog`
--

DROP TABLE IF EXISTS `OrderAuditLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrderAuditLog` (
  `LogID` int NOT NULL AUTO_INCREMENT,
  `OrderID` int DEFAULT NULL,
  `OldStatus` varchar(50) DEFAULT NULL,
  `NewStatus` varchar(50) DEFAULT NULL,
  `ChangedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`LogID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `OrderAuditLog`
--

LOCK TABLES `OrderAuditLog` WRITE;
/*!40000 ALTER TABLE `OrderAuditLog` DISABLE KEYS */;
INSERT INTO `OrderAuditLog` VALUES (1,2,'Pending','Preparing','2026-02-19 16:04:02');
/*!40000 ALTER TABLE `OrderAuditLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `OrderItems`
--

DROP TABLE IF EXISTS `OrderItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrderItems` (
  `OrderItemID` int NOT NULL AUTO_INCREMENT,
  `OrderID` int NOT NULL,
  `ItemID` int NOT NULL,
  `Quantity` int NOT NULL DEFAULT '1',
  `UnitPrice` decimal(10,2) NOT NULL,
  `Subtotal` decimal(10,2) GENERATED ALWAYS AS ((`Quantity` * `UnitPrice`)) STORED,
  PRIMARY KEY (`OrderItemID`),
  KEY `FK_OI_Order` (`OrderID`),
  KEY `FK_OI_Item` (`ItemID`),
  CONSTRAINT `FK_OI_Item` FOREIGN KEY (`ItemID`) REFERENCES `MenuItems` (`ItemID`),
  CONSTRAINT `FK_OI_Order` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`),
  CONSTRAINT `CHK_Quantity` CHECK ((`Quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `OrderItems`
--

LOCK TABLES `OrderItems` WRITE;
/*!40000 ALTER TABLE `OrderItems` DISABLE KEYS */;
INSERT INTO `OrderItems` (`OrderItemID`, `OrderID`, `ItemID`, `Quantity`, `UnitPrice`) VALUES (1,1,3,1,14.99),(2,1,1,2,5.99),(3,2,4,1,12.99),(4,3,2,2,4.50);
/*!40000 ALTER TABLE `OrderItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Orders`
--

DROP TABLE IF EXISTS `Orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Orders` (
  `OrderID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int DEFAULT NULL,
  `StaffID` int NOT NULL,
  `OrderDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `Status` varchar(50) DEFAULT 'Pending',
  `TableNumber` int DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT '0.00',
  `Notes` text,
  PRIMARY KEY (`OrderID`),
  KEY `FK_Order_Customer` (`CustomerID`),
  KEY `FK_Order_Staff` (`StaffID`),
  CONSTRAINT `FK_Order_Customer` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`),
  CONSTRAINT `FK_Order_Staff` FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`),
  CONSTRAINT `CHK_Status` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Preparing',_utf8mb4'Served',_utf8mb4'Cancelled')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Orders`
--

LOCK TABLES `Orders` WRITE;
/*!40000 ALTER TABLE `Orders` DISABLE KEYS */;
INSERT INTO `Orders` VALUES (1,1,1,'2026-02-19 12:54:56','Served',5,0.00,NULL),(2,2,1,'2026-02-19 12:54:56','Preparing',3,0.00,NULL),(3,1,1,'2026-02-19 15:53:54','Served',7,9.00,NULL);
/*!40000 ALTER TABLE `Orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_OrderStatusAudit` AFTER UPDATE ON `orders` FOR EACH ROW BEGIN
    IF OLD.Status != NEW.Status THEN
        INSERT INTO OrderAuditLog (OrderID, OldStatus, NewStatus)
        VALUES (OLD.OrderID, OLD.Status, NEW.Status);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_PreventPaidOrderDelete` BEFORE DELETE ON `orders` FOR EACH ROW BEGIN
    IF EXISTS (SELECT 1 FROM Payments WHERE OrderID = OLD.OrderID) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Cannot delete an order that has already been paid.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Payments`
--

DROP TABLE IF EXISTS `Payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payments` (
  `PaymentID` int NOT NULL AUTO_INCREMENT,
  `OrderID` int NOT NULL,
  `PaymentDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `Amount` decimal(10,2) NOT NULL,
  `PaymentMethod` varchar(50) DEFAULT NULL,
  `Status` varchar(50) DEFAULT 'Completed',
  PRIMARY KEY (`PaymentID`),
  UNIQUE KEY `OrderID` (`OrderID`),
  KEY `idx_Payments_OrderID` (`OrderID`),
  CONSTRAINT `FK_Payment_Order` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`),
  CONSTRAINT `CHK_PayMethod` CHECK ((`PaymentMethod` in (_utf8mb4'Cash',_utf8mb4'Card',_utf8mb4'Online')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payments`
--

LOCK TABLES `Payments` WRITE;
/*!40000 ALTER TABLE `Payments` DISABLE KEYS */;
INSERT INTO `Payments` VALUES (1,1,'2026-02-19 12:56:41',26.97,'Card','Completed'),(2,3,'2026-02-19 16:00:25',9.00,'Cash','Completed');
/*!40000 ALTER TABLE `Payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Staff`
--

DROP TABLE IF EXISTS `Staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Staff` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) NOT NULL,
  `LastName` varchar(100) NOT NULL,
  `Role` varchar(50) NOT NULL,
  `HireDate` date NOT NULL,
  `Salary` decimal(10,2) DEFAULT NULL,
  `IsActive` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`StaffID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Staff`
--

LOCK TABLES `Staff` WRITE;
/*!40000 ALTER TABLE `Staff` DISABLE KEYS */;
INSERT INTO `Staff` VALUES (1,'John','Smith','Waiter','2022-01-15',2500.00,1),(2,'Sarah','Jones','Manager','2020-06-01',4500.00,1);
/*!40000 ALTER TABLE `Staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_menuperformance`
--

DROP TABLE IF EXISTS `vw_menuperformance`;
/*!50001 DROP VIEW IF EXISTS `vw_menuperformance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_menuperformance` AS SELECT 
 1 AS `ItemName`,
 1 AS `CategoryName`,
 1 AS `Price`,
 1 AS `TimesOrdered`,
 1 AS `TotalQuantitySold`,
 1 AS `TotalRevenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ordersummary`
--

DROP TABLE IF EXISTS `vw_ordersummary`;
/*!50001 DROP VIEW IF EXISTS `vw_ordersummary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ordersummary` AS SELECT 
 1 AS `OrderID`,
 1 AS `CustomerName`,
 1 AS `StaffName`,
 1 AS `OrderDate`,
 1 AS `Status`,
 1 AS `TableNumber`,
 1 AS `TotalAmount`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'RestaurantDB'
--

--
-- Dumping routines for database 'RestaurantDB'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_AddOrderItem` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_AddOrderItem`(
    IN p_OrderID INT,
    IN p_ItemID INT,
    IN p_Quantity INT,
    OUT p_Message VARCHAR(200)
)
BEGIN
    DECLARE v_Price DECIMAL(10,2);
    DECLARE v_OrderStatus VARCHAR(50);
    
    SELECT Status INTO v_OrderStatus FROM Orders WHERE OrderID = p_OrderID;
    
    IF v_OrderStatus != 'Pending' THEN
        SET p_Message = 'Error: Can only add items to Pending orders.';
    ELSEIF NOT EXISTS (SELECT 1 FROM MenuItems WHERE ItemID = p_ItemID AND IsAvailable = 1) THEN
        SET p_Message = 'Error: Item not available.';
    ELSE
        SELECT Price INTO v_Price FROM MenuItems WHERE ItemID = p_ItemID;
        
        INSERT INTO OrderItems (OrderID, ItemID, Quantity, UnitPrice)
        VALUES (p_OrderID, p_ItemID, p_Quantity, v_Price);
        
        UPDATE Orders 
        SET TotalAmount = (SELECT SUM(Subtotal) FROM OrderItems WHERE OrderID = p_OrderID)
        WHERE OrderID = p_OrderID;
        
        SET p_Message = 'Item added successfully.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_PlaceOrder` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_PlaceOrder`(
    IN p_CustomerID INT,
    IN p_StaffID INT,
    IN p_TableNumber INT,
    OUT p_OrderID INT,
    OUT p_Message VARCHAR(200)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = p_StaffID AND IsActive = 1) THEN
        SET p_Message = 'Error: Invalid or inactive staff member.';
        SET p_OrderID = 0;
    ELSE
        INSERT INTO Orders (CustomerID, StaffID, TableNumber, Status)
        VALUES (p_CustomerID, p_StaffID, p_TableNumber, 'Pending');
        
        SET p_OrderID = LAST_INSERT_ID();
        SET p_Message = 'Order placed successfully.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ProcessPayment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ProcessPayment`(
    IN p_OrderID INT,
    IN p_PaymentMethod VARCHAR(50),
    OUT p_Message VARCHAR(200)
)
BEGIN
    DECLARE v_Total DECIMAL(10,2);
    DECLARE v_Status VARCHAR(50);
    
    SELECT TotalAmount, Status INTO v_Total, v_Status 
    FROM Orders WHERE OrderID = p_OrderID;
    
    IF v_Status = 'Cancelled' THEN
        SET p_Message = 'Error: Cannot pay for a cancelled order.';
    ELSEIF EXISTS (SELECT 1 FROM Payments WHERE OrderID = p_OrderID) THEN
        SET p_Message = 'Error: Order already paid.';
    ELSE
        INSERT INTO Payments (OrderID, Amount, PaymentMethod)
        VALUES (p_OrderID, v_Total, p_PaymentMethod);
        
        UPDATE Orders SET Status = 'Served' WHERE OrderID = p_OrderID;
        
        UPDATE Customers 
        SET LoyaltyPoints = LoyaltyPoints + FLOOR(v_Total)
        WHERE CustomerID = (SELECT CustomerID FROM Orders WHERE OrderID = p_OrderID);
        
        SET p_Message = CONCAT('Payment of $', v_Total, ' processed successfully.');
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_menuperformance`
--

/*!50001 DROP VIEW IF EXISTS `vw_menuperformance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_menuperformance` AS select `mi`.`ItemName` AS `ItemName`,`cat`.`CategoryName` AS `CategoryName`,`mi`.`Price` AS `Price`,count(`oi`.`OrderItemID`) AS `TimesOrdered`,sum(`oi`.`Quantity`) AS `TotalQuantitySold`,sum(`oi`.`Subtotal`) AS `TotalRevenue` from ((`menuitems` `mi` join `categories` `cat` on((`mi`.`CategoryID` = `cat`.`CategoryID`))) left join `orderitems` `oi` on((`mi`.`ItemID` = `oi`.`ItemID`))) group by `mi`.`ItemID`,`mi`.`ItemName`,`cat`.`CategoryName`,`mi`.`Price` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ordersummary`
--

/*!50001 DROP VIEW IF EXISTS `vw_ordersummary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ordersummary` AS select `o`.`OrderID` AS `OrderID`,concat(`c`.`FirstName`,' ',`c`.`LastName`) AS `CustomerName`,concat(`s`.`FirstName`,' ',`s`.`LastName`) AS `StaffName`,`o`.`OrderDate` AS `OrderDate`,`o`.`Status` AS `Status`,`o`.`TableNumber` AS `TableNumber`,`o`.`TotalAmount` AS `TotalAmount` from ((`orders` `o` left join `customers` `c` on((`o`.`CustomerID` = `c`.`CustomerID`))) join `staff` `s` on((`o`.`StaffID` = `s`.`StaffID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-19 22:16:04

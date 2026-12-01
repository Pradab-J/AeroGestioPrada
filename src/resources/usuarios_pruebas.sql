-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: gestionaerolinea
-- ------------------------------------------------------
-- Server version	9.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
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


--
-- Table structure for table `aerolineas`
--

DROP TABLE IF EXISTS `aerolineas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aerolineas` (
  `id_aerolinea` int NOT NULL AUTO_INCREMENT,
  `nombre_aerolinea` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `correo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `contacto` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_aerolinea`),
  UNIQUE KEY `id_aerolinea_UNIQUE` (`id_aerolinea`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aerolineas`
--

LOCK TABLES `aerolineas` WRITE;
/*!40000 ALTER TABLE `aerolineas` DISABLE KEYS */;
INSERT INTO `aerolineas` VALUES (14,'Avianca','servicioalcliente@avianca.com','6014013434'),(15,'LATAM Airlines Colombia','servicioalcliente@latam.com','6015185800'),(16,'Wingo','servicioalcliente@wingo.com','6013078133'),(17,'JetSMART Airlines Colombia','contacto@jetsmart.com','6013489581'),(18,'SATENA','servicioalcliente@satena.com','6017942211'),(19,'Clic Air','contacto@clicair.co','6046041290'),(20,'Copa Airlines','reservas@copaair.com','6013209090');
/*!40000 ALTER TABLE `aerolineas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aeropuerto`
--

DROP TABLE IF EXISTS `aeropuerto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aeropuerto` (
  `id_aeropuerto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `codigo_iata` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ciudad` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pais` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_aeropuerto`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aeropuerto`
--

LOCK TABLES `aeropuerto` WRITE;
/*!40000 ALTER TABLE `aeropuerto` DISABLE KEYS */;
INSERT INTO `aeropuerto` VALUES (16,'Aeropuerto Internacional El Dorado','BOG','Bogotá','Colombia'),(17,'Aeropuerto Internacional José María Córdova','MDE','Rionegro','Colombia'),(18,'Aeropuerto Internacional Alfonso Bonilla Aragón','CLO','Cali','Colombia'),(19,'Aeropuerto Gustavo Artunduaga Paredes','FLA','Florencia','Colombia'),(20,'Aeropuerto Internacional Rafael Núñez','CTG','Cartagena','Colombia'),(21,'Aeropuerto Internacional Simón Bolívar','SMR','Santa Marta','Colombia'),(22,'Aeropuerto Internacional Ernesto Cortissoz','BAQ','Barranquilla','Colombia'),(23,'Aeropuerto Internacional Palonegro','BGA','Bucaramanga','Colombia'),(24,'Aeropuerto Internacional Matecaña','PEI','Pereira','Colombia'),(25,'Aeropuerto Internacional Camilo Daza','CUC','Cúcuta','Colombia'),(26,'Aeropuerto Internacional Gustavo Rojas Pinilla','ADZ','San Andrés','Colombia');
/*!40000 ALTER TABLE `aeropuerto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asiento`
--

DROP TABLE IF EXISTS `asiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asiento` (
  `id_asiento` int NOT NULL AUTO_INCREMENT,
  `num_asiento` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `clase` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_vuelo` int DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_asiento`),
  KEY `fk_asiento_vuelo` (`fk_vuelo`),
  CONSTRAINT `fk_asiento_vuelo` FOREIGN KEY (`fk_vuelo`) REFERENCES `vuelo` (`id_vuelo`)
) ENGINE=InnoDB AUTO_INCREMENT=2102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asiento`
--

LOCK TABLES `asiento` WRITE;
/*!40000 ALTER TABLE `asiento` DISABLE KEYS */;
INSERT INTO `asiento` VALUES (1508,'9F','ECONÓMICA','Disponible',28,80000.00),(1509,'12E','ECONÓMICA','Disponible',28,80000.00),(1510,'22E','ECONÓMICA','Disponible',28,80000.00),(1511,'5A','ECONÓMICA','Disponible',28,80000.00),(1512,'8A','ECONÓMICA','Disponible',28,80000.00),(1513,'16C','ECONÓMICA','Disponible',28,80000.00),(1514,'25E','ECONÓMICA','Disponible',28,80000.00),(1515,'4C','ECONÓMICA','Disponible',28,80000.00),(1516,'15E','ECONÓMICA','Disponible',28,80000.00),(1517,'19C','ECONÓMICA','Disponible',28,80000.00),(1518,'3D','BUSINESS','Disponible',28,150000.00),(1519,'20B','ECONÓMICA','Disponible',28,80000.00),(1520,'27A','ECONÓMICA','Disponible',28,80000.00),(1521,'3E','ECONÓMICA','Disponible',28,80000.00),(1522,'3F','ECONÓMICA','Disponible',28,80000.00),(1523,'18F','ECONÓMICA','Disponible',28,80000.00),(1524,'7C','ECONÓMICA','Disponible',28,80000.00),(1525,'23C','ECONÓMICA','Disponible',28,80000.00),(1526,'13C','ECONÓMICA','Disponible',28,80000.00),(1527,'26C','ECONÓMICA','Disponible',28,80000.00),(1528,'17A','ECONÓMICA','Disponible',28,80000.00),(1529,'6E','ECONÓMICA','Disponible',28,80000.00),(1530,'26B','ECONÓMICA','Disponible',28,80000.00),(1531,'21A','ECONÓMICA','Disponible',28,80000.00),(1532,'16B','ECONÓMICA','Disponible',28,80000.00),(1533,'11A','ECONÓMICA','Disponible',28,80000.00),(1534,'15F','ECONÓMICA','Disponible',28,80000.00),(1535,'4B','ECONÓMICA','Disponible',28,80000.00),(1536,'10B','ECONÓMICA','Disponible',28,80000.00),(1537,'19D','ECONÓMICA','Disponible',28,80000.00),(1538,'23D','ECONÓMICA','Disponible',28,80000.00),(1539,'28E','ECONÓMICA','Disponible',28,80000.00),(1540,'18E','ECONÓMICA','Disponible',28,80000.00),(1541,'13D','ECONÓMICA','Disponible',28,80000.00),(1542,'17B','ECONÓMICA','Disponible',28,80000.00),(1543,'7D','ECONÓMICA','Disponible',28,80000.00),(1544,'27B','ECONÓMICA','Disponible',28,80000.00),(1545,'12D','ECONÓMICA','Disponible',28,80000.00),(1546,'25F','ECONÓMICA','Disponible',28,80000.00),(1547,'1C','ECONÓMICA','Disponible',28,80000.00),(1548,'22D','ECONÓMICA','Disponible',28,80000.00),(1549,'2F','ECONÓMICA','Disponible',28,80000.00),(1550,'4E','ECONÓMICA','Disponible',28,80000.00),(1551,'17F','ECONÓMICA','Disponible',28,80000.00),(1552,'27F','ECONÓMICA','Disponible',28,80000.00),(1553,'21B','ECONÓMICA','Disponible',28,80000.00),(1554,'8C','ECONÓMICA','Disponible',28,80000.00),(1555,'24B','ECONÓMICA','Disponible',28,80000.00),(1556,'14B','ECONÓMICA','Disponible',28,80000.00),(1557,'9D','ECONÓMICA','Disponible',28,80000.00),(1558,'1E','ECONÓMICA','Disponible',28,80000.00),(1559,'5F','ECONÓMICA','Disponible',28,80000.00),(1560,'20A','ECONÓMICA','Disponible',28,80000.00),(1561,'2B','ECONÓMICA','Disponible',28,80000.00),(1562,'8F','ECONÓMICA','Disponible',28,80000.00),(1563,'21E','ECONÓMICA','Disponible',28,80000.00),(1564,'17C','ECONÓMICA','Disponible',28,80000.00),(1565,'7A','ECONÓMICA','Disponible',28,80000.00),(1566,'10A','ECONÓMICA','Disponible',28,80000.00),(1567,'26E','ECONÓMICA','Disponible',28,80000.00),(1568,'20D','ECONÓMICA','Disponible',28,80000.00),(1569,'3C','ECONÓMICA','Disponible',28,80000.00),(1570,'10D','ECONÓMICA','Disponible',28,80000.00),(1571,'16E','ECONÓMICA','Disponible',28,80000.00),(1572,'11B','ECONÓMICA','Disponible',28,80000.00),(1573,'1B','ECONÓMICA','Disponible',28,80000.00),(1574,'6C','ECONÓMICA','Disponible',28,80000.00),(1575,'7F','ECONÓMICA','Disponible',28,80000.00),(1576,'24E','ECONÓMICA','Disponible',28,80000.00),(1577,'27C','ECONÓMICA','Disponible',28,80000.00),(1578,'1B','BUSINESS','Disponible',28,150000.00),(1579,'22B','ECONÓMICA','Disponible',28,80000.00),(1580,'28F','ECONÓMICA','Disponible',28,80000.00),(1581,'12B','ECONÓMICA','Disponible',28,80000.00),(1582,'9A','ECONÓMICA','Disponible',28,80000.00),(1583,'13E','ECONÓMICA','Disponible',28,80000.00),(1584,'23E','ECONÓMICA','Disponible',28,80000.00),(1585,'23B','ECONÓMICA','Disponible',28,80000.00),(1586,'18C','ECONÓMICA','Disponible',28,80000.00),(1587,'28C','ECONÓMICA','Disponible',28,80000.00),(1588,'6F','ECONÓMICA','Disponible',28,80000.00),(1589,'19F','ECONÓMICA','Disponible',28,80000.00),(1590,'5C','ECONÓMICA','Disponible',28,80000.00),(1591,'14E','ECONÓMICA','Disponible',28,80000.00),(1592,'2C','BUSINESS','Disponible',28,150000.00),(1593,'13B','ECONÓMICA','Disponible',28,80000.00),(1594,'14D','ECONÓMICA','Disponible',28,80000.00),(1595,'20F','ECONÓMICA','Disponible',28,80000.00),(1596,'1C','BUSINESS','Disponible',28,150000.00),(1597,'3B','ECONÓMICA','Disponible',28,80000.00),(1598,'18B','ECONÓMICA','Disponible',28,80000.00),(1599,'10F','ECONÓMICA','Disponible',28,80000.00),(1600,'2B','BUSINESS','Disponible',28,150000.00),(1601,'28B','ECONÓMICA','Disponible',28,80000.00),(1602,'2D','ECONÓMICA','Disponible',28,80000.00),(1603,'11D','ECONÓMICA','Disponible',28,80000.00),(1604,'17D','ECONÓMICA','Disponible',28,80000.00),(1605,'27D','ECONÓMICA','Disponible',28,80000.00),(1606,'6B','ECONÓMICA','Disponible',28,80000.00),(1607,'21D','ECONÓMICA','Disponible',28,80000.00),(1608,'22A','ECONÓMICA','Disponible',28,80000.00),(1609,'5D','ECONÓMICA','Disponible',28,80000.00),(1610,'3A','BUSINESS','Disponible',28,150000.00),(1611,'25B','ECONÓMICA','Disponible',28,80000.00),(1612,'13F','ECONÓMICA','Disponible',28,80000.00),(1613,'8D','ECONÓMICA','Disponible',28,80000.00),(1614,'2E','ECONÓMICA','Disponible',28,80000.00),(1615,'23F','ECONÓMICA','Disponible',28,80000.00),(1616,'4F','ECONÓMICA','Disponible',28,80000.00),(1617,'15B','ECONÓMICA','Disponible',28,80000.00),(1618,'24D','ECONÓMICA','Disponible',28,80000.00),(1619,'9B','ECONÓMICA','Disponible',28,80000.00),(1620,'18A','ECONÓMICA','Disponible',28,80000.00),(1621,'24C','ECONÓMICA','Disponible',28,80000.00),(1622,'28A','ECONÓMICA','Disponible',28,80000.00),(1623,'14C','ECONÓMICA','Disponible',28,80000.00),(1624,'17E','ECONÓMICA','Disponible',28,80000.00),(1625,'27E','ECONÓMICA','Disponible',28,80000.00),(1626,'1F','ECONÓMICA','Disponible',28,80000.00),(1627,'2C','ECONÓMICA','Disponible',28,80000.00),(1628,'11E','ECONÓMICA','Disponible',28,80000.00),(1629,'5E','ECONÓMICA','Disponible',28,80000.00),(1630,'2A','BUSINESS','Disponible',28,150000.00),(1631,'12A','ECONÓMICA','Disponible',28,80000.00),(1632,'26F','ECONÓMICA','Disponible',28,80000.00),(1633,'25C','ECONÓMICA','Disponible',28,80000.00),(1634,'1D','BUSINESS','Disponible',28,150000.00),(1635,'16F','ECONÓMICA','Disponible',28,80000.00),(1636,'6A','ECONÓMICA','Disponible',28,80000.00),(1637,'15C','ECONÓMICA','Disponible',28,80000.00),(1638,'9C','ECONÓMICA','Disponible',28,80000.00),(1639,'20E','ECONÓMICA','Disponible',28,80000.00),(1640,'3B','BUSINESS','Disponible',28,150000.00),(1641,'19A','ECONÓMICA','Disponible',28,80000.00),(1642,'10E','ECONÓMICA','Disponible',28,80000.00),(1643,'19E','ECONÓMICA','Disponible',28,80000.00),(1644,'13A','ECONÓMICA','Disponible',28,80000.00),(1645,'6D','ECONÓMICA','Disponible',28,80000.00),(1646,'7E','ECONÓMICA','Disponible',28,80000.00),(1647,'14F','ECONÓMICA','Disponible',28,80000.00),(1648,'12C','ECONÓMICA','Disponible',28,80000.00),(1649,'1A','ECONÓMICA','Disponible',28,80000.00),(1650,'16A','ECONÓMICA','Disponible',28,80000.00),(1651,'24F','ECONÓMICA','Disponible',28,80000.00),(1652,'26A','ECONÓMICA','Disponible',28,80000.00),(1653,'2D','BUSINESS','Disponible',28,150000.00),(1654,'28D','ECONÓMICA','Disponible',28,80000.00),(1655,'4A','ECONÓMICA','Disponible',28,80000.00),(1656,'3C','BUSINESS','Disponible',28,150000.00),(1657,'5B','ECONÓMICA','Disponible',28,80000.00),(1658,'22C','ECONÓMICA','Disponible',28,80000.00),(1659,'19B','ECONÓMICA','Disponible',28,80000.00),(1660,'23A','ECONÓMICA','Disponible',28,80000.00),(1661,'18D','ECONÓMICA','Disponible',28,80000.00),(1662,'8B','ECONÓMICA','Disponible',28,80000.00),(1663,'3A','ECONÓMICA','Disponible',28,80000.00),(1664,'11C','ECONÓMICA','Disponible',28,80000.00),(1665,'22F','ECONÓMICA','Disponible',28,80000.00),(1666,'1D','ECONÓMICA','Disponible',28,80000.00),(1667,'12F','ECONÓMICA','Disponible',28,80000.00),(1668,'21C','ECONÓMICA','Disponible',28,80000.00),(1669,'4D','ECONÓMICA','Disponible',28,80000.00),(1670,'14A','ECONÓMICA','Disponible',28,80000.00),(1671,'15D','ECONÓMICA','Disponible',28,80000.00),(1672,'25D','ECONÓMICA','Disponible',28,80000.00),(1673,'9E','ECONÓMICA','Disponible',28,80000.00),(1674,'24A','ECONÓMICA','Disponible',28,80000.00),(1675,'11F','ECONÓMICA','Disponible',28,80000.00),(1676,'10C','ECONÓMICA','Disponible',28,80000.00),(1677,'21F','ECONÓMICA','Disponible',28,80000.00),(1678,'1A','BUSINESS','Disponible',28,150000.00),(1679,'2A','ECONÓMICA','Disponible',28,80000.00),(1680,'20C','ECONÓMICA','Disponible',28,80000.00),(1681,'3D','ECONÓMICA','Disponible',28,80000.00),(1682,'15A','ECONÓMICA','Disponible',28,80000.00),(1683,'26D','ECONÓMICA','Disponible',28,80000.00),(1684,'7B','ECONÓMICA','Disponible',28,80000.00),(1685,'16D','ECONÓMICA','Disponible',28,80000.00),(1686,'25A','ECONÓMICA','Disponible',28,80000.00),(1687,'8E','ECONÓMICA','Disponible',28,80000.00),(1688,'5A','ECONÓMICA','Disponible',26,80000.00),(1689,'8A','ECONÓMICA','Disponible',26,80000.00),(1690,'4C','ECONÓMICA','Disponible',26,80000.00),(1691,'7C','ECONÓMICA','Disponible',26,80000.00),(1692,'4B','ECONÓMICA','Disponible',26,80000.00),(1693,'10B','ECONÓMICA','Disponible',26,80000.00),(1694,'7D','ECONÓMICA','Disponible',26,80000.00),(1695,'1C','ECONÓMICA','Disponible',26,80000.00),(1696,'8C','ECONÓMICA','Disponible',26,80000.00),(1697,'9D','ECONÓMICA','Disponible',26,80000.00),(1698,'2B','ECONÓMICA','Disponible',26,80000.00),(1699,'7A','ECONÓMICA','Disponible',26,80000.00),(1700,'10A','ECONÓMICA','Disponible',26,80000.00),(1701,'3C','ECONÓMICA','Disponible',26,80000.00),(1702,'10D','ECONÓMICA','Disponible',26,80000.00),(1703,'1B','ECONÓMICA','Disponible',26,80000.00),(1704,'6C','ECONÓMICA','Disponible',26,80000.00),(1705,'1B','BUSINESS','Dañado',26,150000.00),(1706,'9A','ECONÓMICA','Disponible',26,80000.00),(1707,'5C','ECONÓMICA','Disponible',26,80000.00),(1708,'2C','BUSINESS','Disponible',26,150000.00),(1709,'1C','BUSINESS','Disponible',26,150000.00),(1710,'3B','ECONÓMICA','Disponible',26,80000.00),(1711,'2B','BUSINESS','Disponible',26,150000.00),(1712,'2D','ECONÓMICA','Disponible',26,80000.00),(1713,'6B','ECONÓMICA','Disponible',26,80000.00),(1714,'5D','ECONÓMICA','Disponible',26,80000.00),(1715,'8D','ECONÓMICA','Disponible',26,80000.00),(1716,'9B','ECONÓMICA','Disponible',26,80000.00),(1717,'2C','ECONÓMICA','Disponible',26,80000.00),(1718,'2A','BUSINESS','Disponible',26,150000.00),(1719,'1D','BUSINESS','Disponible',26,150000.00),(1720,'6A','ECONÓMICA','Disponible',26,80000.00),(1721,'9C','ECONÓMICA','Disponible',26,80000.00),(1722,'6D','ECONÓMICA','Disponible',26,80000.00),(1723,'1A','ECONÓMICA','Disponible',26,80000.00),(1724,'2D','BUSINESS','Disponible',26,150000.00),(1725,'4A','ECONÓMICA','Disponible',26,80000.00),(1726,'5B','ECONÓMICA','Disponible',26,80000.00),(1727,'8B','ECONÓMICA','Disponible',26,80000.00),(1728,'3A','ECONÓMICA','Disponible',26,80000.00),(1729,'1D','ECONÓMICA','Disponible',26,80000.00),(1730,'4D','ECONÓMICA','Disponible',26,80000.00),(1731,'10C','ECONÓMICA','Disponible',26,80000.00),(1732,'1A','BUSINESS','Dañado',26,150000.00),(1733,'2A','ECONÓMICA','Disponible',26,80000.00),(1734,'3D','ECONÓMICA','Disponible',26,80000.00),(1735,'7B','ECONÓMICA','Disponible',26,80000.00),(1736,'9F','ECONÓMICA','Disponible',27,80000.00),(1737,'12E','ECONÓMICA','Disponible',27,80000.00),(1738,'22E','ECONÓMICA','Disponible',27,80000.00),(1739,'5A','ECONÓMICA','Disponible',27,80000.00),(1740,'8A','ECONÓMICA','Disponible',27,80000.00),(1741,'16C','ECONÓMICA','Disponible',27,80000.00),(1742,'25E','ECONÓMICA','Disponible',27,80000.00),(1743,'4C','ECONÓMICA','Disponible',27,80000.00),(1744,'15E','ECONÓMICA','Disponible',27,80000.00),(1745,'19C','ECONÓMICA','Disponible',27,80000.00),(1746,'29C','ECONÓMICA','Disponible',27,80000.00),(1747,'3D','BUSINESS','Disponible',27,150000.00),(1748,'20B','ECONÓMICA','Disponible',27,80000.00),(1749,'27A','ECONÓMICA','Disponible',27,80000.00),(1750,'3E','ECONÓMICA','Disponible',27,80000.00),(1751,'3F','ECONÓMICA','Disponible',27,80000.00),(1752,'18F','ECONÓMICA','Disponible',27,80000.00),(1753,'7C','ECONÓMICA','Disponible',27,80000.00),(1754,'23C','ECONÓMICA','Disponible',27,80000.00),(1755,'13C','ECONÓMICA','Disponible',27,80000.00),(1756,'26C','ECONÓMICA','Disponible',27,80000.00),(1757,'17A','ECONÓMICA','Disponible',27,80000.00),(1758,'6E','ECONÓMICA','Disponible',27,80000.00),(1759,'26B','ECONÓMICA','Disponible',27,80000.00),(1760,'21A','ECONÓMICA','Disponible',27,80000.00),(1761,'16B','ECONÓMICA','Disponible',27,80000.00),(1762,'29D','ECONÓMICA','Disponible',27,80000.00),(1763,'11A','ECONÓMICA','Disponible',27,80000.00),(1764,'15F','ECONÓMICA','Disponible',27,80000.00),(1765,'4B','ECONÓMICA','Disponible',27,80000.00),(1766,'10B','ECONÓMICA','Disponible',27,80000.00),(1767,'19D','ECONÓMICA','Disponible',27,80000.00),(1768,'23D','ECONÓMICA','Disponible',27,80000.00),(1769,'28E','ECONÓMICA','Disponible',27,80000.00),(1770,'18E','ECONÓMICA','Disponible',27,80000.00),(1771,'13D','ECONÓMICA','Disponible',27,80000.00),(1772,'17B','ECONÓMICA','Disponible',27,80000.00),(1773,'7D','ECONÓMICA','Disponible',27,80000.00),(1774,'27B','ECONÓMICA','Disponible',27,80000.00),(1775,'12D','ECONÓMICA','Disponible',27,80000.00),(1776,'25F','ECONÓMICA','Disponible',27,80000.00),(1777,'1C','ECONÓMICA','Disponible',27,80000.00),(1778,'22D','ECONÓMICA','Disponible',27,80000.00),(1779,'2F','ECONÓMICA','Disponible',27,80000.00),(1780,'4E','ECONÓMICA','Disponible',27,80000.00),(1781,'17F','ECONÓMICA','Disponible',27,80000.00),(1782,'27F','ECONÓMICA','Disponible',27,80000.00),(1783,'21B','ECONÓMICA','Disponible',27,80000.00),(1784,'8C','ECONÓMICA','Disponible',27,80000.00),(1785,'24B','ECONÓMICA','Disponible',27,80000.00),(1786,'14B','ECONÓMICA','Disponible',27,80000.00),(1787,'9D','ECONÓMICA','Disponible',27,80000.00),(1788,'1E','ECONÓMICA','Disponible',27,80000.00),(1789,'5F','ECONÓMICA','Disponible',27,80000.00),(1790,'20A','ECONÓMICA','Disponible',27,80000.00),(1791,'2B','ECONÓMICA','Disponible',27,80000.00),(1792,'8F','ECONÓMICA','Disponible',27,80000.00),(1793,'21E','ECONÓMICA','Disponible',27,80000.00),(1794,'17C','ECONÓMICA','Disponible',27,80000.00),(1795,'7A','ECONÓMICA','Disponible',27,80000.00),(1796,'10A','ECONÓMICA','Disponible',27,80000.00),(1797,'26E','ECONÓMICA','Disponible',27,80000.00),(1798,'20D','ECONÓMICA','Disponible',27,80000.00),(1799,'3C','ECONÓMICA','Disponible',27,80000.00),(1800,'10D','ECONÓMICA','Disponible',27,80000.00),(1801,'16E','ECONÓMICA','Disponible',27,80000.00),(1802,'11B','ECONÓMICA','Disponible',27,80000.00),(1803,'1B','ECONÓMICA','Disponible',27,80000.00),(1804,'6C','ECONÓMICA','Disponible',27,80000.00),(1805,'7F','ECONÓMICA','Disponible',27,80000.00),(1806,'24E','ECONÓMICA','Disponible',27,80000.00),(1807,'27C','ECONÓMICA','Disponible',27,80000.00),(1808,'1B','BUSINESS','Disponible',27,150000.00),(1809,'22B','ECONÓMICA','Disponible',27,80000.00),(1810,'28F','ECONÓMICA','Disponible',27,80000.00),(1811,'12B','ECONÓMICA','Disponible',27,80000.00),(1812,'9A','ECONÓMICA','Disponible',27,80000.00),(1813,'13E','ECONÓMICA','Disponible',27,80000.00),(1814,'23E','ECONÓMICA','Disponible',27,80000.00),(1815,'23B','ECONÓMICA','Disponible',27,80000.00),(1816,'18C','ECONÓMICA','Disponible',27,80000.00),(1817,'28C','ECONÓMICA','Disponible',27,80000.00),(1818,'6F','ECONÓMICA','Disponible',27,80000.00),(1819,'19F','ECONÓMICA','Disponible',27,80000.00),(1820,'5C','ECONÓMICA','Disponible',27,80000.00),(1821,'14E','ECONÓMICA','Disponible',27,80000.00),(1822,'2C','BUSINESS','Disponible',27,150000.00),(1823,'13B','ECONÓMICA','Disponible',27,80000.00),(1824,'29F','ECONÓMICA','Disponible',27,80000.00),(1825,'14D','ECONÓMICA','Disponible',27,80000.00),(1826,'20F','ECONÓMICA','Disponible',27,80000.00),(1827,'1C','BUSINESS','Disponible',27,150000.00),(1828,'3B','ECONÓMICA','Disponible',27,80000.00),(1829,'18B','ECONÓMICA','Disponible',27,80000.00),(1830,'10F','ECONÓMICA','Disponible',27,80000.00),(1831,'2B','BUSINESS','Disponible',27,150000.00),(1832,'28B','ECONÓMICA','Disponible',27,80000.00),(1833,'2D','ECONÓMICA','Disponible',27,80000.00),(1834,'11D','ECONÓMICA','Disponible',27,80000.00),(1835,'17D','ECONÓMICA','Disponible',27,80000.00),(1836,'27D','ECONÓMICA','Disponible',27,80000.00),(1837,'6B','ECONÓMICA','Disponible',27,80000.00),(1838,'21D','ECONÓMICA','Disponible',27,80000.00),(1839,'22A','ECONÓMICA','Disponible',27,80000.00),(1840,'5D','ECONÓMICA','Disponible',27,80000.00),(1841,'3A','BUSINESS','Disponible',27,150000.00),(1842,'25B','ECONÓMICA','Disponible',27,80000.00),(1843,'13F','ECONÓMICA','Disponible',27,80000.00),(1844,'8D','ECONÓMICA','Disponible',27,80000.00),(1845,'2E','ECONÓMICA','Disponible',27,80000.00),(1846,'23F','ECONÓMICA','Disponible',27,80000.00),(1847,'4F','ECONÓMICA','Disponible',27,80000.00),(1848,'15B','ECONÓMICA','Disponible',27,80000.00),(1849,'24D','ECONÓMICA','Disponible',27,80000.00),(1850,'9B','ECONÓMICA','Disponible',27,80000.00),(1851,'18A','ECONÓMICA','Disponible',27,80000.00),(1852,'24C','ECONÓMICA','Disponible',27,80000.00),(1853,'28A','ECONÓMICA','Disponible',27,80000.00),(1854,'14C','ECONÓMICA','Disponible',27,80000.00),(1855,'17E','ECONÓMICA','Disponible',27,80000.00),(1856,'27E','ECONÓMICA','Disponible',27,80000.00),(1857,'1F','ECONÓMICA','Disponible',27,80000.00),(1858,'2C','ECONÓMICA','Disponible',27,80000.00),(1859,'11E','ECONÓMICA','Disponible',27,80000.00),(1860,'5E','ECONÓMICA','Disponible',27,80000.00),(1861,'2A','BUSINESS','Disponible',27,150000.00),(1862,'12A','ECONÓMICA','Disponible',27,80000.00),(1863,'26F','ECONÓMICA','Disponible',27,80000.00),(1864,'25C','ECONÓMICA','Disponible',27,80000.00),(1865,'1D','BUSINESS','Disponible',27,150000.00),(1866,'16F','ECONÓMICA','Disponible',27,80000.00),(1867,'6A','ECONÓMICA','Disponible',27,80000.00),(1868,'15C','ECONÓMICA','Disponible',27,80000.00),(1869,'9C','ECONÓMICA','Disponible',27,80000.00),(1870,'20E','ECONÓMICA','Disponible',27,80000.00),(1871,'29A','ECONÓMICA','Disponible',27,80000.00),(1872,'3B','BUSINESS','Disponible',27,150000.00),(1873,'19A','ECONÓMICA','Disponible',27,80000.00),(1874,'10E','ECONÓMICA','Disponible',27,80000.00),(1875,'19E','ECONÓMICA','Disponible',27,80000.00),(1876,'13A','ECONÓMICA','Disponible',27,80000.00),(1877,'29E','ECONÓMICA','Disponible',27,80000.00),(1878,'6D','ECONÓMICA','Disponible',27,80000.00),(1879,'7E','ECONÓMICA','Disponible',27,80000.00),(1880,'14F','ECONÓMICA','Disponible',27,80000.00),(1881,'12C','ECONÓMICA','Disponible',27,80000.00),(1882,'1A','ECONÓMICA','Disponible',27,80000.00),(1883,'16A','ECONÓMICA','Disponible',27,80000.00),(1884,'24F','ECONÓMICA','Disponible',27,80000.00),(1885,'26A','ECONÓMICA','Disponible',27,80000.00),(1886,'2D','BUSINESS','Disponible',27,150000.00),(1887,'28D','ECONÓMICA','Disponible',27,80000.00),(1888,'4A','ECONÓMICA','Disponible',27,80000.00),(1889,'3C','BUSINESS','Disponible',27,150000.00),(1890,'5B','ECONÓMICA','Disponible',27,80000.00),(1891,'22C','ECONÓMICA','Disponible',27,80000.00),(1892,'19B','ECONÓMICA','Disponible',27,80000.00),(1893,'23A','ECONÓMICA','Disponible',27,80000.00),(1894,'18D','ECONÓMICA','Disponible',27,80000.00),(1895,'8B','ECONÓMICA','Disponible',27,80000.00),(1896,'3A','ECONÓMICA','Disponible',27,80000.00),(1897,'11C','ECONÓMICA','Disponible',27,80000.00),(1898,'22F','ECONÓMICA','Disponible',27,80000.00),(1899,'1D','ECONÓMICA','Disponible',27,80000.00),(1900,'12F','ECONÓMICA','Disponible',27,80000.00),(1901,'21C','ECONÓMICA','Disponible',27,80000.00),(1902,'4D','ECONÓMICA','Disponible',27,80000.00),(1903,'29B','ECONÓMICA','Disponible',27,80000.00),(1904,'14A','ECONÓMICA','Disponible',27,80000.00),(1905,'15D','ECONÓMICA','Disponible',27,80000.00),(1906,'25D','ECONÓMICA','Disponible',27,80000.00),(1907,'9E','ECONÓMICA','Disponible',27,80000.00),(1908,'24A','ECONÓMICA','Disponible',27,80000.00),(1909,'11F','ECONÓMICA','Disponible',27,80000.00),(1910,'10C','ECONÓMICA','Disponible',27,80000.00),(1911,'21F','ECONÓMICA','Disponible',27,80000.00),(1912,'1A','BUSINESS','Disponible',27,150000.00),(1913,'2A','ECONÓMICA','Disponible',27,80000.00),(1914,'20C','ECONÓMICA','Disponible',27,80000.00),(1915,'3D','ECONÓMICA','Disponible',27,80000.00),(1916,'15A','ECONÓMICA','Disponible',27,80000.00),(1917,'26D','ECONÓMICA','Disponible',27,80000.00),(1918,'7B','ECONÓMICA','Disponible',27,80000.00),(1919,'16D','ECONÓMICA','Disponible',27,80000.00),(1920,'25A','ECONÓMICA','Disponible',27,80000.00),(1921,'8E','ECONÓMICA','Disponible',27,80000.00),(1922,'9F','ECONÓMICA','Disponible',29,80000.00),(1923,'12E','ECONÓMICA','Disponible',29,80000.00),(1924,'22E','ECONÓMICA','Disponible',29,80000.00),(1925,'5A','ECONÓMICA','Disponible',29,80000.00),(1926,'8A','ECONÓMICA','Disponible',29,80000.00),(1927,'16C','ECONÓMICA','Disponible',29,80000.00),(1928,'25E','ECONÓMICA','Disponible',29,80000.00),(1929,'4C','ECONÓMICA','Disponible',29,80000.00),(1930,'15E','ECONÓMICA','Disponible',29,80000.00),(1931,'19C','ECONÓMICA','Disponible',29,80000.00),(1932,'3D','BUSINESS','Disponible',29,150000.00),(1933,'20B','ECONÓMICA','Disponible',29,80000.00),(1934,'27A','ECONÓMICA','Disponible',29,80000.00),(1935,'3E','ECONÓMICA','Disponible',29,80000.00),(1936,'3F','ECONÓMICA','Disponible',29,80000.00),(1937,'18F','ECONÓMICA','Disponible',29,80000.00),(1938,'7C','ECONÓMICA','Disponible',29,80000.00),(1939,'23C','ECONÓMICA','Disponible',29,80000.00),(1940,'13C','ECONÓMICA','Disponible',29,80000.00),(1941,'26C','ECONÓMICA','Disponible',29,80000.00),(1942,'17A','ECONÓMICA','Disponible',29,80000.00),(1943,'6E','ECONÓMICA','Disponible',29,80000.00),(1944,'26B','ECONÓMICA','Disponible',29,80000.00),(1945,'21A','ECONÓMICA','Disponible',29,80000.00),(1946,'16B','ECONÓMICA','Disponible',29,80000.00),(1947,'11A','ECONÓMICA','Disponible',29,80000.00),(1948,'15F','ECONÓMICA','Disponible',29,80000.00),(1949,'4B','ECONÓMICA','Disponible',29,80000.00),(1950,'10B','ECONÓMICA','Disponible',29,80000.00),(1951,'19D','ECONÓMICA','Disponible',29,80000.00),(1952,'23D','ECONÓMICA','Disponible',29,80000.00),(1953,'28E','ECONÓMICA','Disponible',29,80000.00),(1954,'18E','ECONÓMICA','Disponible',29,80000.00),(1955,'13D','ECONÓMICA','Disponible',29,80000.00),(1956,'17B','ECONÓMICA','Disponible',29,80000.00),(1957,'7D','ECONÓMICA','Disponible',29,80000.00),(1958,'27B','ECONÓMICA','Disponible',29,80000.00),(1959,'12D','ECONÓMICA','Disponible',29,80000.00),(1960,'25F','ECONÓMICA','Disponible',29,80000.00),(1961,'1C','ECONÓMICA','Disponible',29,80000.00),(1962,'22D','ECONÓMICA','Disponible',29,80000.00),(1963,'2F','ECONÓMICA','Disponible',29,80000.00),(1964,'4E','ECONÓMICA','Disponible',29,80000.00),(1965,'17F','ECONÓMICA','Disponible',29,80000.00),(1966,'27F','ECONÓMICA','Disponible',29,80000.00),(1967,'21B','ECONÓMICA','Disponible',29,80000.00),(1968,'8C','ECONÓMICA','Disponible',29,80000.00),(1969,'24B','ECONÓMICA','Disponible',29,80000.00),(1970,'14B','ECONÓMICA','Disponible',29,80000.00),(1971,'9D','ECONÓMICA','Disponible',29,80000.00),(1972,'1E','ECONÓMICA','Disponible',29,80000.00),(1973,'5F','ECONÓMICA','Disponible',29,80000.00),(1974,'20A','ECONÓMICA','Disponible',29,80000.00),(1975,'2B','ECONÓMICA','Disponible',29,80000.00),(1976,'8F','ECONÓMICA','Disponible',29,80000.00),(1977,'21E','ECONÓMICA','Disponible',29,80000.00),(1978,'17C','ECONÓMICA','Disponible',29,80000.00),(1979,'7A','ECONÓMICA','Disponible',29,80000.00),(1980,'10A','ECONÓMICA','Disponible',29,80000.00),(1981,'26E','ECONÓMICA','Disponible',29,80000.00),(1982,'20D','ECONÓMICA','Disponible',29,80000.00),(1983,'3C','ECONÓMICA','Disponible',29,80000.00),(1984,'10D','ECONÓMICA','Disponible',29,80000.00),(1985,'16E','ECONÓMICA','Disponible',29,80000.00),(1986,'11B','ECONÓMICA','Disponible',29,80000.00),(1987,'1B','ECONÓMICA','Disponible',29,80000.00),(1988,'6C','ECONÓMICA','Disponible',29,80000.00),(1989,'7F','ECONÓMICA','Disponible',29,80000.00),(1990,'24E','ECONÓMICA','Disponible',29,80000.00),(1991,'27C','ECONÓMICA','Disponible',29,80000.00),(1992,'1B','BUSINESS','Mantenimiento',29,150000.00),(1993,'22B','ECONÓMICA','Disponible',29,80000.00),(1994,'28F','ECONÓMICA','Disponible',29,80000.00),(1995,'12B','ECONÓMICA','Disponible',29,80000.00),(1996,'9A','ECONÓMICA','Disponible',29,80000.00),(1997,'13E','ECONÓMICA','Disponible',29,80000.00),(1998,'23E','ECONÓMICA','Disponible',29,80000.00),(1999,'23B','ECONÓMICA','Disponible',29,80000.00),(2000,'18C','ECONÓMICA','Disponible',29,80000.00),(2001,'28C','ECONÓMICA','Disponible',29,80000.00),(2002,'6F','ECONÓMICA','Disponible',29,80000.00),(2003,'19F','ECONÓMICA','Disponible',29,80000.00),(2004,'5C','ECONÓMICA','Disponible',29,80000.00),(2005,'14E','ECONÓMICA','Disponible',29,80000.00),(2006,'2C','BUSINESS','Ocupado',29,150000.00),(2007,'13B','ECONÓMICA','Disponible',29,80000.00),(2008,'14D','ECONÓMICA','Disponible',29,80000.00),(2009,'20F','ECONÓMICA','Disponible',29,80000.00),(2010,'1C','BUSINESS','Mantenimiento',29,150000.00),(2011,'3B','ECONÓMICA','Disponible',29,80000.00),(2012,'18B','ECONÓMICA','Disponible',29,80000.00),(2013,'10F','ECONÓMICA','Disponible',29,80000.00),(2014,'2B','BUSINESS','Disponible',29,150000.00),(2015,'28B','ECONÓMICA','Disponible',29,80000.00),(2016,'2D','ECONÓMICA','Disponible',29,80000.00),(2017,'11D','ECONÓMICA','Disponible',29,80000.00),(2018,'17D','ECONÓMICA','Disponible',29,80000.00),(2019,'27D','ECONÓMICA','Disponible',29,80000.00),(2020,'6B','ECONÓMICA','Disponible',29,80000.00),(2021,'21D','ECONÓMICA','Disponible',29,80000.00),(2022,'22A','ECONÓMICA','Disponible',29,80000.00),(2023,'5D','ECONÓMICA','Disponible',29,80000.00),(2024,'3A','BUSINESS','Disponible',29,150000.00),(2025,'25B','ECONÓMICA','Disponible',29,80000.00),(2026,'13F','ECONÓMICA','Disponible',29,80000.00),(2027,'8D','ECONÓMICA','Disponible',29,80000.00),(2028,'2E','ECONÓMICA','Disponible',29,80000.00),(2029,'23F','ECONÓMICA','Disponible',29,80000.00),(2030,'4F','ECONÓMICA','Disponible',29,80000.00),(2031,'15B','ECONÓMICA','Disponible',29,80000.00),(2032,'24D','ECONÓMICA','Disponible',29,80000.00),(2033,'9B','ECONÓMICA','Disponible',29,80000.00),(2034,'18A','ECONÓMICA','Disponible',29,80000.00),(2035,'24C','ECONÓMICA','Disponible',29,80000.00),(2036,'28A','ECONÓMICA','Disponible',29,80000.00),(2037,'14C','ECONÓMICA','Disponible',29,80000.00),(2038,'17E','ECONÓMICA','Disponible',29,80000.00),(2039,'27E','ECONÓMICA','Disponible',29,80000.00),(2040,'1F','ECONÓMICA','Disponible',29,80000.00),(2041,'2C','ECONÓMICA','Disponible',29,80000.00),(2042,'11E','ECONÓMICA','Disponible',29,80000.00),(2043,'5E','ECONÓMICA','Disponible',29,80000.00),(2044,'2A','BUSINESS','Disponible',29,150000.00),(2045,'12A','ECONÓMICA','Disponible',29,80000.00),(2046,'26F','ECONÓMICA','Disponible',29,80000.00),(2047,'25C','ECONÓMICA','Disponible',29,80000.00),(2048,'1D','BUSINESS','Mantenimiento',29,150000.00),(2049,'16F','ECONÓMICA','Disponible',29,80000.00),(2050,'6A','ECONÓMICA','Disponible',29,80000.00),(2051,'15C','ECONÓMICA','Disponible',29,80000.00),(2052,'9C','ECONÓMICA','Disponible',29,80000.00),(2053,'20E','ECONÓMICA','Disponible',29,80000.00),(2054,'3B','BUSINESS','Disponible',29,150000.00),(2055,'19A','ECONÓMICA','Disponible',29,80000.00),(2056,'10E','ECONÓMICA','Disponible',29,80000.00),(2057,'19E','ECONÓMICA','Disponible',29,80000.00),(2058,'13A','ECONÓMICA','Disponible',29,80000.00),(2059,'6D','ECONÓMICA','Disponible',29,80000.00),(2060,'7E','ECONÓMICA','Disponible',29,80000.00),(2061,'14F','ECONÓMICA','Disponible',29,80000.00),(2062,'12C','ECONÓMICA','Disponible',29,80000.00),(2063,'1A','ECONÓMICA','Disponible',29,80000.00),(2064,'16A','ECONÓMICA','Disponible',29,80000.00),(2065,'24F','ECONÓMICA','Disponible',29,80000.00),(2066,'26A','ECONÓMICA','Disponible',29,80000.00),(2067,'2D','BUSINESS','Disponible',29,150000.00),(2068,'28D','ECONÓMICA','Disponible',29,80000.00),(2069,'4A','ECONÓMICA','Disponible',29,80000.00),(2070,'3C','BUSINESS','Disponible',29,150000.00),(2071,'5B','ECONÓMICA','Disponible',29,80000.00),(2072,'22C','ECONÓMICA','Disponible',29,80000.00),(2073,'19B','ECONÓMICA','Disponible',29,80000.00),(2074,'23A','ECONÓMICA','Disponible',29,80000.00),(2075,'18D','ECONÓMICA','Disponible',29,80000.00),(2076,'8B','ECONÓMICA','Disponible',29,80000.00),(2077,'3A','ECONÓMICA','Disponible',29,80000.00),(2078,'11C','ECONÓMICA','Disponible',29,80000.00),(2079,'22F','ECONÓMICA','Disponible',29,80000.00),(2080,'1D','ECONÓMICA','Disponible',29,80000.00),(2081,'12F','ECONÓMICA','Disponible',29,80000.00),(2082,'21C','ECONÓMICA','Disponible',29,80000.00),(2083,'4D','ECONÓMICA','Disponible',29,80000.00),(2084,'14A','ECONÓMICA','Disponible',29,80000.00),(2085,'15D','ECONÓMICA','Disponible',29,80000.00),(2086,'25D','ECONÓMICA','Disponible',29,80000.00),(2087,'9E','ECONÓMICA','Disponible',29,80000.00),(2088,'24A','ECONÓMICA','Disponible',29,80000.00),(2089,'11F','ECONÓMICA','Disponible',29,80000.00),(2090,'10C','ECONÓMICA','Disponible',29,80000.00),(2091,'21F','ECONÓMICA','Disponible',29,80000.00),(2092,'1A','BUSINESS','Mantenimiento',29,150000.00),(2093,'2A','ECONÓMICA','Disponible',29,80000.00),(2094,'20C','ECONÓMICA','Disponible',29,80000.00),(2095,'3D','ECONÓMICA','Disponible',29,80000.00),(2096,'15A','ECONÓMICA','Disponible',29,80000.00),(2097,'26D','ECONÓMICA','Disponible',29,80000.00),(2098,'7B','ECONÓMICA','Disponible',29,80000.00),(2099,'16D','ECONÓMICA','Disponible',29,80000.00),(2100,'25A','ECONÓMICA','Disponible',29,80000.00),(2101,'8E','ECONÓMICA','Disponible',29,80000.00);
/*!40000 ALTER TABLE `asiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avion`
--

DROP TABLE IF EXISTS `avion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avion` (
  `modelo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `año` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `capacidad` int NOT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fk_aerolinea` int NOT NULL,
  PRIMARY KEY (`modelo`),
  KEY `fk_aerolineas_idx` (`fk_aerolinea`),
  CONSTRAINT `fk_aerolineas` FOREIGN KEY (`fk_aerolinea`) REFERENCES `aerolineas` (`id_aerolinea`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avion`
--

LOCK TABLES `avion` WRITE;
/*!40000 ALTER TABLE `avion` DISABLE KEYS */;
INSERT INTO `avion` VALUES ('Airbus A320','2022',180,'Activo',14),('Airbus A320 Testing','2022',180,'Activo',14),('Airbus A320neo','2023',186,'Activo',15),('Airbus A320neo JS','2024',186,'Activo',17),('ATR 42-500','2020',48,'Activo',18),('ATR 42-500 CL','2021',48,'Activo',19),('Boeing 737-800','2021',186,'Activo',16),('Boeing 737-800 CM','2022',160,'Activo',20);
/*!40000 ALTER TABLE `avion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avion_asientos`
--

DROP TABLE IF EXISTS `avion_asientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avion_asientos` (
  `id_clase` int NOT NULL AUTO_INCREMENT,
  `nombre_clase` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `filas` int DEFAULT NULL,
  `distribucion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_avion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_clase`),
  KEY `fk_avion` (`fk_avion`),
  CONSTRAINT `avion_asientos_ibfk_1` FOREIGN KEY (`fk_avion`) REFERENCES `avion` (`modelo`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avion_asientos`
--

LOCK TABLES `avion_asientos` WRITE;
/*!40000 ALTER TABLE `avion_asientos` DISABLE KEYS */;
INSERT INTO `avion_asientos` VALUES (20,'Business',4,'2-2','Boeing 737-800 CM'),(21,'Económica',24,'3-3','Boeing 737-800 CM'),(22,'Business',3,'2-2','Airbus A320'),(23,'Económica',28,'3-3','Airbus A320'),(24,'Business',3,'2-2','Airbus A320neo'),(25,'Económica',29,'3-3','Airbus A320neo'),(26,'Business',3,'2-2','Boeing 737-800'),(27,'Económica',29,'3-3','Boeing 737-800'),(28,'Business',3,'2-2','Airbus A320neo JS'),(29,'Económica',29,'3-3','Airbus A320neo JS'),(30,'Business',2,'2-2','ATR 42-500'),(31,'Económica',10,'2-2','ATR 42-500'),(32,'Business',2,'2-2','ATR 42-500 CL'),(33,'Económica',10,'2-2','ATR 42-500 CL');
/*!40000 ALTER TABLE `avion_asientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipaje`
--

DROP TABLE IF EXISTS `equipaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipaje` (
  `id_equipaje` int NOT NULL AUTO_INCREMENT,
  `peso` decimal(5,2) DEFAULT NULL,
  `estado` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_equipaje`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipaje`
--

LOCK TABLES `equipaje` WRITE;
/*!40000 ALTER TABLE `equipaje` DISABLE KEYS */;
INSERT INTO `equipaje` VALUES (21,3.00,'Registrado','Artículo personal',0.00),(22,10.00,'Registrado','Equipaje de cabina',0.00),(23,15.00,'Registrado','Equipaje de bodega',80000.00),(24,20.00,'Registrado','Equipaje de bodega',110000.00),(25,23.00,'Registrado','Equipaje de bodega',130000.00),(26,25.00,'Registrado','Equipaje especial',160000.00),(27,10.00,'Registrado','Equipaje de bodega 10 kg',30000.00);
/*!40000 ALTER TABLE `equipaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pasajeros`
--

DROP TABLE IF EXISTS `pasajeros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pasajeros` (
  `documento` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_documento` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `apellido` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `genero` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `nacionalidad` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `correo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pasajeros`
--

LOCK TABLES `pasajeros` WRITE;
/*!40000 ALTER TABLE `pasajeros` DISABLE KEYS */;
INSERT INTO `pasajeros` VALUES ('1020304050','CC','Carlos','Ramirez','Masculino','1990-05-15','Colombiana','3109876543','carlos.ramirez@nuevo.com'),('DEMO10002','CC','Laura','Martínez','Femenino','1995-08-23','Colombiana','3000000002','laura.martinez@example.com'),('DEMO10003','CC','Andrés','Gómez','Masculino','2000-02-15','Colombiana','3000000003','andres.gomez@example.com'),('DEMO10004','CC','Mariana','Rodríguez','Femenino','1999-11-07','Colombiana','3000000004','mariana.rodriguez@example.com'),('DEMO10005','CC','Santiago','López','Masculino','1997-06-19','Colombiana','3000000005','santiago.lopez@example.com'),('DEMO10006','CC','Valentina','Torres','Femenino','2001-03-30','Colombiana','3000000006','valentina.torres@example.com'),('DEMO10007','CC','Daniel','Ramírez','Masculino','1996-09-14','Colombiana','3000000007','daniel.ramirez@example.com'),('DEMO10008','CC','Camila','Hernández','Femenino','2002-12-05','Colombiana','3000000008','camila.hernandez@example.com');
/*!40000 ALTER TABLE `pasajeros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ruta`
--

DROP TABLE IF EXISTS `ruta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ruta` (
  `id_ruta` int NOT NULL AUTO_INCREMENT,
  `origen` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `destino` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `duracion` int DEFAULT NULL,
  `fk_aeropuerto` int DEFAULT NULL,
  PRIMARY KEY (`id_ruta`),
  KEY `fk_aeropuerto` (`fk_aeropuerto`),
  CONSTRAINT `ruta_ibfk_1` FOREIGN KEY (`fk_aeropuerto`) REFERENCES `aeropuerto` (`id_aeropuerto`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ruta`
--

LOCK TABLES `ruta` WRITE;
/*!40000 ALTER TABLE `ruta` DISABLE KEYS */;
INSERT INTO `ruta` VALUES (18,'Santa Marta','Bogotá',95,16),(19,'Cartagena','Bogotá',90,16),(20,'Florencia','Bogotá',90,16),(21,'Cali','Bogotá',65,16),(22,'Bogotá','Medellín',60,17),(23,'Bogotá','Cali',65,18),(24,'Bogotá','Florencia',90,19),(25,'Medellín','Cartagena',75,20),(26,'Bogotá','Cartagena',90,20),(27,'Bogotá','Santa Marta',95,21);
/*!40000 ALTER TABLE `ruta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tiquete`
--

DROP TABLE IF EXISTS `tiquete`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tiquete` (
  `id_tiquete` int NOT NULL AUTO_INCREMENT,
  `fecha_emision` date DEFAULT NULL,
  `reserva` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `metodo_pago` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_equipaje` int DEFAULT NULL,
  `fk_pasajero` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_asiento` int DEFAULT NULL,
  `fk_vuelo` int DEFAULT NULL,
  `precio_asiento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `precio_equipaje` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estado_reserva` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Activa',
  PRIMARY KEY (`id_tiquete`),
  KEY `fk_equipaje` (`fk_equipaje`),
  KEY `fk_pasajero` (`fk_pasajero`),
  KEY `fk_asiento` (`fk_asiento`),
  KEY `fk_vuelo` (`fk_vuelo`),
  CONSTRAINT `tiquete_ibfk_1` FOREIGN KEY (`fk_equipaje`) REFERENCES `equipaje` (`id_equipaje`),
  CONSTRAINT `tiquete_ibfk_2` FOREIGN KEY (`fk_pasajero`) REFERENCES `pasajeros` (`documento`),
  CONSTRAINT `tiquete_ibfk_3` FOREIGN KEY (`fk_asiento`) REFERENCES `asiento` (`id_asiento`),
  CONSTRAINT `tiquete_ibfk_4` FOREIGN KEY (`fk_vuelo`) REFERENCES `vuelo` (`id_vuelo`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tiquete`
--

LOCK TABLES `tiquete` WRITE;
/*!40000 ALTER TABLE `tiquete` DISABLE KEYS */;
INSERT INTO `tiquete` VALUES (16,'2026-11-10','RES-1794336275274','Tarjeta de credito',27,'1020304050',2006,29,150000.00,30000.00,180000.00,'Activa');
/*!40000 ALTER TABLE `tiquete` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `usuario` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contraseña` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rol` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'admin','1234','Administrador','Administrador','Activo'),(2,'adminInactivo','12345','Administrador Inactivo','Administrador','Inactivo'),(3,'usuarioNormal','12345','Usuario de Prueba','Usuario','Activo');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuelo`
--

DROP TABLE IF EXISTS `vuelo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vuelo` (
  `id_vuelo` int NOT NULL AUTO_INCREMENT,
  `fecha_salida` date DEFAULT NULL,
  `fecha_llegada` date DEFAULT NULL,
  `hora_salida` time DEFAULT NULL,
  `hora_llegada` time DEFAULT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_avion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fk_ruta` int DEFAULT NULL,
  PRIMARY KEY (`id_vuelo`),
  KEY `fk_avion_idx` (`fk_avion`),
  KEY `fk_ruta` (`fk_ruta`),
  CONSTRAINT `fk_avion` FOREIGN KEY (`fk_avion`) REFERENCES `avion` (`modelo`),
  CONSTRAINT `fk_ruta` FOREIGN KEY (`fk_ruta`) REFERENCES `ruta` (`id_ruta`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuelo`
--

LOCK TABLES `vuelo` WRITE;
/*!40000 ALTER TABLE `vuelo` DISABLE KEYS */;
INSERT INTO `vuelo` VALUES (25,'2026-10-30','2026-10-30','08:00:00','09:35:00','Disponible','Airbus A320',18),(26,'2026-12-11','2026-12-11','13:00:00','14:15:00','Disponible','ATR 42-500',25),(27,'2026-11-16','2026-11-16','15:00:00','16:35:00','Disponible','Boeing 737-800',27),(28,'2026-12-11','2026-12-11','13:00:00','14:15:00','Disponible','Airbus A320',25),(29,'2026-11-16','2026-11-16','15:00:00','16:35:00','Disponible','Airbus A320',27);
/*!40000 ALTER TABLE `vuelo` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 13:03:04

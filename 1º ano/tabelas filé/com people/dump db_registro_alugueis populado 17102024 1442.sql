CREATE DATABASE  IF NOT EXISTS `db_registro_alugueis` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_registro_alugueis`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_registro_alugueis
-- ------------------------------------------------------
-- Server version	8.2.0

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

--
-- Table structure for table `tb_aluguel`
--

DROP TABLE IF EXISTS `tb_aluguel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_aluguel` (
  `cd_cliente` int DEFAULT NULL,
  `cd_carro` int DEFAULT NULL,
  `dt_entrada` date DEFAULT NULL,
  `dt_saida` date DEFAULT NULL,
  `vl_aluguel` double DEFAULT NULL,
  KEY `fk_aluguel_cliente` (`cd_cliente`),
  KEY `fk_aluguel_carro` (`cd_carro`),
  CONSTRAINT `fk_aluguel_carro` FOREIGN KEY (`cd_carro`) REFERENCES `tb_carro` (`cd_carro`),
  CONSTRAINT `fk_aluguel_cliente` FOREIGN KEY (`cd_cliente`) REFERENCES `tb_cliente` (`cd_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_aluguel`
--

LOCK TABLES `tb_aluguel` WRITE;
/*!40000 ALTER TABLE `tb_aluguel` DISABLE KEYS */;
INSERT INTO `tb_aluguel` VALUES (101,201,'2024-01-10','2024-01-15',500),(102,202,'2024-02-05','2024-02-10',750),(103,203,'2024-03-12','2024-03-20',900),(104,204,'2024-04-01','2024-04-05',650),(105,205,'2024-05-20','2024-05-25',1100),(106,206,'2024-06-15','2024-06-22',850),(107,207,'2024-07-10','2024-07-15',600);
/*!40000 ALTER TABLE `tb_aluguel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_carro`
--

DROP TABLE IF EXISTS `tb_carro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_carro` (
  `cd_carro` int NOT NULL,
  `cd_numero_chassi` varchar(30) DEFAULT NULL,
  `nm_modelo` varchar(50) DEFAULT NULL,
  `nm_cor` varchar(30) DEFAULT NULL,
  `aa_carro` year DEFAULT NULL,
  `vl_carro` double DEFAULT NULL,
  PRIMARY KEY (`cd_carro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_carro`
--

LOCK TABLES `tb_carro` WRITE;
/*!40000 ALTER TABLE `tb_carro` DISABLE KEYS */;
INSERT INTO `tb_carro` VALUES (201,'9BWZZZ377VT004123','Fusca','azul',1978,15000),(202,'1HGCM82633A123456','Civic','preto',2020,90000),(203,'2C3CCACG8GH123456','Dodge Charger','vermelho',2019,120000),(204,'5N1AR2MN0EC123456','Pathfinder','branco',2021,150000),(205,'WDBUF56JX7A123456','Mercedes-Benz C-Class','prata',2018,200000),(206,'1FTEW1EF3JKD12345','Ford F-150','cinza',2022,180000),(207,'3CZRE3H5XJG123456','Honda HR-V','verde',2023,110000);
/*!40000 ALTER TABLE `tb_carro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_cliente`
--

DROP TABLE IF EXISTS `tb_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_cliente` (
  `cd_cliente` int NOT NULL,
  `cd_cpf` char(11) DEFAULT NULL,
  `nm_cliente` varchar(100) DEFAULT NULL,
  `cd_conta` varchar(20) DEFAULT NULL,
  `cd_telefone` varchar(20) DEFAULT NULL,
  `nm_cidade` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`cd_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cliente`
--

LOCK TABLES `tb_cliente` WRITE;
/*!40000 ALTER TABLE `tb_cliente` DISABLE KEYS */;
INSERT INTO `tb_cliente` VALUES (101,'12345678901','João Silva','1001','21987654321','Rio de Janeiro'),(102,'98765432100','Maria Oliveira','1002','21912345678','São Paulo'),(103,'11223344556','Carlos Pereira','1003','21998765432','Belo Horizonte'),(104,'99887766554','Ana Santos','1004','21987654320','Curitiba'),(105,'22334455667','Fernanda Lima','1005','21912345679','Porto Alegre'),(106,'33445566778','Roberto Costa','1006','21923456789','Salvador'),(107,'44556677889','Juliana Rocha','1007','21934567890','Florianópolis');
/*!40000 ALTER TABLE `tb_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_registro_alugueis'
--

--
-- Dumping routines for database 'db_registro_alugueis'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-10-17 14:43:00

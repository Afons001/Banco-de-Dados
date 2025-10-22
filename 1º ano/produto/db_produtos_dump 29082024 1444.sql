CREATE DATABASE  IF NOT EXISTS `db_cpr1i3` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_cpr1i3`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: db_cpr1i3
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
-- Table structure for table `item_pedido`
--

DROP TABLE IF EXISTS `item_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido` (
  `cd_pedido` int NOT NULL,
  `cd_produto` int NOT NULL,
  `qt_produto` int DEFAULT NULL,
  PRIMARY KEY (`cd_pedido`,`cd_produto`),
  KEY `fk_item_produto` (`cd_produto`),
  CONSTRAINT `fk_item_pedido` FOREIGN KEY (`cd_pedido`) REFERENCES `tb_pedido` (`cd_pedido`),
  CONSTRAINT `fk_item_produto` FOREIGN KEY (`cd_produto`) REFERENCES `tb_produto` (`cd_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido`
--

LOCK TABLES `item_pedido` WRITE;
/*!40000 ALTER TABLE `item_pedido` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_cliente`
--

DROP TABLE IF EXISTS `tb_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_cliente` (
  `cd_cliente` int NOT NULL,
  `nm_cliente` varchar(80) DEFAULT NULL,
  `nm_endereco` varchar(80) DEFAULT NULL,
  `cd_cep` char(8) DEFAULT NULL,
  `cd_cpf` char(11) DEFAULT NULL,
  PRIMARY KEY (`cd_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cliente`
--

LOCK TABLES `tb_cliente` WRITE;
/*!40000 ALTER TABLE `tb_cliente` DISABLE KEYS */;
INSERT INTO `tb_cliente` VALUES (110,'Jorge Marcelo','Rua Caiapo,13','30078500','1451226498'),(130,'Edmar Marques','Rua da Praia sn/',NULL,'234632842'),(157,'Paulo Pedro','Tv. Morais c/3',NULL,'12736557123'),(161,'Lorena Isabela Brito','Rua Nove','11535350','48888890823'),(180,'Livio Rufo','Av Beira Mar n.1256','30077500','2176357102'),(201,'Beth Franco','Av. Climério n.45','25679300','3284822303'),(222,'Lucia Port','Rua Itabira 123 lj 9','22124391','2812525393'),(234,'Jose Quintana','Quadra 3 bl. 3 sl. 1003','22841650','4887441212'),(260,'Susana Yuqi','Rua Lopes Mendes, 12','30046500','1578985223'),(290,'Renato Lima','Rua Meireles n. 123 bl2 sl 345','30225900','7887414700'),(390,'Sebastiao Bolaños','Rua da Igreja n.10','30438700','0212587401'),(410,'Rodolfo Praça','Largo da Lapa 27 Sobrado','30078900','1273657123'),(720,'Ana Paula','Rua 17 n. 19','24358310','12113231000'),(777,'Nelson Roberto Lima','Rua Carlos Caldeira, 665','11500630','02905562870'),(830,'Mauricio Oliva','Av. Paulista 1236 sl/ 2345','30126083','3281698574'),(870,'Flávio Pereira','Av. Pres. Vargas, 10','22763931','2253412693');
/*!40000 ALTER TABLE `tb_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_comissao`
--

DROP TABLE IF EXISTS `tb_comissao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_comissao` (
  `sg_comissao` char(1) NOT NULL,
  `ds_comissao` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`sg_comissao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_comissao`
--

LOCK TABLES `tb_comissao` WRITE;
/*!40000 ALTER TABLE `tb_comissao` DISABLE KEYS */;
INSERT INTO `tb_comissao` VALUES ('A','Uma Estrela'),('B','Duas Estrelas'),('C','Tres Estrelas'),('D','Quatro Estrelas'),('E','Cinco Estrelas');
/*!40000 ALTER TABLE `tb_comissao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_pedido`
--

DROP TABLE IF EXISTS `tb_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_pedido` (
  `cd_pedido` int NOT NULL,
  `dt_pedido` date DEFAULT NULL,
  `cd_cliente` int DEFAULT NULL,
  `cd_revendedor` int DEFAULT NULL,
  PRIMARY KEY (`cd_pedido`),
  KEY `fk_pedido_cliente` (`cd_cliente`),
  KEY `fk_pedido_revendedor` (`cd_revendedor`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cd_cliente`) REFERENCES `tb_cliente` (`cd_cliente`),
  CONSTRAINT `fk_pedido_revendedor` FOREIGN KEY (`cd_revendedor`) REFERENCES `tb_revendedor` (`cd_revendedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_pedido`
--

LOCK TABLES `tb_pedido` WRITE;
/*!40000 ALTER TABLE `tb_pedido` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_produto`
--

DROP TABLE IF EXISTS `tb_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_produto` (
  `cd_produto` int NOT NULL,
  `nm_produto` varchar(40) DEFAULT NULL,
  `sg_unidade` varchar(3) DEFAULT NULL,
  `vl_produto` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`cd_produto`),
  KEY `fk_produto_unidade` (`sg_unidade`),
  CONSTRAINT `fk_produto_unidade` FOREIGN KEY (`sg_unidade`) REFERENCES `tb_unidade` (`sg_unidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_produto`
--

LOCK TABLES `tb_produto` WRITE;
/*!40000 ALTER TABLE `tb_produto` DISABLE KEYS */;
INSERT INTO `tb_produto` VALUES (13,'Ouro','G',52.88),(22,'Linho','M',138.11),(25,'Queijo','Kg',12.54),(30,'Açucar','KG',17.82),(31,'Chocolate','UN',8.51),(45,'Madeira','M',55.13),(53,'Linha','M',3.96),(77,'Papel','M',7.63),(78,'Vinho','L',300.00),(87,'Cano','M',36.73),(561,'Coca-Cola 2L','plt',10.25);
/*!40000 ALTER TABLE `tb_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_revendedor`
--

DROP TABLE IF EXISTS `tb_revendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_revendedor` (
  `cd_revendedor` int NOT NULL,
  `nm_revendedor` varchar(80) DEFAULT NULL,
  `sg_comissao` char(1) DEFAULT NULL,
  PRIMARY KEY (`cd_revendedor`),
  KEY `fk_revendedor_comissao` (`sg_comissao`),
  CONSTRAINT `fk_revendedor_comissao` FOREIGN KEY (`sg_comissao`) REFERENCES `tb_comissao` (`sg_comissao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_revendedor`
--

LOCK TABLES `tb_revendedor` WRITE;
/*!40000 ALTER TABLE `tb_revendedor` DISABLE KEYS */;
INSERT INTO `tb_revendedor` VALUES (11,'João Raimundo','C'),(101,'Paulo Luka','C'),(213,'Jonas Danta','A'),(240,'Antonio Trono','C'),(250,'Maurício Xuxo','B'),(310,'Josias Brito','B'),(720,'Felipe Welignton','A');
/*!40000 ALTER TABLE `tb_revendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_unidade`
--

DROP TABLE IF EXISTS `tb_unidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_unidade` (
  `sg_unidade` varchar(3) NOT NULL,
  `nm_unidade` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`sg_unidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_unidade`
--

LOCK TABLES `tb_unidade` WRITE;
/*!40000 ALTER TABLE `tb_unidade` DISABLE KEYS */;
INSERT INTO `tb_unidade` VALUES ('G','Grama'),('KG','Kilograma'),('L','Litro'),('M','Metro'),('PLT','Palete'),('SAC','Saca'),('UN','Unidade');
/*!40000 ALTER TABLE `tb_unidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_cpr1i3'
--

--
-- Dumping routines for database 'db_cpr1i3'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-08-29 14:45:50

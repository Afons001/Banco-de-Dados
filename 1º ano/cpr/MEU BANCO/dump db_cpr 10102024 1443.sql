CREATE DATABASE  IF NOT EXISTS `db_cpr1i3` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_cpr1i3`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_cpr1i3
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
INSERT INTO `item_pedido` VALUES (91,77,40),(97,77,20),(98,77,5),(101,13,5),(101,31,9),(101,78,18),(103,53,37),(104,53,32),(105,78,10),(108,13,17),(111,25,10),(111,78,70),(119,13,6),(119,22,10),(119,53,43),(119,77,40),(121,25,10),(121,31,35),(137,13,8),(138,22,10),(138,53,18),(138,77,35),(143,31,20),(143,78,10),(148,25,10),(148,31,7),(148,45,8),(148,77,3),(148,78,30),(189,78,45),(203,31,6);
/*!40000 ALTER TABLE `item_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_cidade`
--

DROP TABLE IF EXISTS `tb_cidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_cidade` (
  `cd_cidade` int NOT NULL,
  `nm_cidade` varchar(40) DEFAULT NULL,
  `sg_uf` char(2) DEFAULT NULL,
  PRIMARY KEY (`cd_cidade`),
  KEY `fk_cidade_uf` (`sg_uf`),
  CONSTRAINT `fk_cidade_uf` FOREIGN KEY (`sg_uf`) REFERENCES `tb_uf` (`sg_uf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cidade`
--

LOCK TABLES `tb_cidade` WRITE;
/*!40000 ALTER TABLE `tb_cidade` DISABLE KEYS */;
INSERT INTO `tb_cidade` VALUES (101,'São Paulo','SP'),(102,'Belo Horizonte','MG'),(103,'Florianopolis','SC'),(104,'Londrina','PR'),(105,'Rio de Janeiro','RJ'),(106,'Niteroi','RJ'),(107,'Curitiba','PR'),(108,'Salvador','BA'),(109,'Uberaba','MG'),(110,'Brasilia','DF');
/*!40000 ALTER TABLE `tb_cidade` ENABLE KEYS */;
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
  `cd_cidade` int DEFAULT NULL,
  PRIMARY KEY (`cd_cliente`),
  KEY `fk_cliente_cidade` (`cd_cidade`),
  CONSTRAINT `fk_cliente_cidade` FOREIGN KEY (`cd_cidade`) REFERENCES `tb_cidade` (`cd_cidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cliente`
--

LOCK TABLES `tb_cliente` WRITE;
/*!40000 ALTER TABLE `tb_cliente` DISABLE KEYS */;
INSERT INTO `tb_cliente` VALUES (110,'Jorge Cultura','Rua Caiapo,13','30078500','1451226498',107),(130,'Edmar Mar','Rua da Praia sn/',NULL,'234632842',108),(157,'Paulo Força','Tv. Morais c/3',NULL,'12736557123',101),(180,'Livio Nivio','Av Beira Mar n.1256','30077500','2176357102',103),(201,'Beth Faria','Av. Climério n.45','25679300','3284822303',101),(222,'Lucia Santos','Rua Itabira 123 lj 9','22124391','2812525393',102),(234,'Jose Henrique','Quadra 3 bl. 3 sl. 1003','22841650','4887441212',110),(260,'Susana Vieira','Rua Lopes Mendes, 12','30046500','1578985223',106),(290,'Renato Gaucho','Rua Meireles n. 123 bl2 sl 345','30225900','7887414700',106),(390,'Sebastiao Barbacena','Rua da Igreja n.10','30438700','0212587401',109),(410,'Rodolfo Rodrigues','Largo da Lapa 27 Sobrado','30078900','1273657123',105),(555,'Anderson Vitor Ramos','Rua Vereador Hugo Scanavacca, 895','11523280','94059362808',NULL),(666,'Vicente Francisco Melo','Travessa São Jorge, 924','11540340','87709278809',106),(720,'Ana Flavia','Rua 17 n. 19','24358310','12113231000',106),(777,'Nina Bárbara Jennifer Souza','Praça Gervásio Bonavides, 560','11525119','43757210816',NULL),(830,'Mauricio de Souza','Av. Paulista 1236 sl/ 2345','30126083','3281698574',101),(870,'Flávio oliveira','Av. Pres. Vargas, 10','22763931','2253412693',101);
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
INSERT INTO `tb_pedido` VALUES (91,'2024-03-07',260,11),(97,'2024-02-01',720,101),(98,'2023-12-12',410,310),(101,'2024-03-07',720,101),(103,'2024-02-01',260,11),(104,'2024-07-09',110,101),(105,'2023-12-13',180,240),(108,'2024-06-06',290,310),(111,'2024-02-01',260,240),(119,'2024-03-07',390,250),(121,'2024-02-01',410,310),(137,'2024-06-06',720,720),(138,'2024-06-06',260,11),(143,'2023-12-13',201,101),(148,'2024-06-06',720,101),(172,'2024-03-07',410,11),(189,'2024-06-06',870,213),(203,'2024-07-09',830,250);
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
INSERT INTO `tb_produto` VALUES (13,'Ouro','G',52.88),(22,'Linho','M',138.11),(25,'Queijo','Kg',12.54),(30,'Açucar','KG',17.82),(31,'Chocolate','UN',8.51),(45,'Madeira','M',55.13),(53,'Linha','M',3.96),(77,'Papel','M',7.63),(78,'Vinho','L',300.00),(87,'Cano','M',36.73),(561,'Coca-cola 2L','plt',10.25);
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
  `cd_cpf` char(11) DEFAULT NULL,
  `vl_salario` decimal(9,2) DEFAULT NULL,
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
INSERT INTO `tb_revendedor` VALUES (11,'João Alves','C','12345678989',4556.89),(101,'Paulo Ferreira','C','87634932154',4324.19),(213,'Jonas Rodrigues','A',NULL,NULL),(240,'Antonio Marcos de Oliveira','C','98765432134',5674.34),(250,'Maurício de Oliveira Junior','B','63415932487',3241.25),(310,'Josias Costa','B','15487634932',2724.20),(720,'Felipe Serpa','A','98543213476',1675.14);
/*!40000 ALTER TABLE `tb_revendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_uf`
--

DROP TABLE IF EXISTS `tb_uf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_uf` (
  `sg_uf` char(2) NOT NULL,
  `nm_uf` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`sg_uf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_uf`
--

LOCK TABLES `tb_uf` WRITE;
/*!40000 ALTER TABLE `tb_uf` DISABLE KEYS */;
INSERT INTO `tb_uf` VALUES ('AC','Acre'),('AL','Alagoas'),('AM','Amazonas'),('AP','Amapá'),('BA','Bahia'),('CE','Ceará'),('DF','Distrito Federal'),('ES','Espírito Santo'),('GO','Goiás'),('MA','Maranhão'),('MG','Minas Gerais'),('MS','Mato Grosso do Sul'),('MT','Mato Grosso'),('PA','Pará'),('PB','Paraíba'),('PE','Pernambuco'),('PI','Piauí'),('PR','Paraná'),('RJ','Rio de Janeiro'),('RN','Rio Grande do Norte'),('RO','Rondônia'),('RR','Roraima'),('RS','Rio Grande do Sul'),('SC','Santa Catarina'),('SE','Sergipe'),('SP','São Paulo'),('TO','Tocantins');
/*!40000 ALTER TABLE `tb_uf` ENABLE KEYS */;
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

-- Dump completed on 2024-10-10 14:43:57

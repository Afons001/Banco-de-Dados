CREATE DATABASE  IF NOT EXISTS `bd_cpr` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bd_cpr`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: bd_cpr
-- ------------------------------------------------------
-- Server version	8.0.40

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
  `cd_pedido` int DEFAULT NULL,
  `cd_produto` int DEFAULT NULL,
  `qt_produto` int DEFAULT NULL,
  KEY `fk_item_pedido_idx` (`cd_pedido`),
  KEY `fk_item_produto_idx` (`cd_produto`),
  CONSTRAINT `fk_item_pedido` FOREIGN KEY (`cd_pedido`) REFERENCES `tb_pedido` (`cd_pedido`),
  CONSTRAINT `fk_item_produto` FOREIGN KEY (`cd_produto`) REFERENCES `tb_produto` (`cd_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido`
--

LOCK TABLES `item_pedido` WRITE;
/*!40000 ALTER TABLE `item_pedido` DISABLE KEYS */;
INSERT INTO `item_pedido` VALUES (121,25,10),(121,31,35),(97,77,20),(101,31,9),(101,78,18),(101,13,5),(98,77,5),(148,45,8),(148,31,7),(148,77,3),(148,25,10),(148,78,30),(104,53,32),(203,31,6),(189,78,45),(143,31,20),(143,78,10),(105,78,10),(111,25,10),(111,78,70),(103,53,37),(91,77,40),(138,22,10),(138,77,35),(138,53,18),(108,13,17),(119,77,40),(119,13,6),(119,22,10),(119,53,43),(137,13,8),(220,54,15),(220,55,5),(221,56,20),(221,57,10),(222,58,8),(223,59,12),(224,60,10),(225,61,25),(226,62,30),(227,63,18);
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
INSERT INTO `tb_cidade` VALUES (101,'São Paulo','SP'),(102,'Belo Horizonte','MG'),(103,'Florianopolis','SC'),(104,'Londrina','PR'),(105,'Rio de Janeiro','RJ'),(106,'Niteroi','RJ'),(107,'Curitiba','PR'),(108,'Salvador','BA'),(109,'Uberaba','MG'),(110,'Brasilia','DF'),(111,'Campinas','SP'),(112,'Guarulhos','SP'),(113,'Santos','SP'),(114,'Ribeirão Preto','SP'),(115,'Sorocaba','SP'),(116,'Joinville','SC'),(117,'Blumenau','SC'),(118,'Chapecó','SC'),(119,'São José','SC'),(120,'Itajaí','SC');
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
  `nm_cliente` varchar(70) DEFAULT NULL,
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
INSERT INTO `tb_cliente` VALUES (110,'Jorge Luiz de Oliveira','Rua Caiapo,13','30078500','1451226498',107),(130,'Edmar Rua Franconso','Rua da Praia sn/',NULL,'234632842',108),(131,'Thiago Campos Almeida','Rua das Flores, 45','30076520','1198765432',113),(143,'Juliana Araujo Souza','Rua Principal, 50','23078541','1234567890',114),(145,'Fernanda Lima Silva','Av. Central, 78','21547392','1192345123',118),(157,'Paulo Silvino Ferreira','Tv. Morais c/3',NULL,'12736557123',104),(180,'Livio Guttemberg','Av Beira Mar n.1256','30077500','2176357102',103),(201,'Beth Faria de Morais','Av. Climério n.45','25679300','3284822303',101),(222,'Lucia Morais de Rodrigues','Rua Itabira 123 lj 9','22124391','2812525393',102),(223,'Pedro Santos Oliveira','Av. Rio Branco, 115','22753981','2293847213',115),(234,'Jose Jesus Maria de Souza','Quadra 3 bl. 3 sl. 1003','22841650','4887441212',110),(260,'Susana de Souza','Rua Lopes Mendes, 12','30046500','1578985223',106),(269,'Marcelo Freitas Barbosa','Rua das Laranjeiras, 33','20293948','3298237465',119),(271,'Carlos Mendes Silva','Rua Alvorada, 90','24358321','21548231000',111),(290,'Renato Olivera de Marques','Rua Meireles n. 123 bl2 sl 345','30225900','7887414700',101),(291,'Fátima Duarte Lima','Av. Brasil, 300','22673911','2194781254',112),(304,'Tatiana Lopes Ramos','Av. das Nações, 55','22908462','1182739230',120),(352,'Larissa de Paula Fonseca','Rua das Palmeiras, 12','25278360','1231231234',117),(390,'Sebastiao Lasarone de Motta','Rua da Igreja n.10','30438700','0212587401',109),(391,'Gabriel Mello Costa','Rua Nova, 234','20478341','3294821735',116),(410,'Rodolfo de Oliveira','Largo da Lapa 27 Sobrado','30078900','1273657123',105),(720,'Ana Livia de Moura','Rua 17 n. 19','24358310','12113231000',106),(830,'Mauricio de Bode','Av. Paulista 1236 sl/ 2345','30126083','3281698574',101),(870,'Flávio Silva Marques','Av. Pres. Vargas, 10','22763931','2253412693',101);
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
  KEY `fk_pedido_cliente_idx` (`cd_cliente`),
  KEY `fk_pedido_revendedor_idx` (`cd_revendedor`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cd_cliente`) REFERENCES `tb_cliente` (`cd_cliente`),
  CONSTRAINT `fk_pedido_revendedor` FOREIGN KEY (`cd_revendedor`) REFERENCES `tb_revendedor` (`cd_revendedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_pedido`
--

LOCK TABLES `tb_pedido` WRITE;
/*!40000 ALTER TABLE `tb_pedido` DISABLE KEYS */;
INSERT INTO `tb_pedido` VALUES (91,'2024-03-07',260,11),(97,'2024-02-01',720,101),(98,'2023-12-12',410,310),(101,'2024-03-07',720,101),(103,'2024-02-01',260,11),(104,'2024-07-09',110,101),(105,'2023-12-13',180,240),(108,'2024-06-06',290,310),(111,'2024-02-01',260,240),(119,'2024-03-07',390,250),(121,'2024-02-01',410,310),(137,'2024-06-06',720,720),(138,'2024-06-06',260,11),(143,'2023-12-13',201,101),(148,'2024-06-06',720,101),(172,'2024-03-07',410,11),(189,'2024-06-06',870,213),(203,'2024-07-09',830,250),(220,'2024-08-01',271,414),(221,'2024-08-02',290,503),(222,'2024-08-03',131,614),(223,'2024-08-04',143,721),(224,'2024-08-05',222,822),(225,'2024-08-06',352,912),(226,'2024-08-07',391,1001),(227,'2024-08-08',145,1105),(228,'2024-08-09',269,1210),(229,'2024-08-10',304,1303);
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
  `nm_produto` varchar(50) DEFAULT NULL,
  `sg_unidade` varchar(3) DEFAULT NULL,
  `vl_produto` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`cd_produto`),
  KEY `fk_produto_unidade_idx` (`sg_unidade`),
  CONSTRAINT `fk_produto_unidade` FOREIGN KEY (`sg_unidade`) REFERENCES `tb_unidade` (`sg_unidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_produto`
--

LOCK TABLES `tb_produto` WRITE;
/*!40000 ALTER TABLE `tb_produto` DISABLE KEYS */;
INSERT INTO `tb_produto` VALUES (13,'Ouro','G',27.19),(22,'Linho','M',2.28),(25,'Queijo','Kg',6.45),(30,'Açucar','KG',2.54),(31,'Chocolate','UN',4.18),(45,'Madeira','M',16.47),(53,'Linha','M',1.94),(54,'Sabão em Pó','KG',9.18),(55,'Desinfetante','L',4.64),(56,'Água Sanitária','L',3.24),(57,'Esponja','UN',1.30),(58,'Detergente','L',3.13),(59,'Amaciante','L',7.02),(60,'Cera Líquida','L',5.40),(61,'Pano de Chão','UN',3.46),(62,'Lustra Móveis','L',7.99),(63,'Limpa Vidros','L',5.18),(77,'Papel','M',7.61),(78,'Vinho','L',12.96),(87,'Cano','M',21.57);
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
  `nm_revendedor` varchar(70) DEFAULT NULL,
  `sg_comissao` char(1) DEFAULT NULL,
  `cd_cpf` char(11) DEFAULT NULL,
  `vl_salario` decimal(9,2) DEFAULT NULL,
  PRIMARY KEY (`cd_revendedor`),
  KEY `fk_revendedor_comissao_idx` (`sg_comissao`),
  CONSTRAINT `fk_revendedor_comissao` FOREIGN KEY (`sg_comissao`) REFERENCES `tb_comissao` (`sg_comissao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_revendedor`
--

LOCK TABLES `tb_revendedor` WRITE;
/*!40000 ALTER TABLE `tb_revendedor` DISABLE KEYS */;
INSERT INTO `tb_revendedor` VALUES (11,'João Cardoso Silva','C','12345678989',4656.89),(101,'Paulo Ricardo de Antunes','C','87634932154',4424.19),(213,'Jonas Gorgulho de Ferreira','A','34987654321',1524.34),(240,'Antonio Marcos de Oliveira','C','98765432134',5774.34),(250,'Maurício de Souza Jesus','B','63415932487',4341.25),(310,'Josias Silva Rodrigues','B','15487634932',2824.20),(414,'Ricardo Martins de Souza','D','77718465993',2641.25),(503,'Ana Paula Silva','E','03259545859',3669.25),(614,'Marcelo Pires','C','86194534320',2850.85),(720,'Felipe de Souza','A','98543213476',1775.14),(721,'Cláudia Gomes da Costa','A','52477400681',5732.52),(822,'Rodrigo Lins','B','52411201907',3752.45),(912,'Flávia Santos','B','14323472099',3063.45),(1001,'Daniela Nogueira','C','90628235569',3517.84),(1105,'Gustavo Siqueira','A','75331961630',3314.52),(1210,'Paula Dias','D','02783691205',4223.11),(1303,'Rafael Mendes','E','43750554641',2000.99);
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
  `nm_unidade` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`sg_unidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_unidade`
--

LOCK TABLES `tb_unidade` WRITE;
/*!40000 ALTER TABLE `tb_unidade` DISABLE KEYS */;
INSERT INTO `tb_unidade` VALUES ('CT','Cartela'),('FD','Fardo'),('G','Grama'),('KG','Kilograma'),('L','Litro'),('LT','Lote'),('M','Metro'),('PC','Pacote'),('PLT','Palete'),('SC','Saco'),('UN','Unidade');
/*!40000 ALTER TABLE `tb_unidade` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-13 15:09:00

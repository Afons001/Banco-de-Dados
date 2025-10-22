CREATE DATABASE  IF NOT EXISTS `db_ong` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_ong`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_ong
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
-- Table structure for table `act_user`
--

DROP TABLE IF EXISTS `act_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `act_user` (
  `cd_user` int NOT NULL,
  `nm_username` varchar(45) DEFAULT NULL,
  `tipo_alteracao` varchar(45) DEFAULT NULL,
  `dt_alteracao` datetime DEFAULT NULL,
  `endereco_ipv4` char(14) DEFAULT NULL,
  `endereco_ipv6` char(45) DEFAULT NULL,
  PRIMARY KEY (`cd_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `act_user`
--

LOCK TABLES `act_user` WRITE;
/*!40000 ALTER TABLE `act_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `act_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audibeneficiario`
--

DROP TABLE IF EXISTS `audibeneficiario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audibeneficiario` (
  `Usuario` varchar(70) DEFAULT NULL,
  `Beneficiario_Criado` varchar(45) DEFAULT NULL,
  `Tipo_Alteracao` varchar(45) DEFAULT NULL,
  `Data_Alteracao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audibeneficiario`
--

LOCK TABLES `audibeneficiario` WRITE;
/*!40000 ALTER TABLE `audibeneficiario` DISABLE KEYS */;
INSERT INTO `audibeneficiario` VALUES ('root@localhost','Rafael Martins','INSERT','2025-09-25 09:31:19'),('root@localhost','Martins Cesar','INSERT','2025-09-25 09:35:01');
/*!40000 ALTER TABLE `audibeneficiario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audibeneficios`
--

DROP TABLE IF EXISTS `audibeneficios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audibeneficios` (
  `Usuario` varchar(70) DEFAULT NULL,
  `Beneficio_Anterior` varchar(100) DEFAULT NULL,
  `Beneficio_Posterior` varchar(100) DEFAULT NULL,
  `Beneficiario_Afetado` varchar(100) DEFAULT NULL,
  `Data_Alteracao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audibeneficios`
--

LOCK TABLES `audibeneficios` WRITE;
/*!40000 ALTER TABLE `audibeneficios` DISABLE KEYS */;
INSERT INTO `audibeneficios` VALUES ('root@localhost','Acompanhamento Nutricional','Aulas de Informática','Maria Souza','2025-09-25 10:10:29'),('root@localhost','Aulas de Informática','Oficinas Culturais','Maria Souza','2025-09-25 10:11:30'),('root@localhost','Oficinas Culturais','Aulas de Informática','Maria Souza','2025-09-25 10:25:13');
/*!40000 ALTER TABLE `audibeneficios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audicontato`
--

DROP TABLE IF EXISTS `audicontato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audicontato` (
  `Usuario` varchar(70) DEFAULT NULL,
  `Beneficiario` varchar(100) DEFAULT NULL,
  `Telefone_Antigo` char(11) DEFAULT NULL,
  `Telefone_Novo` char(11) DEFAULT NULL,
  `Data_Alteracao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audicontato`
--

LOCK TABLES `audicontato` WRITE;
/*!40000 ALTER TABLE `audicontato` DISABLE KEYS */;
INSERT INTO `audicontato` VALUES ('root@localhost','Maria Souza','11987650150','13981203242','2025-09-25 10:32:31'),('root@localhost','José Lima','11987650010','13981203241','2025-09-25 10:35:53');
/*!40000 ALTER TABLE `audicontato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audiestadocivil`
--

DROP TABLE IF EXISTS `audiestadocivil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audiestadocivil` (
  `Usuario` varchar(70) DEFAULT NULL,
  `Beneficiario` varchar(100) DEFAULT NULL,
  `CPF_Beneficiario` char(11) DEFAULT NULL,
  `Estado_Civil_Antigo` varchar(20) DEFAULT NULL,
  `Estado_Civil_Novo` varchar(20) DEFAULT NULL,
  `Data_Alteracao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audiestadocivil`
--

LOCK TABLES `audiestadocivil` WRITE;
/*!40000 ALTER TABLE `audiestadocivil` DISABLE KEYS */;
INSERT INTO `audiestadocivil` VALUES ('root@localhost',NULL,NULL,'Casado',NULL,'2025-09-25 10:58:48'),('root@localhost','Maria Souza','50505050505','Casado','Casado','2025-09-25 11:00:55'),('root@localhost','Maria Souza','50505050505','Casado','Divorciado','2025-09-25 11:01:07'),('root@localhost','Maria Souza','50505050505','Divorciado','Viúvo','2025-09-25 11:01:25'),('root@localhost','Maria Souza','50505050505','Viúvo','Separado','2025-09-25 11:01:39'),('root@localhost','Maria Souza','50505050505','Separado','Solteiro','2025-09-25 11:02:05'),('root@localhost','Maria Souza','50505050505','Solteiro','Casado','2025-09-25 11:02:19'),('root@localhost','Maria Souza','50505050505','Casado','Divorciado','2025-09-25 11:02:23');
/*!40000 ALTER TABLE `audiestadocivil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_beneficiario`
--

DROP TABLE IF EXISTS `auditoria_beneficiario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_beneficiario` (
  `cd_edicao` int NOT NULL AUTO_INCREMENT,
  `dt_edicao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `vl_antigo` varchar(255) DEFAULT NULL,
  `vl_novo` varchar(255) DEFAULT NULL,
  `acao` varchar(20) NOT NULL,
  `cd_beneficiario` int NOT NULL,
  `nm_beneficiario` varchar(150) DEFAULT NULL,
  `nm_user` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`cd_edicao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_beneficiario`
--

LOCK TABLES `auditoria_beneficiario` WRITE;
/*!40000 ALTER TABLE `auditoria_beneficiario` DISABLE KEYS */;
/*!40000 ALTER TABLE `auditoria_beneficiario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_civil`
--

DROP TABLE IF EXISTS `estado_civil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_civil` (
  `cd_estado_civil` int NOT NULL,
  `nm_estado` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_estado_civil`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_civil`
--

LOCK TABLES `estado_civil` WRITE;
/*!40000 ALTER TABLE `estado_civil` DISABLE KEYS */;
INSERT INTO `estado_civil` VALUES (1003,'Solteiro'),(1004,'Casado'),(1005,'Divorciado'),(1006,'Viúvo'),(1007,'Separado');
/*!40000 ALTER TABLE `estado_civil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_erros`
--

DROP TABLE IF EXISTS `log_erros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_erros` (
  `cd_erro` int NOT NULL,
  `desc_erro` varchar(300) DEFAULT NULL,
  `nm_username` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_erro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_erros`
--

LOCK TABLES `log_erros` WRITE;
/*!40000 ALTER TABLE `log_erros` DISABLE KEYS */;
/*!40000 ALTER TABLE `log_erros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_bairro`
--

DROP TABLE IF EXISTS `tb_bairro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_bairro` (
  `cd_bairro` int NOT NULL,
  `nm_bairro` varchar(50) DEFAULT NULL,
  `cd_cidade` int DEFAULT NULL,
  PRIMARY KEY (`cd_bairro`),
  KEY `fk_bairro_cidade` (`cd_cidade`),
  CONSTRAINT `fk_bairro_cidade` FOREIGN KEY (`cd_cidade`) REFERENCES `tb_cidade` (`cd_cidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_bairro`
--

LOCK TABLES `tb_bairro` WRITE;
/*!40000 ALTER TABLE `tb_bairro` DISABLE KEYS */;
INSERT INTO `tb_bairro` VALUES (301,'Centro',1),(302,'Vila Maria',1),(303,'Jardim Paulista',1),(304,'Vila Progresso',1),(305,'Vila Nova',1),(306,'Vila Helena',1),(307,'Vila Alegre',1),(308,'Vila São João',1),(309,'Vila Verde',1),(310,'Vila Nova Esperança',1),(311,'Centro Histórico',1),(312,'Vila Independência',1),(313,'Vila São José',1),(314,'Jardim América',1),(315,'Vila Alvorada',1),(316,'Vila Estrela',1),(317,'Vila Sol Nascente',1),(318,'Vila Bela Vista',1),(319,'Jardim das Flores',1),(320,'Vila das Graças',1),(321,'Vila Paraíso',1),(322,'Vila Nova Vista',1),(323,'Jardim Primavera',1),(324,'Vila São Luiz',1),(325,'Vila Jardim',1),(326,'Jardim do Sol',1),(327,'Vila Nossa Senhora',1),(328,'Jardim Bela Vista',1),(329,'Vila Nobre',1),(330,'Centro',2),(331,'Vila São Pedro',2),(332,'Jardim Ponto Alto',2),(333,'Vila Aurora',2),(334,'Vila dos Lagos',2),(335,'Jardim Universitário',2),(336,'Vila Morumbi',2),(337,'Jardim das Acácias',2),(338,'Vila Oliveira',2),(339,'Vila da Paz',2),(340,'Vila São Francisco',2),(341,'Jardim Maringá',2),(342,'Vila Vila Rica',2),(343,'Vila Porto Seguro',2),(344,'Jardim São Francisco',2),(345,'Vila do Sol',2),(346,'Jardim Boa Vista',2),(347,'Vila Verde',2),(348,'Vila Industrial',2),(349,'Jardim São João',2),(350,'Vila Princesa Isabel',2),(351,'Centro',3),(352,'Vila Santa Maria',3),(353,'Jardim das Palmeiras',3),(354,'Vila Real',3),(355,'Jardim São José',3),(356,'Vila das Palmeiras',3),(357,'Vila da Luz',3),(358,'Jardim das Acácias',3),(359,'Vila Bela Vista',3),(360,'Jardim das Nações',3),(361,'Vila São Benedito',3),(362,'Jardim das Hortências',3),(363,'Vila Mariana',3),(364,'Vila Progresso',3),(365,'Jardim do Imperador',3),(366,'Vila do Paraíso',3),(367,'Vila Rio Branco',3),(368,'Vila São Carlos',3),(369,'Jardim Planalto',3),(370,'Vila Aurora',3),(371,'Centro',4),(372,'Jardim São Jorge',4),(373,'Vila Liberdade',4),(374,'Jardim América',4),(375,'Vila Nova',4),(376,'Vila Marília',4),(377,'Jardim Planalto',4),(378,'Vila Nogueira',4),(379,'Vila Boa Vista',4),(380,'Jardim Alvorada',4),(381,'Vila Porto Alegre',4),(382,'Vila dos Três Lagos',4),(383,'Jardim São Francisco',4),(384,'Vila do Sol',4),(385,'Vila Graciosa',4),(386,'Vila Nova Esperança',4),(387,'Jardim das Flores',4),(388,'Vila Paineiras',4),(389,'Vila das Palmeiras',4),(390,'Jardim Bela Vista',4),(391,'Centro',5),(392,'Vila Santa Terezinha',5),(393,'Jardim Recanto Verde',5),(394,'Vila São Luiz',5),(395,'Jardim das Acácias',5),(396,'Vila União',5),(397,'Vila Nova Esperança',5),(398,'Jardim do Sol',5),(399,'Vila Jardim Europa',5),(400,'Jardim Nossa Senhora Aparecida',5),(401,'Vila dos Sonhos',5),(402,'Jardim São Gabriel',5),(403,'Vila Mariana',5),(404,'Jardim Vitória',5),(405,'Vila dos Pássaros',5),(406,'Vila Bela Vista',5),(407,'Jardim Progresso',5),(408,'Vila Sorriso',5),(409,'Jardim dos Pinhais',5),(410,'Vila Triunfo',5),(411,'Centro',6),(412,'Jardim Primavera',6),(413,'Vila dos Girassóis',6),(414,'Vila das Pedras',6),(415,'Jardim São José',6),(416,'Vila São Paulo',6),(417,'Jardim Porto Seguro',6),(418,'Vila Real',6),(419,'Vila Alvorada',6),(420,'Jardim das Acácias',6),(421,'Vila Nobre',6),(422,'Vila do Sol',6),(423,'Jardim Boa Vista',6),(424,'Vila São Francisco',6),(425,'Vila da Paz',6),(426,'Jardim Primavera',6),(427,'Vila das Graças',6),(428,'Jardim Encantado',6),(429,'Vila Esperança',6),(430,'Jardim Estrela',6),(431,'Centro',7),(432,'Vila Esperança',7),(433,'Jardim dos Pássaros',7),(434,'Vila São José',7),(435,'Jardim São Lucas',7),(436,'Vila Jardim',7),(437,'Jardim São João',7),(438,'Vila Boa Vista',7),(439,'Vila Sol Nascente',7),(440,'Jardim Europa',7),(441,'Vila da Paz',7),(442,'Jardim São Paulo',7),(443,'Vila Nova',7),(444,'Jardim do Sol',7),(445,'Vila Príncipe',7),(446,'Jardim Olinda',7),(447,'Vila Fraternidade',7),(448,'Jardim da Paz',7),(449,'Vila Palmeiras',7),(450,'Jardim do Vale',7),(451,'Centro',1),(452,'Vila Maria',1),(453,'Vila Progresso',2),(454,'Vila Nova',2),(455,'Vila Helena',2),(456,'Vila Alegre',3),(457,'Vila São João',3),(458,'Vila Nova Esperança',4),(459,'Centro Histórico',4),(460,'Vila Independência',4),(461,'Vila São José',5),(462,'Jardim América',5),(463,'Vila Alvorada',5),(464,'Vila Estrela',6),(465,'Vila Sol Nascente',6),(466,'Vila Bela Vista',6),(467,'Jardim das Flores',7),(468,'Vila das Graças',7),(469,'Vila Paraíso',7),(470,'Vila Nova Vista',8),(471,'Jardim Primavera',8),(472,'Vila São Luiz',8),(473,'Vila Jardim',9),(474,'Jardim do Sol',9),(475,'Vila Nossa Senhora',9),(476,'Jardim Bela Vista',10),(477,'Vila Nobre',10),(478,'Centro',10),(479,'Vila São Pedro',11),(480,'Jardim Ponto Alto',11),(481,'Vila Aurora',11),(482,'Vila dos Lagos',12),(483,'Jardim Universitário',12),(484,'Vila Morumbi',12),(485,'Jardim das Acácias',13),(486,'Vila Oliveira',13),(487,'Vila da Paz',13),(488,'Vila São Francisco',14),(489,'Jardim Maringá',14),(490,'Vila Vila Rica',14),(491,'Vila Porto Seguro',15),(492,'Jardim São Francisco',15),(493,'Vila do Sol',15),(494,'Jardim Boa Vista',16),(495,'Vila Princesa Isabel',16),(496,'Centro',16),(497,'Vila Bela Vista',17),(498,'Jardim São João',17),(499,'Vila Nogueira',17),(500,'Vila Boa Vista',18),(501,'Jardim Alvorada',18),(502,'Vila Porto Alegre',18),(503,'Vila dos Três Lagos',19),(504,'Jardim São Francisco',19),(505,'Vila do Sol',19),(506,'Vila Graciosa',20),(507,'Vila Nova Esperança',20),(508,'Jardim das Flores',20),(509,'Vila Paineiras',21),(510,'Jardim Bela Vista',21),(511,'Vila Nobre',21),(512,'Jardim Planalto',22),(513,'Vila Esperança',22),(514,'Vila Estrela',22),(515,'Centro',23),(516,'Jardim São Gabriel',23),(517,'Vila Mariana',23),(518,'Jardim Vitória',24),(519,'Vila dos Pássaros',24),(520,'Vila Bela Vista',24),(521,'Jardim Progresso',25),(522,'Vila Sorriso',25),(523,'Jardim dos Pinhais',25),(524,'Vila Triunfo',26),(525,'Centro',26),(526,'Vila Esperança',26),(527,'Jardim Encantado',27),(528,'Vila Fraternidade',27),(529,'Jardim da Paz',27),(530,'Vila Palmeiras',28),(531,'Jardim do Vale',28),(532,'Vila Jardim Europa',28),(533,'Centro',29),(534,'Vila Santa Terezinha',29),(535,'Jardim Recanto Verde',29),(536,'Vila São Luiz',30),(537,'Jardim das Acácias',30),(538,'Vila União',30),(539,'Vila Nova Esperança',31),(540,'Jardim do Sol',31),(541,'Vila Jardim',31),(542,'Jardim São João',32),(543,'Vila Boa Vista',32),(544,'Vila Sol Nascente',32),(545,'Jardim Europa',33),(546,'Vila da Paz',33),(547,'Jardim São Paulo',33),(548,'Vila Nova',34),(549,'Jardim do Sol',34),(550,'Vila Príncipe',34),(551,'Jardim Olinda',35),(552,'Vila Fraternidade',35),(553,'Jardim da Paz',35),(554,'Vila Palmeiras',36),(555,'Jardim do Vale',36),(556,'Vila Jardim Europa',36),(557,'Centro',37),(558,'Vila Esperança',37),(559,'Jardim dos Pássaros',37),(560,'Vila São José',38),(561,'Jardim São Lucas',38),(562,'Vila Jardim',38),(563,'Jardim São João',39),(564,'Vila Boa Vista',39),(565,'Vila Sol Nascente',39),(566,'Jardim Europa',40),(567,'Vila da Paz',40),(568,'Jardim São Paulo',40),(569,'Vila Nova',41),(570,'Jardim do Sol',41),(571,'Vila Príncipe',41),(572,'Jardim Olinda',42),(573,'Vila Fraternidade',42),(574,'Jardim da Paz',42),(575,'Vila Palmeiras',43),(576,'Jardim do Vale',43),(577,'Vila Jardim Europa',43),(578,'Centro',44),(579,'Vila Santa Terezinha',44),(580,'Jardim Recanto Verde',44),(581,'Vila São Luiz',45),(582,'Jardim das Acácias',45),(583,'Vila União',45),(584,'Vila Nova Esperança',46),(585,'Jardim do Sol',46),(586,'Vila Jardim',46),(587,'Jardim São João',47),(588,'Vila Boa Vista',47),(589,'Vila Sol Nascente',47),(590,'Jardim Europa',48),(591,'Vila da Paz',48),(592,'Jardim São Paulo',48),(593,'Vila Nova',49),(594,'Jardim do Sol',49),(595,'Vila Príncipe',49),(596,'Jardim Olinda',50),(597,'Vila Fraternidade',50),(598,'Jardim da Paz',50),(599,'Vila Palmeiras',51),(600,'Jardim do Vale',51);
/*!40000 ALTER TABLE `tb_bairro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_beneficiario`
--

DROP TABLE IF EXISTS `tb_beneficiario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_beneficiario` (
  `cd_beneficiario` int NOT NULL,
  `nm_beneficiario` varchar(45) DEFAULT NULL,
  `dt_nascimento` date DEFAULT NULL,
  `cd_rg` varchar(11) DEFAULT NULL,
  `cd_cpf` char(11) DEFAULT NULL,
  `nm_endereco` varchar(80) DEFAULT NULL,
  `cd_cep` char(8) DEFAULT NULL,
  `nm_complemento` varchar(80) DEFAULT NULL,
  `qt_moradores` varchar(45) DEFAULT NULL,
  `nm_profissao` varchar(45) DEFAULT NULL,
  `ic_trabalho` char(1) DEFAULT NULL,
  `dt_primeiro_contato` date DEFAULT NULL,
  `cd_genero` int DEFAULT NULL,
  `cd_estado_civil` int DEFAULT NULL,
  `cd_bairro` int DEFAULT NULL,
  PRIMARY KEY (`cd_beneficiario`),
  KEY `fk_beneficiario_genero` (`cd_genero`),
  KEY `fk_beneficiario_estado_civil` (`cd_estado_civil`),
  KEY `fk_beneficiario_bairro` (`cd_bairro`),
  CONSTRAINT `fk_beneficiario_bairro` FOREIGN KEY (`cd_bairro`) REFERENCES `tb_bairro` (`cd_bairro`),
  CONSTRAINT `fk_beneficiario_estado_civil` FOREIGN KEY (`cd_estado_civil`) REFERENCES `estado_civil` (`cd_estado_civil`),
  CONSTRAINT `fk_beneficiario_genero` FOREIGN KEY (`cd_genero`) REFERENCES `tb_genero` (`cd_genero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_beneficiario`
--

LOCK TABLES `tb_beneficiario` WRITE;
/*!40000 ALTER TABLE `tb_beneficiario` DISABLE KEYS */;
INSERT INTO `tb_beneficiario` VALUES (601,'Paula Santos','1973-04-17','895643712','28475920384','Av. Brasil, 1234','12345678','Casa','4','Diarista','S','2021-05-12',1002,1003,371),(602,'Lucas Pereira','1990-07-23','193847265','12398745612','Rua das Flores, 874','87654321','Fundos','2','Pedreiro','S','2022-08-15',1001,1004,422),(603,'Maria Silva','1985-11-04','748392615','93847592013','Travessa Alegre, 453','13467985','Frente','5','Costureira','N','2020-03-20',1002,1005,358),(604,'João Lima','1978-02-19','928374615','01928374650','Rua da Paz, 102','92746182','','3','Aposentado','N','2023-11-01',1001,1006,499),(605,'Fernanda Souza','1992-09-11','837465920','83746592038','Av. Central, 55','56473829','Apto','6','Vendedor','S','2024-01-22',1002,1007,309),(606,'Carlos Santos','1980-06-06','293847561','84736251093','Rua das Flores, 774','91827364','Casa','1','Motorista','S','2023-05-28',1001,1003,577),(607,'Ana Oliveira','1995-03-30','394857126','47583920147','Travessa Alegre, 389','75829104','Frente','4','Diarista','N','2021-02-16',1002,1004,337),(608,'Pedro Almeida','1988-08-12','847362591','84736251092','Rua da Paz, 890','75839201','','2','Pedreiro','S','2020-12-10',1001,1005,415),(609,'Mariana Souza','1976-05-27','193847566','82736495038','Av. Brasil, 1500','13248572','Apto','3','Costureira','S','2022-07-05',1002,1006,326),(610,'José Lima','1969-10-14','394857623','93847592013','Rua das Flores, 294','83920147','Fundos','5','Aposentado','N','2023-09-09',1001,1007,382),(611,'Fernanda Santos','1983-01-09','234875623','94857261328','Av. Central, 303','15847269','Casa','4','Costureira','S','2022-10-05',1002,1003,512),(612,'Lucas Carvalho','1974-12-20','123987456','75682930475','Travessa Alegre, 125','14892765','Frente','3','Motorista','N','2020-05-30',1001,1004,400),(613,'Mariana Oliveira','1991-07-18','908172635','38472619840','Av. Brasil, 87','13579246','Apto','2','Vendedor','S','2021-03-21',1002,1005,501),(614,'Carlos Lima','1987-09-29','827364512','84736251093','Rua da Paz, 624','98372645','Casa','6','Pedreiro','S','2024-02-09',1001,1006,369),(615,'Ana Pereira','1968-05-03','102938475','92038475620','Rua das Flores, 921','19483756','Frente','5','Diarista','N','2021-07-10',1002,1007,578),(616,'João Santos','1993-11-11','829374658','10293847566','Av. Central, 560','84930275','Casa','3','Motorista','S','2022-04-17',1001,1003,376),(617,'Paula Lima','1979-03-24','847362591','90817263548','Rua da Paz, 201','18375692','Apto','4','Cozinheira','N','2020-06-28',1002,1004,348),(618,'José Souza','1984-01-16','239847562','27485930284','Travessa Alegre, 76','15826473','Fundos','2','Aposentado','N','2023-08-03',1001,1005,313),(619,'Fernanda Almeida','1997-04-12','194837562','94837265920','Av. Central, 678','14827593','','6','Costureira','S','2021-12-15',1002,1006,435),(620,'Carlos Pereira','1971-08-07','283746591','19283746502','Rua das Flores, 1102','12398475','Frente','1','Pedreiro','S','2020-09-20',1001,1007,370),(621,'Ana Souza','1989-06-14','918273645','10293847564','Rua da Paz, 182','75839201','Apto','5','Diarista','S','2022-02-07',1002,1003,350),(622,'Pedro Santos','1995-01-27','564738291','83746592038','Av. Brasil, 2034','12345678','Casa','3','Motorista','N','2023-10-28',1001,1004,421),(623,'Maria Almeida','1980-10-10','918273645','10293847560','Travessa Alegre, 389','75829104','Frente','2','Costureira','S','2020-01-11',1002,1005,452),(624,'João Lima','1977-12-02','384726198','84736251093','Rua da Paz, 890','13248572','Fundos','6','Pedreiro','S','2021-06-04',1001,1006,382),(625,'Fernanda Souza','1994-08-16','847362510','92837461584','Rua das Flores, 294','83920147','Casa','5','Diarista','N','2023-04-09',1002,1007,417),(626,'Carlos Almeida','1986-05-30','837465920','83746592038','Av. Central, 303','75839201','Apto','4','Motorista','S','2020-11-19',1001,1003,362),(627,'Paula Lima','1992-03-19','283746591','19283746502','Travessa Alegre, 125','84930275','','2','Cozinheira','N','2022-06-13',1002,1004,381),(628,'Lucas Pereira','1973-01-06','239847562','27485930284','Rua das Flores, 774','14827593','Frente','3','Pedreiro','S','2024-03-30',1001,1005,514),(629,'Maria Santos','1996-09-25','194837562','94837265920','Av. Brasil, 1500','18375692','Fundos','5','Costureira','S','2021-10-25',1002,1006,390),(630,'João Carvalho','1982-04-01','283746591','19283746502','Travessa Alegre, 389','12398475','Apto','6','Aposentado','N','2023-02-06',1001,1007,307),(631,'Fernanda Pereira','1990-07-23','193847265','12398745612','Rua das Flores, 874','87654321','Casa','4','Diarista','S','2020-03-15',1002,1003,358),(632,'Pedro Silva','1985-11-04','748392615','93847592013','Travessa Alegre, 453','13467985','Frente','3','Pedreiro','N','2022-07-08',1001,1004,378),(633,'Maria Souza','1978-02-19','928374615','01928374650','Rua da Paz, 102','92746182','Fundos','5','Costureira','S','2021-04-27',1002,1005,341),(634,'Carlos Santos','1992-09-11','837465920','83746592038','Av. Central, 55','56473829','Apto','2','Motorista','S','2020-06-06',1001,1006,492),(635,'Fernanda Lima','1980-06-06','293847561','84736251093','Rua das Flores, 774','91827364','Casa','1','Diarista','N','2023-09-13',1002,1007,318),(636,'João Souza','1995-03-30','394857126','47583920147','Travessa Alegre, 389','75829104','Frente','2','Pedreiro','S','2021-01-10',1001,1003,352),(637,'Ana Pereira','1976-05-27','193847566','82736495038','Rua da Paz, 890','75839201','','3','Costureira','N','2022-12-25',1002,1004,333),(638,'Carlos Oliveira','1969-10-14','394857623','93847592013','Av. Brasil, 1500','13248572','Fundos','6','Motorista','S','2023-05-04',1001,1005,493),(639,'Fernanda Santos','1984-01-16','239847562','27485930284','Rua das Flores, 294','83920147','Apto','4','Diarista','N','2020-07-18',1002,1006,471),(640,'João Almeida','1997-04-12','194837562','94837265920','Travessa Alegre, 125','14827593','Casa','5','Pedreiro','S','2021-08-22',1001,1007,350),(641,'Mariana Oliveira','1971-08-07','283746591','19283746502','Av. Central, 678','12398475','Frente','2','Costureira','S','2022-11-14',1002,1003,448),(642,'Pedro Lima','1989-06-14','918273645','10293847564','Rua das Flores, 1102','75839201','','3','Motorista','N','2024-01-04',1001,1004,305),(643,'Paula Pereira','1995-01-27','564738291','83746592038','Rua da Paz, 182','12345678','Fundos','4','Diarista','S','2023-03-18',1002,1005,384),(644,'Carlos Santos','1980-10-10','918273645','10293847560','Av. Brasil, 2034','75829104','Apto','5','Pedreiro','S','2020-09-28',1001,1006,430),(645,'Fernanda Lima','1977-12-02','384726198','84736251093','Travessa Alegre, 389','13248572','Casa','6','Costureira','N','2021-06-18',1002,1007,329),(646,'Lucas Souza','1994-08-16','847362510','92837461584','Rua das Flores, 294','83920147','Frente','3','Pedreiro','S','2022-05-08',1001,1003,412),(647,'Ana Almeida','1986-05-30','837465920','83746592038','Av. Central, 303','75839201','Fundos','2','Diarista','S','2020-10-30',1002,1004,354),(648,'José Oliveira','1992-03-19','283746591','19283746502','Travessa Alegre, 125','84930275','Apto','4','Motorista','N','2023-02-20',1001,1005,391),(649,'Paula Silva','1973-01-06','239847562','27485930284','Rua das Flores, 774','14827593','Casa','1','Cozinheira','N','2021-11-13',1002,1006,437),(650,'Lucas Carvalho','1996-09-25','194837562','94837265920','Rua da Paz, 624','18375692','Frente','6','Pedreiro','S','2023-07-05',1001,1007,310),(651,'Fernanda Souza','1982-04-01','283746591','19283746502','Av. Central, 678','12398475','Apto','2','Costureira','S','2020-04-10',1002,1003,399),(652,'Carlos Lima','1990-07-23','193847265','12398745612','Rua das Flores, 874','87654321','Casa','4','Pedreiro','S','2021-07-01',1001,1004,446),(653,'Mariana Santos','1985-11-04','748392615','93847592013','Travessa Alegre, 453','13467985','Frente','3','Diarista','N','2022-02-17',1002,1005,312),(654,'Pedro Oliveira','1978-02-19','928374615','01928374650','Rua da Paz, 102','92746182','Fundos','6','Motorista','S','2023-01-25',1001,1006,373),(655,'Ana Lima','1992-09-11','837465920','83746592038','Av. Central, 55','56473829','Apto','5','Cozinheira','S','2024-03-03',1002,1007,317),(656,'João Pereira','1980-06-06','293847561','84736251093','Rua das Flores, 774','91827364','Casa','2','Aposentado','N','2021-08-19',1001,1003,450),(657,'Fernanda Almeida','1995-03-30','394857126','47583920147','Travessa Alegre, 389','75829104','Frente','4','Diarista','S','2020-10-07',1002,1004,324),(658,'Carlos Santos','1976-05-27','193847566','82736495038','Rua da Paz, 890','75839201','','3','Pedreiro','S','2022-01-14',1001,1005,480),(659,'Paula Oliveira','1969-10-14','394857623','93847592013','Av. Brasil, 1500','13248572','Fundos','6','Costureira','N','2021-03-26',1002,1006,385),(660,'Lucas Souza','1984-01-16','239847562','27485930284','Rua das Flores, 294','83920147','Apto','5','Motorista','S','2023-05-18',1001,1007,320),(661,'Ana Santos','1997-04-12','194837562','94837265920','Av. Central, 303','75839201','Casa','2','Cozinheira','S','2020-11-30',1002,1003,460),(662,'João Lima','1971-08-07','283746591','19283746502','Travessa Alegre, 125','14827593','Frente','4','Aposentado','N','2022-06-07',1001,1004,423),(663,'Fernanda Souza','1989-06-14','918273645','10293847564','Rua das Flores, 1102','75839201','Apto','5','Diarista','S','2021-01-03',1002,1005,356),(664,'Pedro Carvalho','1995-01-27','564738291','83746592038','Rua da Paz, 182','12345678','Fundos','3','Pedreiro','S','2023-07-09',1001,1006,470),(665,'Maria Almeida','1980-10-10','918273645','10293847560','Av. Brasil, 2034','75829104','Casa','6','Costureira','N','2020-05-27',1002,1007,310),(666,'Lucas Lima','1977-12-02','384726198','84736251093','Travessa Alegre, 389','13248572','Apto','1','Motorista','S','2022-12-10',1001,1003,340),(667,'Fernanda Santos','1994-08-16','847362510','92837461584','Rua das Flores, 294','83920147','Frente','4','Diarista','S','2021-10-14',1002,1004,416),(668,'João Almeida','1986-05-30','837465920','83746592038','Av. Central, 303','75839201','','5','Pedreiro','S','2023-03-22',1001,1005,392),(669,'Mariana Pereira','1992-03-19','283746591','19283746502','Travessa Alegre, 125','84930275','Fundos','2','Cozinheira','N','2020-09-04',1002,1006,455),(670,'Pedro Silva','1973-01-06','239847562','27485930284','Rua das Flores, 774','14827593','Frente','3','Motorista','S','2021-05-29',1001,1007,419),(671,'Fernanda Lima','1996-09-25','194837562','94837265920','Rua da Paz, 624','18375692','Casa','4','Diarista','S','2023-10-10',1002,1003,331),(672,'Carlos Almeida','1982-04-01','283746591','19283746502','Av. Central, 678','12398475','Apto','1','Pedreiro','N','2020-12-17',1001,1004,309),(673,'Ana Oliveira','1990-07-23','193847265','12398745612','Rua das Flores, 874','87654321','Frente','2','Costureira','S','2022-07-13',1002,1005,365),(674,'José Pereira','1985-11-04','748392615','93847592013','Travessa Alegre, 453','13467985','','5','Motorista','S','2023-02-03',1001,1006,306),(675,'Maria Santos','1978-02-19','928374615','01928374650','Rua da Paz, 102','92746182','Fundos','6','Diarista','N','2021-04-21',1002,1007,337),(676,'Lucas Carvalho','1992-09-11','837465920','83746592038','Av. Central, 55','56473829','Casa','4','Pedreiro','S','2024-02-11',1001,1003,448),(677,'Fernanda Almeida','1980-06-06','293847561','84736251093','Rua das Flores, 774','91827364','Apto','3','Costureira','N','2022-04-04',1002,1004,361),(678,'João Santos','1995-03-30','394857126','47583920147','Travessa Alegre, 389','75829104','Frente','5','Motorista','S','2020-11-21',1001,1005,490),(679,'Ana Lima','1976-05-27','193847566','82736495038','Rua da Paz, 890','75839201','','1','Diarista','S','2021-06-01',1002,1006,470),(680,'Pedro Oliveira','1969-10-14','394857623','93847592013','Av. Brasil, 1500','13248572','Casa','6','Aposentado','N','2023-01-29',1001,1007,311),(681,'Maria Oliveira','1988-03-21','983726451','12345678901','Rua das Flores, 123','12345678','Apto','4','Cozinheira','S','2023-03-15',1002,1004,402),(682,'João Lima','1975-06-10','982341654','98765432100','Av. Central, 56','87654321','Casa','3','Motorista','S','2022-08-11',1001,1003,388),(683,'Fernanda Silva','1992-12-01','918273645','45678912300','Rua da Paz, 789','11223344','Frente','2','Costureira','N','2021-01-20',1002,1005,312),(684,'Carlos Pereira','1980-07-07','923456189','32165498712','Travessa Alegre, 452','99887766','Fundos','5','Pedreiro','S','2020-07-30',1001,1006,345),(685,'Ana Santos','1995-05-05','938475610','11122233344','Rua das Flores, 321','33445566','Apto','1','Diarista','N','2024-02-02',1002,1007,376),(686,'Pedro Carvalho','1983-09-18','927364519','55566677788','Av. Central, 234','44556677','Casa','3','Aposentado','S','2023-10-18',1001,1003,351),(687,'Paula Almeida','1978-04-27','918273645','66677788899','Rua da Paz, 999','55667788','Fundos','6','Diarista','S','2022-03-27',1002,1006,399),(688,'Lucas Souza','1990-11-03','934875261','77788899900','Travessa Alegre, 70','66778899','Frente','2','Pedreiro','S','2021-09-09',1001,1004,360),(689,'Mariana Lima','1986-08-22','918263547','88899900011','Av. Central, 89','77889900','Apto','4','Costureira','N','2020-05-05',1002,1005,390),(690,'José Santos','1971-02-12','937261849','99900011122','Rua das Flores, 456','88990011','Casa','5','Aposentado','S','2024-01-15',1001,1007,301),(691,'Lucas Pereira','1989-06-14','918273645','11133355577','Rua da Paz, 12','88997766','Frente','2','Pedreiro','S','2022-04-01',1001,1004,390),(692,'Paula Carvalho','1993-08-29','928374615','22244466688','Travessa Alegre, 91','77886655','Fundos','3','Costureira','N','2023-11-12',1002,1003,347),(693,'José Almeida','1980-01-30','937261849','33355577799','Av. Central, 109','66775544','Casa','4','Aposentado','S','2020-09-05',1001,1006,322),(694,'Mariana Souza','1987-10-19','837465920','44466688800','Rua das Flores, 40','55664433','Apto','5','Diarista','N','2021-06-20',1002,1005,377),(695,'Pedro Silva','1976-05-03','847362915','55577799911','Travessa Alegre, 320','44553322','Fundos','2','Motorista','S','2022-01-08',1001,1007,359),(696,'Ana Lima','1991-12-14','928374615','66688800022','Av. Central, 101','33442211','Apto','3','Cozinheira','S','2023-04-03',1002,1004,366),(697,'Carlos Santos','1982-03-25','918273645','77799911133','Rua da Paz, 82','22331100','Casa','6','Pedreiro','N','2024-02-27',1001,1003,401),(698,'Fernanda Souza','1994-07-16','928374615','88800022244','Rua das Flores, 112','11220099','Frente','4','Diarista','S','2020-12-19',1002,1006,330),(699,'João Oliveira','1979-11-09','918273645','99911133355','Travessa Alegre, 198','00019988','Fundos','5','Motorista','S','2021-08-23',1001,1005,318),(700,'Maria Pereira','1986-01-06','837465920','00022244466','Av. Central, 37','88990011','Apto','3','Cozinheira','N','2023-09-09',1002,1007,312),(701,'Lucas Lima','1990-04-18','918273645','12345678909','Rua das Flores, 300','12345678','Frente','3','Pedreiro','S','2022-05-10',1001,1004,370),(702,'Paula Santos','1983-09-25','837465920','98765432100','Av. Central, 211','87654321','Apto','2','Diarista','S','2021-03-20',1002,1003,360),(703,'Carlos Oliveira','1975-11-30','928374615','45678912345','Travessa Alegre, 115','34567890','Fundos','5','Aposentado','N','2020-10-01',1001,1006,312),(704,'Mariana Lima','1992-06-12','918273645','78945612300','Rua da Paz, 55','23456789','Casa','4','Costureira','S','2023-07-15',1002,1005,345),(705,'Pedro Souza','1981-08-07','837465920','32165498700','Rua das Flores, 498','45612378','Apto','3','Motorista','N','2022-11-22',1001,1007,330),(706,'Ana Pereira','1996-02-28','928374615','65498732100','Av. Central, 122','56781234','Frente','2','Cozinheira','S','2021-06-30',1002,1004,315),(707,'José Carvalho','1984-03-14','918273645','78912345678','Travessa Alegre, 61','67812345','Casa','4','Pedreiro','S','2020-04-04',1001,1003,390),(708,'Fernanda Silva','1988-07-19','837465920','89123456789','Rua da Paz, 199','78901234','Fundos','5','Diarista','N','2022-12-11',1002,1006,385),(709,'João Almeida','1977-12-03','928374615','91234567890','Rua das Flores, 910','89012345','Apto','6','Motorista','S','2021-01-08',1001,1005,312),(710,'Maria Santos','1991-01-22','918273645','93456789012','Av. Central, 70','90123456','Frente','3','Costureira','S','2023-03-03',1002,1007,327),(711,'Lucas Souza','1985-05-16','928374615','10101010101','Rua da Paz, 301','10293847','Apto','2','Pedreiro','S','2021-04-14',1001,1004,399),(712,'Paula Lima','1990-10-25','837465920','12121212121','Av. Central, 511','91827364','Casa','3','Diarista','S','2023-07-22',1002,1003,376),(713,'Carlos Silva','1979-08-30','918273645','13131313131','Travessa Alegre, 78','83746592','Fundos','5','Motorista','N','2020-09-10',1001,1006,340),(714,'Mariana Pereira','1993-06-17','837465920','14141414141','Rua das Flores, 456','19283746','Apto','4','Costureira','S','2022-06-01',1002,1005,362),(715,'Pedro Almeida','1982-03-21','928374615','15151515151','Rua da Paz, 250','56473829','Frente','6','Aposentado','N','2023-10-09',1001,1007,310),(716,'Ana Oliveira','1995-09-05','918273645','16161616161','Av. Central, 32','90817263','Casa','2','Cozinheira','S','2021-02-18',1002,1004,321),(717,'José Santos','1978-11-11','837465920','17171717171','Rua das Flores, 789','81927364','Fundos','3','Pedreiro','S','2020-07-25',1001,1003,354),(718,'Fernanda Carvalho','1986-04-14','928374615','18181818181','Travessa Alegre, 214','91827364','Apto','4','Diarista','N','2022-11-30',1002,1006,380),(719,'João Lima','1991-07-23','918273645','19191919191','Av. Central, 75','81726345','Frente','5','Motorista','S','2023-01-17',1001,1005,367),(720,'Maria Souza','1983-12-28','837465920','20202020202','Rua da Paz, 61','71625384','Casa','2','Costureira','S','2024-04-01',1002,1007,313),(721,'Lucas Andrade','1987-03-11','928374615','21212121212','Rua das Flores, 202','12348765','Fundos','3','Pedreiro','S','2021-08-14',1001,1004,346),(722,'Paula Ferreira','1994-11-19','918273645','22222222222','Av. Central, 92','56781234','Apto','2','Diarista','N','2023-06-22',1002,1003,388),(723,'Carlos Ramos','1976-06-25','837465920','23232323232','Travessa Alegre, 303','87654321','Casa','4','Aposentado','S','2020-10-10',1001,1006,317),(724,'Mariana Lopes','1989-02-09','928374615','24242424242','Rua da Paz, 333','33445566','Frente','3','Costureira','S','2022-05-17',1002,1005,319),(725,'Pedro Martins','1981-07-30','918273645','25252525252','Av. Central, 189','44556677','Apto','5','Motorista','S','2023-04-12',1001,1007,360),(726,'Ana Costa','1996-05-16','837465920','26262626262','Rua das Flores, 67','55667788','Casa','2','Cozinheira','S','2021-12-01',1002,1004,378),(727,'José Batista','1977-10-03','928374615','27272727272','Travessa Alegre, 70','66778899','Fundos','6','Pedreiro','N','2020-06-21',1001,1003,311),(728,'Fernanda Rocha','1985-01-27','918273645','28282828282','Av. Central, 180','77889900','Apto','4','Diarista','S','2022-08-30',1002,1006,358),(729,'João Melo','1992-09-14','837465920','29292929292','Rua da Paz, 198','88990011','Frente','3','Motorista','S','2023-02-02',1001,1005,352),(730,'Maria Brito','1980-04-22','928374615','30303030303','Rua das Flores, 444','99887766','Casa','5','Costureira','N','2024-03-14',1002,1007,395),(731,'Lucas Neves','1986-08-12','837465920','31313131313','Travessa Alegre, 220','11112222','Apto','4','Pedreiro','S','2021-07-14',1001,1004,333),(732,'Paula Rocha','1993-10-25','918273645','32323232323','Av. Central, 98','22223333','Casa','3','Diarista','N','2023-05-20',1002,1003,344),(733,'Carlos Ferreira','1978-05-19','928374615','33333333333','Rua da Paz, 155','33334444','Fundos','5','Motorista','S','2020-11-30',1001,1006,357),(734,'Mariana Nunes','1990-01-03','837465920','34343434343','Rua das Flores, 90','44445555','Frente','2','Costureira','S','2022-04-18',1002,1005,362),(735,'Pedro Gomes','1982-02-14','918273645','35353535353','Travessa Alegre, 18','55556666','Apto','4','Aposentado','N','2023-07-23',1001,1007,371),(736,'Ana Ribeiro','1995-07-27','928374615','36363636363','Av. Central, 299','66667777','Casa','2','Cozinheira','S','2021-03-08',1002,1004,388),(737,'José Costa','1984-04-05','837465920','37373737373','Rua da Paz, 400','77778888','Fundos','3','Pedreiro','S','2020-08-15',1001,1003,349),(738,'Fernanda Martins','1989-11-09','918273645','38383838383','Rua das Flores, 307','88889999','Apto','5','Diarista','N','2022-10-30',1002,1006,312),(739,'João Lopes','1977-06-18','928374615','39393939393','Travessa Alegre, 40','99990000','Frente','4','Motorista','S','2023-01-27',1001,1005,390),(740,'Maria Antunes','1987-12-21','837465920','40404040404','Av. Central, 88','10101010','Casa','2','Costureira','S','2024-02-14',1002,1007,327),(741,'Lucas Moreira','1983-03-14','918273645','41414141414','Rua das Flores, 12','11113333','Fundos','3','Pedreiro','S','2021-05-16',1001,1004,343),(742,'Paula Teixeira','1992-09-26','837465920','42424242424','Av. Central, 65','22224444','Apto','2','Diarista','N','2023-06-12',1002,1003,366),(743,'Carlos Mendonça','1975-08-30','928374615','43434343434','Rua da Paz, 510','33335555','Casa','5','Aposentado','S','2020-12-01',1001,1006,381),(744,'Mariana Costa','1991-05-19','918273645','44444444444','Travessa Alegre, 191','44446666','Frente','3','Costureira','S','2022-03-22',1002,1005,395),(745,'Pedro Rocha','1980-11-07','837465920','45454545454','Av. Central, 33','55557777','Apto','4','Motorista','S','2023-09-08',1001,1007,372),(746,'Ana Melo','1996-01-22','928374615','46464646464','Rua das Flores, 85','66668888','Casa','2','Cozinheira','S','2021-01-30',1002,1004,325),(747,'José Almeida','1985-04-13','918273645','47474747474','Travessa Alegre, 48','77779999','Fundos','6','Pedreiro','N','2020-06-11',1001,1003,334),(748,'Fernanda Lima','1988-07-05','837465920','48484848484','Av. Central, 201','88880000','Apto','4','Diarista','S','2022-09-29',1002,1006,388),(749,'João Ribeiro','1979-10-16','928374615','49494949494','Rua da Paz, 123','99991111','Frente','3','Motorista','S','2023-03-03',1001,1005,341),(750,'Maria Souza','1984-12-31','918273645','50505050505','Rua das Flores, 402','10111213','Casa','2','Costureira','S','2024-01-10',1002,1005,319),(800,'Rafael Martins','1990-08-15','123456789','98765432100','Rua das Palmeiras, 120','12345678','Apto 202','4','Professor','S','2025-09-25',1001,1003,330),(801,'Martins Cesar','1990-08-15','123456789','98765432100','Rua das Palmeiras, 120','12345678','Apto 202','4','Marceneiro','S','2025-09-25',1001,1003,330);
/*!40000 ALTER TABLE `tb_beneficiario` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trInsert_Beneficiario` AFTER INSERT ON `tb_beneficiario` FOR EACH ROW begin
				insert into audiBeneficiario set
					Usuario = user(),
					Beneficiario_Criado = new.nm_beneficiario,
					Tipo_Alteracao = 'INSERT',
					Data_Alteracao = now();
			end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trUpdate_EstadoCivil` AFTER UPDATE ON `tb_beneficiario` FOR EACH ROW begin
            
				declare estado_antigo varchar(20);
                declare estado_novo varchar(20);
                declare nome_beneficiario varchar(100);
                declare CPF char(11);
                
                -- pega o cpf
                select cd_cpf
				into CPF
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;
                
                -- pega o nome do beneficiário
                select nm_beneficiario 
				into nome_beneficiario
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;
                
				-- pega o Estado Civil anterior
				select nm_estado
				into estado_antigo
				from estado_civil
				where cd_estado_civil = old.cd_estado_civil;
                
                -- pega o Estado Civil atualizado
				select nm_estado
				into estado_novo
				from estado_civil
				where cd_estado_civil = new.cd_estado_civil;
                
                insert into audiEstadoCivil set
                Usuario = user(),
                Beneficiario = nome_beneficiario,
                CPF_Beneficiario = CPF,
				Estado_Civil_Antigo = estado_antigo,
				Estado_Civil_Novo = estado_novo,
				Data_Alteracao = now();
			end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tb_beneficiariobe`
--

DROP TABLE IF EXISTS `tb_beneficiariobe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_beneficiariobe` (
  `cd_beneficiario` int DEFAULT NULL,
  `cd_beneficio` int DEFAULT NULL,
  `dt_beneficio` date DEFAULT NULL,
  KEY `fk_beneficiarioBE_beneficiario` (`cd_beneficiario`),
  KEY `fk_beneficiarioBE_beneficio` (`cd_beneficio`),
  CONSTRAINT `fk_beneficiarioBE_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_beneficiarioBE_beneficio` FOREIGN KEY (`cd_beneficio`) REFERENCES `tb_beneficio` (`cd_beneficio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_beneficiariobe`
--

LOCK TABLES `tb_beneficiariobe` WRITE;
/*!40000 ALTER TABLE `tb_beneficiariobe` DISABLE KEYS */;
INSERT INTO `tb_beneficiariobe` VALUES (601,751,'2023-01-15'),(602,754,'2022-11-23'),(603,757,'2023-05-10'),(604,752,'2024-02-19'),(605,753,'2023-07-01'),(606,759,'2022-12-04'),(607,765,'2023-08-30'),(608,755,'2022-10-17'),(609,758,'2023-03-22'),(610,761,'2024-01-06'),(611,751,'2022-04-25'),(612,764,'2023-09-13'),(613,753,'2022-06-20'),(614,766,'2023-11-29'),(615,768,'2022-09-05'),(616,767,'2024-02-14'),(617,762,'2023-06-18'),(618,758,'2023-01-01'),(619,770,'2022-08-11'),(620,752,'2024-03-08'),(621,769,'2023-04-04'),(622,756,'2022-11-12'),(623,755,'2023-10-27'),(624,759,'2024-01-29'),(625,751,'2022-07-31'),(626,754,'2023-05-25'),(627,766,'2022-03-30'),(628,767,'2023-12-22'),(629,760,'2023-06-14'),(630,765,'2023-02-08'),(631,751,'2022-04-02'),(632,761,'2023-11-11'),(633,755,'2023-03-19'),(634,763,'2022-05-09'),(635,757,'2023-09-02'),(636,768,'2024-01-20'),(637,752,'2023-07-07'),(638,769,'2023-12-04'),(639,753,'2022-06-28'),(640,758,'2023-08-11'),(641,754,'2023-04-17'),(642,770,'2022-11-15'),(643,766,'2023-10-03'),(644,764,'2022-09-08'),(645,755,'2024-02-01'),(646,756,'2023-03-30'),(647,767,'2023-05-03'),(648,762,'2022-07-18'),(649,761,'2023-09-21'),(650,758,'2022-10-25'),(651,760,'2024-01-12'),(652,759,'2023-12-31'),(653,763,'2023-01-27'),(654,751,'2022-08-05'),(655,769,'2023-07-15'),(656,754,'2022-12-10'),(657,752,'2023-06-09'),(658,768,'2024-03-02'),(659,755,'2023-04-26'),(660,766,'2022-05-20'),(661,770,'2023-02-19'),(662,756,'2022-11-07'),(663,764,'2023-08-16'),(664,753,'2023-10-01'),(665,761,'2023-01-04'),(666,765,'2022-06-11'),(667,759,'2023-09-17'),(668,758,'2024-01-23'),(669,752,'2022-10-29'),(670,769,'2023-03-07'),(671,757,'2023-11-13'),(672,754,'2022-09-24'),(673,767,'2023-07-28'),(674,755,'2023-05-11'),(675,763,'2022-08-02'),(676,753,'2023-12-08'),(677,760,'2024-02-07'),(678,764,'2022-06-19'),(679,762,'2023-04-10'),(680,751,'2023-10-19'),(681,756,'2023-01-21'),(682,766,'2022-07-29'),(683,770,'2023-11-06'),(684,758,'2022-03-11'),(685,769,'2023-06-25'),(686,752,'2023-02-13'),(687,768,'2024-01-03'),(688,755,'2023-09-08'),(689,765,'2022-10-20'),(690,759,'2023-05-18'),(691,753,'2022-08-23'),(692,767,'2023-07-10'),(693,760,'2024-03-14'),(694,751,'2022-11-28'),(695,762,'2023-01-09'),(696,757,'2023-10-30'),(697,754,'2022-06-05'),(698,758,'2023-08-05'),(699,766,'2022-09-16'),(700,755,'2024-02-26'),(701,753,'2023-03-15'),(702,759,'2022-12-20'),(703,755,'2023-07-11'),(704,751,'2022-09-05'),(705,766,'2023-11-18'),(706,760,'2024-02-02'),(707,758,'2023-01-25'),(708,767,'2022-10-14'),(709,762,'2023-04-22'),(710,770,'2023-12-30'),(711,752,'2022-06-06'),(712,763,'2023-10-10'),(713,754,'2023-02-19'),(714,756,'2022-11-30'),(715,769,'2024-01-16'),(716,764,'2023-05-14'),(717,751,'2022-08-25'),(718,757,'2023-09-19'),(719,768,'2023-03-28'),(720,753,'2022-07-12'),(721,765,'2023-06-30'),(722,755,'2023-01-08'),(723,761,'2023-10-25'),(724,752,'2022-10-02'),(725,766,'2023-08-07'),(726,759,'2022-09-11'),(727,760,'2024-03-05'),(728,763,'2023-11-01'),(729,754,'2023-02-04'),(730,767,'2022-12-17'),(731,769,'2023-07-03'),(732,758,'2022-06-01'),(733,756,'2023-04-13'),(734,764,'2023-09-07'),(735,770,'2022-08-20'),(736,762,'2023-01-30'),(737,751,'2023-11-23'),(738,765,'2023-05-05'),(739,757,'2022-07-26'),(740,753,'2023-10-04'),(741,761,'2023-02-14'),(742,752,'2022-09-27'),(743,768,'2024-01-28'),(744,755,'2023-08-16'),(745,766,'2023-03-06'),(746,754,'2022-10-21'),(747,759,'2023-06-01'),(748,770,'2023-12-12'),(749,756,'2022-11-04'),(750,763,'2023-04-27');
/*!40000 ALTER TABLE `tb_beneficiariobe` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trUpdate_Beneficio` AFTER UPDATE ON `tb_beneficiariobe` FOR EACH ROW begin
				/* declarando as "variáveis" que irei usar para que na tabela de auditoria apareça os 
                nomes dos beneficios e os nomes dos beneficiarios, ao invés de aparecer os códigos deles 
                (assim fica mais fácil de saber o que foi mudado) */
				declare nome_beneficiario varchar(100);
				declare beneficio_antigo varchar(100);
				declare beneficio_novo varchar(100);

				-- pega o nome do beneficiário
				select nm_beneficiario 
				into nome_beneficiario
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;

				-- pega o benefício anterior
				select nm_beneficio
				into beneficio_antigo
				from tb_beneficio
				where cd_beneficio = old.cd_beneficio;

				-- pega o benefício atualizado
				select nm_beneficio
				into beneficio_novo
				from tb_beneficio
				where cd_beneficio = new.cd_beneficio;

				insert into audiBeneficios set
					Usuario = user(),
					Beneficio_Anterior = beneficio_antigo,
					Beneficio_Posterior = beneficio_novo,
					Beneficiario_Afetado = nome_beneficiario,
					Data_Alteracao = now();
			end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tb_beneficiarioc`
--

DROP TABLE IF EXISTS `tb_beneficiarioc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_beneficiarioc` (
  `cd_beneficiario` int DEFAULT NULL,
  `cd_curso` int DEFAULT NULL,
  `nm_mes` varchar(20) DEFAULT NULL,
  `aa_curso` year DEFAULT NULL,
  KEY `fk_beneficiarioC_beneficiario` (`cd_beneficiario`),
  KEY `fk_beneficiarioC_curso` (`cd_curso`),
  CONSTRAINT `fk_beneficiarioC_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_beneficiarioC_curso` FOREIGN KEY (`cd_curso`) REFERENCES `tb_curso` (`cd_curso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_beneficiarioc`
--

LOCK TABLES `tb_beneficiarioc` WRITE;
/*!40000 ALTER TABLE `tb_beneficiarioc` DISABLE KEYS */;
INSERT INTO `tb_beneficiarioc` VALUES (601,771,'Janeiro',2023),(602,774,'Março',2022),(603,773,'Julho',2023),(604,772,'Agosto',2022),(605,775,'Fevereiro',2024),(606,776,'Outubro',2022),(607,778,'Maio',2023),(608,779,'Abril',2023),(609,781,'Setembro',2022),(610,780,'Dezembro',2023),(611,777,'Janeiro',2022),(612,782,'Junho',2024),(613,783,'Fevereiro',2023),(614,785,'Março',2023),(615,784,'Julho',2022),(616,776,'Novembro',2023),(617,773,'Outubro',2022),(618,788,'Abril',2024),(619,771,'Janeiro',2023),(620,790,'Setembro',2023),(621,775,'Maio',2022),(622,789,'Agosto',2023),(623,781,'Junho',2023),(624,786,'Março',2024),(625,777,'Julho',2022),(626,778,'Janeiro',2024),(627,774,'Abril',2022),(628,779,'Dezembro',2023),(629,773,'Outubro',2022),(630,772,'Setembro',2022),(631,787,'Fevereiro',2023),(632,790,'Agosto',2024),(633,771,'Maio',2022),(634,783,'Junho',2023),(635,788,'Novembro',2022),(636,785,'Julho',2023),(637,789,'Abril',2023),(638,782,'Janeiro',2022),(639,786,'Março',2023),(640,784,'Outubro',2022),(641,776,'Setembro',2023),(642,781,'Dezembro',2022),(643,779,'Fevereiro',2024),(644,774,'Junho',2022),(645,787,'Maio',2023),(646,775,'Agosto',2023),(647,780,'Abril',2023),(648,777,'Janeiro',2022),(649,772,'Novembro',2023),(650,789,'Setembro',2022),(651,785,'Julho',2022),(652,773,'Março',2023),(653,790,'Dezembro',2023),(654,786,'Junho',2024),(655,778,'Outubro',2023),(656,771,'Fevereiro',2022),(657,776,'Maio',2024),(658,784,'Agosto',2022),(659,782,'Abril',2022),(660,780,'Julho',2023),(661,781,'Janeiro',2023),(662,787,'Setembro',2023),(663,775,'Março',2022),(664,774,'Dezembro',2022),(665,779,'Novembro',2022),(666,789,'Junho',2023),(667,788,'Fevereiro',2023),(668,777,'Outubro',2022),(669,773,'Agosto',2023),(670,783,'Abril',2024),(671,772,'Janeiro',2024),(672,776,'Julho',2022),(673,784,'Maio',2022),(674,790,'Setembro',2023),(675,779,'Outubro',2022),(676,785,'Junho',2023),(677,771,'Abril',2022),(678,782,'Novembro',2022),(679,774,'Agosto',2023),(680,781,'Janeiro',2023),(681,775,'Setembro',2022),(682,783,'Fevereiro',2024),(683,778,'Maio',2023),(684,787,'Dezembro',2022),(685,788,'Junho',2023),(686,786,'Outubro',2022),(687,780,'Abril',2024),(688,789,'Agosto',2022),(689,773,'Março',2022),(690,777,'Julho',2023),(691,772,'Setembro',2023),(692,790,'Janeiro',2024),(693,779,'Novembro',2022),(694,784,'Fevereiro',2023),(695,776,'Dezembro',2023),(696,785,'Junho',2022),(697,771,'Agosto',2023),(698,780,'Abril',2023),(699,775,'Outubro',2022),(700,781,'Julho',2023),(701,771,'Abril',2023),(702,774,'Junho',2022),(703,779,'Setembro',2023),(704,785,'Março',2024),(705,772,'Agosto',2022),(706,786,'Fevereiro',2023),(707,790,'Julho',2023),(708,773,'Janeiro',2022),(709,778,'Outubro',2023),(710,789,'Novembro',2022),(711,784,'Dezembro',2023),(712,787,'Maio',2024),(713,775,'Setembro',2022),(714,780,'Agosto',2023),(715,776,'Abril',2023),(716,781,'Março',2022),(717,788,'Outubro',2022),(718,777,'Fevereiro',2023),(719,779,'Janeiro',2024),(720,789,'Junho',2023),(721,774,'Novembro',2023),(722,785,'Maio',2022),(723,782,'Julho',2023),(724,790,'Setembro',2023),(725,771,'Junho',2022),(726,778,'Agosto',2023),(727,784,'Outubro',2022),(728,786,'Janeiro',2023),(729,787,'Março',2024),(730,776,'Abril',2023),(731,772,'Julho',2022),(732,779,'Novembro',2023),(733,780,'Setembro',2022),(734,788,'Fevereiro',2024),(735,775,'Dezembro',2023),(736,781,'Janeiro',2022),(737,783,'Abril',2024),(738,789,'Junho',2023),(739,774,'Outubro',2022),(740,778,'Agosto',2023),(741,785,'Julho',2022),(742,784,'Março',2023),(743,787,'Setembro',2023),(744,773,'Novembro',2022),(745,790,'Maio',2024),(746,771,'Janeiro',2023),(747,776,'Abril',2022),(748,779,'Outubro',2023),(749,786,'Fevereiro',2023),(750,778,'Dezembro',2023);
/*!40000 ALTER TABLE `tb_beneficiarioc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_beneficio`
--

DROP TABLE IF EXISTS `tb_beneficio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_beneficio` (
  `cd_beneficio` int NOT NULL,
  `nm_beneficio` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_beneficio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_beneficio`
--

LOCK TABLES `tb_beneficio` WRITE;
/*!40000 ALTER TABLE `tb_beneficio` DISABLE KEYS */;
INSERT INTO `tb_beneficio` VALUES (751,'Cesta Básica'),(752,'Atendimento Psicológico'),(753,'Auxílio Transporte'),(754,'Curso de Capacitação Profissional'),(755,'Atendimento Médico'),(756,'Doação de Roupas'),(757,'Doação de Brinquedos'),(758,'Auxílio Financeiro'),(759,'Curso de Alfabetização'),(760,'Orientação Jurídica'),(761,'Reforço Escolar'),(762,'Oficinas Culturais'),(763,'Aulas de Informática'),(764,'Acompanhamento Nutricional'),(765,'Atividades de Lazer'),(766,'Doação de Materiais Escolares'),(767,'Atendimento Odontológico'),(768,'Auxílio para Pagamento de Aluguel'),(769,'Encaminhamento para Emprego'),(770,'Apoio Psicossocial Familiar');
/*!40000 ALTER TABLE `tb_beneficio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_cidade`
--

DROP TABLE IF EXISTS `tb_cidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_cidade` (
  `cd_cidade` int NOT NULL,
  `nm_cidade` varchar(50) DEFAULT NULL,
  `sg_uf` char(2) DEFAULT NULL,
  PRIMARY KEY (`cd_cidade`),
  KEY `fk_cidade_uf` (`sg_uf`),
  CONSTRAINT `fk_cidade_uf` FOREIGN KEY (`sg_uf`) REFERENCES `tb_uf` (`sg_uf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cidade`
--

LOCK TABLES `tb_cidade` WRITE;
/*!40000 ALTER TABLE `tb_cidade` DISABLE KEYS */;
INSERT INTO `tb_cidade` VALUES (1,'Acrelândia','AC'),(2,'Rio Branco','AC'),(3,'Brasiléia','AC'),(4,'Cruzeiro do Sul','AC'),(5,'Sena Madureira','AC'),(6,'Porto Walter','AC'),(7,'Feijó','AC'),(8,'Tarauacá','AC'),(9,'Xapuri','AC'),(10,'Alto Alegre do Maranhão','MA'),(11,'Bacabal','MA'),(12,'Barra do Corda','MA'),(13,'Caxias','MA'),(14,'Imperatriz','MA'),(15,'São Luís','MA'),(16,'Açailândia','MA'),(17,'Timon','MA'),(18,'Codó','MA'),(19,'Chapadinha','MA'),(20,'Araguaína','TO'),(21,'Palmas','TO'),(22,'Gurupi','TO'),(23,'Paraíso do Tocantins','TO'),(24,'Dianópolis','TO'),(25,'Araguatins','TO'),(26,'Augustinópolis','TO'),(27,'Campos Lindos','TO'),(28,'Miracema do Tocantins','TO'),(29,'Tocantinópolis','TO'),(30,'Balsas','MA'),(31,'Buriti Bravo','MA'),(32,'São João dos Patos','MA'),(33,'Viana','MA'),(34,'Coroatá','MA'),(35,'Pindaré-Mirim','MA'),(36,'Vitorino Freire','MA'),(37,'Igarapé Grande','MA'),(38,'São José de Ribamar','MA'),(39,'Santa Inês','MA'),(40,'Paço do Lumiar','MA'),(41,'Timon','MA'),(42,'Vitória do Mearim','MA'),(43,'Brejo','MA'),(44,'Ribamar Fiquene','MA'),(45,'Mirinzal','MA'),(46,'Santa Luzia','MA'),(47,'Bacabeira','MA'),(48,'São Bento','MA'),(49,'Balsas','MA'),(50,'Guarapari','ES'),(51,'Vitória','ES'),(52,'Linhares','ES'),(53,'Cachoeiro de Itapemirim','ES'),(54,'Colatina','ES'),(55,'São Mateus','ES'),(56,'Serra','ES'),(57,'Cariacica','ES'),(58,'Vila Velha','ES'),(59,'Aracruz','ES'),(60,'Afonso Cláudio','ES'),(61,'Domingos Martins','ES'),(62,'Marechal Floriano','ES'),(63,'Iúna','ES'),(64,'Dores do Rio Preto','ES'),(65,'Viana','ES'),(66,'Guarapari','ES'),(67,'Pinheiros','ES'),(68,'Vila Valério','ES'),(69,'São Gabriel da Palha','ES'),(70,'Baixo Guandu','ES'),(71,'Mimoso do Sul','ES'),(72,'Laranja da Terra','ES'),(73,'Castelo','ES'),(74,'Itarana','ES'),(75,'Santa Teresa','ES'),(76,'Pancas','ES'),(77,'Conceição da Barra','ES'),(78,'Apiacá','ES'),(79,'Águia Branca','ES'),(80,'Ibitirama','ES'),(81,'Montanha','ES'),(82,'São Roque do Canaã','ES'),(83,'Nova Venécia','ES'),(84,'Anchieta','ES'),(85,'Iconha','ES'),(86,'Rio Bananal','ES'),(87,'Santo Antônio do Jussari','BA'),(88,'Salvador','BA'),(89,'Feira de Santana','BA'),(90,'Vitória da Conquista','BA'),(91,'Camaçari','BA'),(92,'Itabuna','BA'),(93,'Ilhéus','BA'),(94,'Jequié','BA'),(95,'Lauro de Freitas','BA'),(96,'Juazeiro','BA'),(97,'Barreiras','BA'),(98,'Alagoinhas','BA'),(99,'Simões Filho','BA'),(100,'Porto Seguro','BA'),(101,'Maracás','BA'),(102,'Santo Antônio de Jesus','BA'),(103,'Valença','BA'),(104,'Santa Maria da Vitória','BA'),(105,'Teixeira de Freitas','BA'),(106,'Mucuri','BA'),(107,'Muritiba','BA'),(108,'Paripiranga','BA'),(109,'Poções','BA'),(110,'Santa Luzia','BA'),(111,'Euclides da Cunha','BA'),(112,'Camacan','BA'),(113,'Canavieiras','BA'),(114,'Itamaraju','BA'),(115,'Conceição do Coité','BA'),(116,'Candeias','BA'),(117,'Ibipetum','BA'),(118,'Cipó','BA'),(119,'Casa Nova','BA'),(120,'Cruz das Almas','BA'),(121,'Itororó','BA'),(122,'Lagoa do Pojuca','BA'),(123,'Jaguarari','BA'),(124,'Araci','BA'),(125,'Anguera','BA'),(126,'Abaré','BA'),(127,'Abaira','BA'),(128,'Amargosa','BA'),(129,'Coaraci','BA'),(130,'Jiquiriçá','BA'),(131,'Taperoá','BA'),(132,'Itapetinga','BA'),(133,'Pé de Serra','BA'),(134,'Barra do Choça','BA'),(135,'Camamu','BA'),(136,'Ubaitaba','BA'),(137,'Teolândia','BA'),(138,'Sapeaçu','BA'),(139,'São Felipe','BA'),(140,'Ibirataia','BA'),(141,'Saubara','BA'),(142,'Uruçuca','BA'),(143,'Jandaíra','BA'),(144,'Boa Vista do Tupim','BA'),(145,'São Sebastião do Passé','BA'),(146,'Mata de São João','BA'),(147,'Amélia Rodrigues','BA'),(148,'Pedrão','BA'),(149,'Muniz Ferreira','BA'),(150,'Serrinha','BA'),(151,'Porto Alegre','RS'),(152,'Caxias do Sul','RS'),(153,'Pelotas','RS'),(154,'Santa Maria','RS'),(155,'Passo Fundo','RS'),(156,'São Leopoldo','RS'),(157,'Novo Hamburgo','RS'),(158,'Gravataí','RS'),(159,'Viamão','RS'),(160,'Rio Grande','RS'),(161,'Lajeado','RS'),(162,'Bagé','RS'),(163,'Uruguaiana','RS'),(164,'Erechim','RS'),(165,'Santana do Livramento','RS'),(166,'Alvorada','RS'),(167,'Ijuí','RS'),(168,'Santa Cruz do Sul','RS'),(169,'São Borja','RS'),(170,'São Gabriel','RS'),(171,'Carazinho','RS'),(172,'Sapucaia do Sul','RS'),(173,'Vera Cruz','RS'),(174,'Rio Pardo','RS'),(175,'Canoas','RS'),(176,'Chapecó','SC'),(177,'Florianópolis','SC'),(178,'Joinville','SC'),(179,'Blumenau','SC'),(180,'Criciúma','SC'),(181,'Lages','SC'),(182,'Itajaí','SC'),(183,'São José','SC'),(184,'Ponte Alta do Norte','SC'),(185,'Jaraguá do Sul','SC'),(186,'Rio do Sul','SC'),(187,'Caçador','SC'),(188,'Concórdia','SC'),(189,'Chapecó','SC'),(190,'Balneário Camboriú','SC'),(191,'Araranguá','SC'),(192,'Curitibanos','SC'),(193,'Palhoça','SC'),(194,'São Bento do Sul','SC'),(195,'Lages','SC'),(196,'Barra Velha','SC'),(197,'São Francisco do Sul','SC'),(198,'Tubarão','SC'),(199,'Mafra','SC'),(200,'Pomerode','SC'),(201,'Chapecó','SC'),(202,'Anitápolis','SC'),(203,'Siderópolis','SC'),(204,'Ponte Alta do Norte','SC'),(205,'Morro da Fumaça','SC'),(206,'Camboriú','SC'),(207,'Alfredo Wagner','SC'),(208,'Abelardo Luz','SC'),(209,'Lages','SC'),(210,'Curitiba','PR'),(211,'Londrina','PR'),(212,'Maringá','PR'),(213,'Foz do Iguaçu','PR'),(214,'Cascavel','PR'),(215,'Ponta Grossa','PR'),(216,'São José dos Pinhais','PR'),(217,'Araucária','PR'),(218,'Paranaguá','PR'),(219,'Guarapuava','PR'),(220,'Toledo','PR'),(221,'Apucarana','PR'),(222,'União da Vitória','PR'),(223,'Ibiporã','PR'),(224,'Paranavaí','PR'),(225,'Campo Largo','PR'),(226,'Colombo','PR'),(227,'Campo Mourão','PR'),(228,'Itaperuçu','PR'),(229,'Lapa','PR'),(230,'Pato Branco','PR'),(231,'Guarapuava','PR'),(232,'Palmeira','PR'),(233,'Castro','PR'),(234,'Cianorte','PR'),(235,'Ibiporã','PR'),(236,'São Miguel do Iguaçu','PR'),(237,'Santo Antônio da Platina','PR'),(238,'Araruna','PR'),(239,'Marechal Cândido Rondon','PR'),(240,'Francisco Beltrão','PR'),(241,'Boa Vista','RR'),(242,'Macapá','AP'),(243,'Santana','AP'),(244,'Laranjal do Jari','AP'),(245,'Oiapoque','AP'),(246,'Porto Grande','AP'),(247,'Pedra Branca do Amapari','AP'),(248,'Tartarugalzinho','AP'),(249,'Calçoene','AP'),(250,'Vitória do Jari','AP'),(251,'São Gabriel da Cachoeira','AM'),(252,'Manaus','AM'),(253,'Tabatinga','AM'),(254,'Parintins','AM'),(255,'Itapecerica da Serra','SP'),(256,'Ribeirão Pires','SP'),(257,'Mogi das Cruzes','SP'),(258,'Araraquara','SP'),(259,'Itápolis','SP'),(260,'Bertioga','SP'),(261,'Litoral Norte','SP'),(262,'Guarujá','SP'),(263,'São Vicente','SP'),(264,'Santos','SP'),(265,'Serrana','SP'),(266,'Matão','SP'),(267,'Borborema','SP'),(268,'Pitangueiras','SP'),(269,'Américo Brasiliense','SP'),(270,'Santa Fé do Sul','SP'),(271,'Mirassol','SP'),(272,'Franca','SP'),(273,'Barretos','SP'),(274,'Limeira','SP'),(275,'Indaiatuba','SP'),(276,'Cotia','SP'),(277,'Itapevi','SP'),(278,'Eirunepé','AM'),(279,'São Sebastião do Uatumã','AM'),(280,'Boca do Acre','AM'),(281,'Itacoatiara','AM'),(282,'Parintins','AM'),(283,'Manaus','AM'),(284,'Tefé','AM'),(285,'Humaitá','AM'),(286,'Manacapuru','AM'),(287,'Juruá','AM'),(288,'São Paulo de Olivença','AM'),(289,'Rio Preto da Eva','AM'),(290,'Iranduba','AM'),(291,'Novo Airão','AM'),(292,'Nhamundá','AM'),(293,'Barcelos','AM'),(294,'Maués','AM'),(295,'Autazes','AM'),(296,'Lábrea','AM'),(297,'Canutama','AM'),(298,'Manicoré','AM'),(299,'Carauari','AM'),(300,'Novo Aripuanã','AM');
/*!40000 ALTER TABLE `tb_cidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_contato`
--

DROP TABLE IF EXISTS `tb_contato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_contato` (
  `cd_contato` int NOT NULL,
  `cd_telefone` char(11) DEFAULT NULL,
  `nm_email` varchar(100) DEFAULT NULL,
  `cd_beneficiario` int DEFAULT NULL,
  PRIMARY KEY (`cd_contato`),
  KEY `fk_contato_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_contato_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_contato`
--

LOCK TABLES `tb_contato` WRITE;
/*!40000 ALTER TABLE `tb_contato` DISABLE KEYS */;
INSERT INTO `tb_contato` VALUES (791,'11987650001','ana.silva@gmail.com',601),(792,'11987650002','joao.souza@yahoo.com',602),(793,'11987650003','carla.martins@outlook.com',603),(794,'11987650004','ricardo.lima@hotmail.com',604),(795,'11987650005','mariana.alves@gmail.com',605),(796,'11987650006','rodrigo.ferreira@uol.com.br',606),(797,'11987650007','juliana.ramos@terra.com.br',607),(798,'11987650008','carlos.monteiro@protonmail.com',608),(799,'11987650009','fernanda.pereira@gmail.com',609),(800,'13981203241','leonardo.costa@yahoo.com',610),(801,'11987650011','aline.moura@outlook.com',611),(802,'11987650012','vitor.gomes@hotmail.com',612),(803,'11987650013','beatriz.cardoso@icloud.com',613),(804,'11987650014','felipe.teixeira@gmail.com',614),(805,'11987650015','rafaela.machado@yahoo.com',615),(806,'11987650016','danilo.santos@bol.com.br',616),(807,'11987650017','tatiane.lopes@gmail.com',617),(808,'11987650018','eduardo.azevedo@uol.com.br',618),(809,'11987650019','lais.campos@protonmail.com',619),(810,'11987650020','paulo.farias@outlook.com',620),(811,'11987650021','camila.barbosa@gmail.com',621),(812,'11987650022','marco.torres@yahoo.com',622),(813,'11987650023','priscila.nunes@hotmail.com',623),(814,'11987650024','renato.rocha@icloud.com',624),(815,'11987650025','elaine.souza@gmail.com',625),(816,'11987650026','lucas.ribeiro@yahoo.com.br',626),(817,'11987650027','vanessa.cavalcanti@outlook.com',627),(818,'11987650028','diego.oliveira@bol.com.br',628),(819,'11987650029','isabela.freitas@gmail.com',629),(820,'11987650030','henrique.almeida@uol.com.br',630),(821,'11987650031','adriana.vieira@terra.com.br',631),(822,'11987650032','pedro.dias@icloud.com',632),(823,'11987650033','roberta.medeiros@gmail.com',633),(824,'11987650034','tiago.camargo@yahoo.com.br',634),(825,'11987650035','amanda.queiroz@outlook.com',635),(826,'11987650036','igor.silveira@gmail.com',636),(827,'11987650037','andreia.leite@protonmail.com',637),(828,'11987650038','fabricio.coelho@gmail.com',638),(829,'11987650039','tania.araujo@terra.com.br',639),(830,'11987650040','gilberto.nascimento@outlook.com',640),(831,'11987650041','lara.pinheiro@yahoo.com',641),(832,'11987650042','mateus.batista@icloud.com',642),(833,'11987650043','marcela.dantas@gmail.com',643),(834,'11987650044','rogerio.vasconcelos@uol.com.br',644),(835,'11987650045','daniela.reis@hotmail.com',645),(836,'11987650046','bruno.pascoal@gmail.com',646),(837,'11987650047','patricia.mota@yahoo.com.br',647),(838,'11987650048','alexandre.rosa@outlook.com',648),(839,'11987650049','julio.galvao@terra.com.br',649),(840,'11987650050','sabrina.marques@gmail.com',650),(841,'11987650051','marcio.castro@gmail.com',651),(842,'11987650052','karen.silva@outlook.com',652),(843,'11987650053','geovana.souza@yahoo.com.br',653),(844,'11987650054','douglas.pinto@icloud.com',654),(845,'11987650055','claudia.ramos@gmail.com',655),(846,'11987650056','gustavo.barbosa@terra.com.br',656),(847,'11987650057','melissa.nunes@hotmail.com',657),(848,'11987650058','jonas.souza@protonmail.com',658),(849,'11987650059','regina.dias@gmail.com',659),(850,'11987650060','murilo.lopes@yahoo.com',660),(851,'11987650061','bruna.teixeira@icloud.com',661),(852,'11987650062','alessandro.rodrigues@gmail.com',662),(853,'11987650063','elaine.viana@uol.com.br',663),(854,'11987650064','nicolas.mendes@terra.com.br',664),(855,'11987650065','renata.campos@outlook.com',665),(856,'11987650066','wagner.ferraz@gmail.com',666),(857,'11987650067','mirella.goncalves@yahoo.com',667),(858,'11987650068','eduarda.lima@icloud.com',668),(859,'11987650069','sergio.martins@uol.com.br',669),(860,'11987650070','valeria.santos@gmail.com',670),(861,'11987650071','hugo.tavares@hotmail.com',671),(862,'11987650072','natalia.andrade@protonmail.com',672),(863,'11987650073','joel.pereira@gmail.com',673),(864,'11987650074','taina.magalhaes@yahoo.com',674),(865,'11987650075','mauricio.amaral@outlook.com',675),(866,'11987650076','aline.nascimento@terra.com.br',676),(867,'11987650077','ivan.cavalcante@gmail.com',677),(868,'11987650078','debora.vasconcelos@yahoo.com',678),(869,'11987650079','ricardo.felix@icloud.com',679),(870,'11987650080','fernanda.oliveira@gmail.com',680),(871,'11987650081','gabriel.cardoso@uol.com.br',681),(872,'11987650082','juliane.sousa@terra.com.br',682),(873,'11987650083','leandro.ferreira@hotmail.com',683),(874,'11987650084','patricia.goncalves@gmail.com',684),(875,'11987650085','arthur.melo@protonmail.com',685),(876,'11987650086','daniela.ramos@icloud.com',686),(877,'11987650087','paulo.marques@gmail.com',687),(878,'11987650088','jessica.almeida@outlook.com',688),(879,'11987650089','guilherme.rocha@yahoo.com.br',689),(880,'11987650090','viviane.pereira@gmail.com',690),(881,'11987650091','fabio.souza@icloud.com',691),(882,'11987650092','natalie.castro@uol.com.br',692),(883,'11987650093','vinicius.araujo@terra.com.br',693),(884,'11987650094','aline.teixeira@gmail.com',694),(885,'11987650095','roberto.costa@hotmail.com',695),(886,'11987650096','luciana.mendes@yahoo.com',696),(887,'11987650097','marcos.campos@outlook.com',697),(888,'11987650098','camila.oliveira@gmail.com',698),(889,'11987650099','thiago.santos@icloud.com',699),(890,'11987650100','tatiane.cunha@gmail.com',700),(891,'11987650101','anderson.vieira@uol.com.br',701),(892,'11987650102','isadora.barros@terra.com.br',702),(893,'11987650103','caio.batista@outlook.com',703),(894,'11987650104','elaine.ferraz@gmail.com',704),(895,'11987650105','jonathan.ramos@yahoo.com.br',705),(896,'11987650106','patricia.alves@icloud.com',706),(897,'11987650107','eduardo.torres@gmail.com',707),(898,'11987650108','lorena.silveira@uol.com.br',708),(899,'11987650109','edson.lima@terra.com.br',709),(900,'11987650110','raquel.camargo@outlook.com',710),(901,'11987650111','otavio.garcia@gmail.com',711),(902,'11987650112','joice.moura@icloud.com',712),(903,'11987650113','heitor.nunes@yahoo.com',713),(904,'11987650114','simone.costa@gmail.com',714),(905,'11987650115','samuel.freitas@terra.com.br',715),(906,'11987650116','aline.souza@outlook.com',716),(907,'11987650117','renan.pereira@gmail.com',717),(908,'11987650118','carol.rodrigues@yahoo.com.br',718),(909,'11987650119','lucas.teixeira@icloud.com',719),(910,'11987650120','nadine.castro@gmail.com',720),(911,'11987650121','enzo.almeida@uol.com.br',721),(912,'11987650122','debora.campos@terra.com.br',722),(913,'11987650123','daniel.souza@hotmail.com',723),(914,'11987650124','luana.lopes@gmail.com',724),(915,'11987650125','fernando.ribeiro@outlook.com',725),(916,'11987650126','milena.martins@yahoo.com',726),(917,'11987650127','andre.vasconcelos@gmail.com',727),(918,'11987650128','nathalia.pereira@icloud.com',728),(919,'11987650129','jean.santos@uol.com.br',729),(920,'11987650130','tamires.almeida@gmail.com',730),(921,'11987650131','eduardo.pinto@outlook.com',731),(922,'11987650132','daniele.rocha@yahoo.com',732),(923,'11987650133','rafael.lima@icloud.com',733),(924,'11987650134','kelly.sousa@gmail.com',734),(925,'11987650135','bruno.silva@terra.com.br',735),(926,'11987650136','elaine.cardoso@outlook.com',736),(927,'11987650137','cintia.camargo@yahoo.com',737),(928,'11987650138','jose.machado@gmail.com',738),(929,'11987650139','analu.vieira@icloud.com',739),(930,'11987650140','matheus.ferreira@outlook.com',740),(931,'11987650141','paloma.amaral@gmail.com',741),(932,'11987650142','ricardo.fonseca@uol.com.br',742),(933,'11987650143','priscila.monteiro@terra.com.br',743),(934,'11987650144','victor.souza@hotmail.com',744),(935,'11987650145','taina.silva@gmail.com',745),(936,'11987650146','leandro.barbosa@outlook.com',746),(937,'11987650147','vivian.teixeira@icloud.com',747),(938,'11987650148','gilberto.alves@gmail.com',748),(939,'11987650149','carla.santos@yahoo.com',749),(940,'13981203242','rodrigo.moraes@terra.com.br',750);
/*!40000 ALTER TABLE `tb_contato` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trUpdate_Contato` AFTER UPDATE ON `tb_contato` FOR EACH ROW begin
				-- declarando a "variável" que irei usar para que na tabela de auditoria apareça os nomes dos beneficiarios
				declare nome_beneficiario varchar(100);
                
                -- pega o nome do beneficiário
                select nm_beneficiario 
				into nome_beneficiario
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;
                
                insert into audiContato set
                Usuario = user(),
                Beneficiario = nome_beneficiario,
                Telefone_Antigo = old.cd_telefone,
				Telefone_Novo = new.cd_telefone,
				Data_Alteracao = now();
			end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tb_curso`
--

DROP TABLE IF EXISTS `tb_curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_curso` (
  `cd_curso` int NOT NULL,
  `nm_curso` varchar(45) DEFAULT NULL,
  `ds_curso` text,
  PRIMARY KEY (`cd_curso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_curso`
--

LOCK TABLES `tb_curso` WRITE;
/*!40000 ALTER TABLE `tb_curso` DISABLE KEYS */;
INSERT INTO `tb_curso` VALUES (771,'Informática Básica','Curso introdutório para uso de computadores, internet e pacote Office.'),(772,'Corte e Costura','Capacitação em técnicas de costura, confecção de roupas e pequenos reparos.'),(773,'Manicure e Pedicure','Curso voltado ao embelezamento e cuidados com as unhas.'),(774,'Atendente de Farmácia','Treinamento para atuar em drogarias e farmácias, com noções básicas de medicamentos.'),(775,'Eletricista Residencial','Formação técnica para instalação e manutenção elétrica em residências.'),(776,'Culinária Básica','Curso de preparação de alimentos, higiene e técnicas culinárias.'),(777,'Cuidador de Idosos','Capacitação para cuidar de pessoas idosas, com foco em higiene, alimentação e mobilidade.'),(778,'Auxiliar Administrativo','Curso com foco em rotinas de escritório, atendimento e organização de documentos.'),(779,'Barbeiro','Capacitação em cortes masculinos, barba e cuidados com cabelo.'),(780,'Design de Sobrancelhas','Curso com técnicas para modelagem de sobrancelhas e aplicação de henna.'),(781,'Inglês Básico','Curso introdutório de língua inglesa com foco em conversação e vocabulário cotidiano.'),(782,'Empreendedorismo','Noções de gestão, finanças e marketing para iniciar um pequeno negócio.'),(783,'Maquiagem Profissional','Técnicas de maquiagem social e artística para atuação profissional.'),(784,'Programação Web','Curso introdutório de desenvolvimento de sites com HTML, CSS e JavaScript.'),(785,'Reforço Escolar','Aulas de reforço em matemática, português e ciências para jovens e adultos.'),(786,'Fotografia com Celular','Técnicas básicas de fotografia utilizando smartphones e edição de imagens.'),(787,'Pintura em Tecido','Curso artístico e terapêutico de pintura em tecido para fins pessoais ou comerciais.'),(788,'Educação Financeira','Noções básicas de planejamento financeiro, economia doméstica e consumo consciente.'),(789,'Panificação','Curso de produção de pães, bolos e massas para venda ou consumo próprio.'),(790,'Atendente de Loja','Capacitação em atendimento ao cliente, organização de estoque e vendas.');
/*!40000 ALTER TABLE `tb_curso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_dependente`
--

DROP TABLE IF EXISTS `tb_dependente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_dependente` (
  `cd_dependente` int NOT NULL,
  `nm_dependente` varchar(100) DEFAULT NULL,
  `dt_nascimento` date DEFAULT NULL,
  `nm_profissao` varchar(45) DEFAULT NULL,
  `cd_tipo` int DEFAULT NULL,
  `cd_beneficiario` int DEFAULT NULL,
  PRIMARY KEY (`cd_dependente`),
  KEY `fk_dependente_beneficiario` (`cd_beneficiario`),
  KEY `fk_dependente_tipo` (`cd_tipo`),
  CONSTRAINT `fk_dependente_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_dependente_tipo` FOREIGN KEY (`cd_tipo`) REFERENCES `tipo_dependente` (`cd_tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_dependente`
--

LOCK TABLES `tb_dependente` WRITE;
/*!40000 ALTER TABLE `tb_dependente` DISABLE KEYS */;
INSERT INTO `tb_dependente` VALUES (1191,'Lucas Martins','2010-04-12','Estudante',1181,601),(1192,'Amanda Rocha','2012-09-23','Estudante',1181,602),(1193,'Bruno Ferreira','1985-01-14','Padeiro',1182,603),(1194,'Gabriela Lima','2008-11-03','Estudante',1183,604),(1195,'Renato Alves','1997-06-30','Ajudante Geral',1184,605),(1196,'Beatriz Nunes','2015-03-05','Estudante',1181,606),(1197,'Thiago Gomes','2000-08-22','Repositor',1183,607),(1198,'Carolina Barros','1993-12-11','Babá',1182,608),(1199,'Henrique Faria','2016-07-19','Estudante',1181,609),(1200,'Juliana Castro','1970-05-17','Aposentada',1187,610),(1201,'Marcelo Pinto','2011-02-01','Estudante',1181,611),(1202,'Larissa Mendes','1982-09-08','Doméstica',1182,612),(1203,'Eduardo Sales','1999-07-21','Ajudante de Pedreiro',1184,613),(1204,'Nathalia Duarte','2014-11-15','Estudante',1181,614),(1205,'Felipe Carvalho','2007-03-10','Estudante',1181,615),(1206,'Patrícia Souza','1996-06-25','Cabeleireira',1182,616),(1207,'Rafael Matos','2013-05-02','Estudante',1181,617),(1208,'Camila Teixeira','1980-10-29','Autônoma',1182,618),(1209,'Vinícius Braga','2009-01-09','Estudante',1181,619),(1210,'Sueli Andrade','1965-04-18','Aposentada',1187,620),(1211,'João Pedro Silveira','2012-06-03','Estudante',1181,621),(1212,'Marina Lopes','1994-03-27','Costureira',1182,622),(1213,'Ricardo Queiroz','2006-12-22','Estudante',1181,623),(1214,'Tatiane Ribeiro','1990-09-09','Atendente',1182,624),(1215,'Luan Fagundes','2013-08-11','Estudante',1181,625),(1216,'Fernanda Moraes','1988-01-30','Manicure',1182,626),(1217,'Júlio Almeida','2005-11-16','Estudante',1181,627),(1218,'Elaine Dias','1975-07-12','Aposentada',1187,628),(1219,'Murilo Antunes','2010-02-25','Estudante',1181,629),(1220,'Letícia Corrêa','1998-06-20','Estagiária',1183,630),(1221,'Otávio Fernandes','2001-04-14','Jovem Aprendiz',1181,631),(1222,'Vera Lucia','1978-10-01','Do lar',1182,632),(1223,'Yuri Batista','2014-09-03','Estudante',1181,633),(1224,'Kelly Miranda','1983-05-18','Autônoma',1182,634),(1225,'Samuel Cunha','2008-03-26','Estudante',1181,635),(1226,'Cristiane Duarte','1969-12-05','Aposentada',1187,636),(1227,'Ítalo Souza','2011-07-08','Estudante',1181,637),(1228,'Lívia Tavares','1992-01-19','Recepcionista',1182,638),(1229,'Caio Oliveira','2007-09-07','Estudante',1181,639),(1230,'Rosana Bezerra','1985-11-11','Cozinheira',1182,640),(1231,'Luana Freitas','2013-05-27','Estudante',1181,641),(1232,'Gustavo Reis','1995-04-10','Vendedor',1182,642),(1233,'Nicole Duarte','2009-12-13','Estudante',1181,643),(1234,'Alexandro Vieira','1986-08-05','Pintor',1182,644),(1235,'Isabelle Martins','2015-02-17','Estudante',1181,645),(1236,'Danilo Pires','1990-03-29','Motorista',1183,646),(1237,'Tatiane Silva','2003-10-08','Estudante',1181,647),(1238,'Roberta Moura','1973-06-01','Do lar',1182,648),(1239,'Eduarda Rios','2011-01-23','Estudante',1181,649),(1240,'Fernando Lopes','1996-09-19','Servente',1184,650),(1241,'Luciana Rocha','2006-11-04','Estudante',1181,651),(1242,'Marcos Tavares','1984-12-28','Montador',1182,652),(1243,'Juliane Campos','2010-03-16','Estudante',1181,653),(1244,'Paulo Henrique','1977-07-09','Aposentado',1187,654),(1245,'Brenda Oliveira','2004-06-21','Estudante',1181,655),(1246,'Tatiana Ferreira','1981-08-25','Cozinheira',1182,656),(1247,'Íris Castro','2013-02-14','Estudante',1181,657),(1248,'Diego Martins','1991-01-06','Eletricista',1183,658),(1249,'Helena Nogueira','2005-04-30','Estudante',1181,659),(1250,'Sérgio Andrade','1987-10-12','Segurança',1182,660),(1251,'Marlon Ferreira','2008-09-14','Estudante',1181,661),(1252,'Viviane Lima','1989-03-10','Auxiliar de Limpeza',1182,662),(1253,'Daniel Moraes','2012-12-02','Estudante',1181,663),(1254,'Sara Carvalho','1993-06-19','Empregada Doméstica',1182,664),(1255,'Otávio Reis','2011-04-25','Estudante',1181,665),(1256,'Elaine Castro','1985-11-01','Auxiliar de Cozinha',1182,666),(1257,'Cauã Souza','2009-05-22','Estudante',1181,667),(1258,'Rogério Martins','1971-07-15','Aposentado',1187,668),(1259,'Melissa Figueiredo','2013-08-09','Estudante',1181,669),(1260,'Julio Ribeiro','1990-02-26','Auxiliar Administrativo',1182,670),(1261,'Lorena Braga','2010-10-03','Estudante',1181,671),(1262,'Renan Vasconcelos','1986-01-17','Operador de Caixa',1182,672),(1263,'Talita Amaral','2006-11-22','Estudante',1181,673),(1264,'Valéria Mendes','1979-09-08','Do lar',1182,674),(1265,'Enzo Ferreira','2015-06-18','Estudante',1181,675),(1266,'Rafaela Neves','1982-12-14','Costureira',1182,676),(1267,'Danilo Maciel','2014-03-29','Estudante',1181,677),(1268,'Patrícia Gomes','1994-08-16','Operadora de Telemarketing',1182,678),(1269,'Tiago Ramos','2007-01-10','Estudante',1181,679),(1270,'Graziella Dantas','1974-04-20','Aposentada',1187,680),(1271,'Lucas Freire','2011-07-15','Estudante',1181,681),(1272,'Marisa Antunes','1998-09-13','Empregada Doméstica',1182,682),(1273,'Felipe Correia','2009-05-04','Estudante',1181,683),(1274,'Adriana Silveira','1992-03-11','Atendente',1182,684),(1275,'Mateus Azevedo','2008-12-21','Estudante',1181,685),(1276,'Isadora Nogueira','1987-10-06','Cozinheira',1182,686),(1277,'Giovana Ramos','2004-02-14','Estudante',1181,687),(1278,'Carlos Vilela','1976-01-28','Autônomo',1182,688),(1279,'Yasmin Fernandes','2010-08-12','Estudante',1181,689),(1280,'Luciano Peixoto','1991-05-30','Eletricista',1182,690),(1281,'Larissa Carvalho','2013-11-17','Estudante',1181,691),(1282,'Douglas Freitas','1990-06-03','Ajudante Geral',1182,692),(1283,'Letícia Araújo','2005-09-25','Estudante',1181,693),(1284,'Camila Santos','1975-10-10','Do lar',1182,694),(1285,'Eduardo Moraes','2007-01-01','Estudante',1181,695),(1286,'Bianca Moreira','1996-07-20','Manicure',1182,696),(1287,'Guilherme Rocha','2009-12-29','Estudante',1181,697),(1288,'Fernanda Vasques','1983-03-22','Servente',1182,698),(1289,'Marcelo Nunes','2011-10-14','Estudante',1181,699),(1290,'Evelyn Cardoso','1993-08-24','Auxiliar de Escritório',1182,700),(1291,'Lígia Andrade','2006-06-05','Estudante',1181,701),(1292,'Jefferson Lira','1988-01-27','Auxiliar de Produção',1182,702),(1293,'Tainá Martins','2012-04-16','Estudante',1181,703),(1294,'Silvana Gonçalves','1995-11-06','Doméstica',1182,704),(1295,'Rogério Dias','2008-09-13','Estudante',1181,705),(1296,'Ana Júlia Batista','1972-12-03','Aposentada',1187,706),(1297,'Bruno Oliveira','2010-03-21','Estudante',1181,707),(1298,'Vitória Teixeira','1997-05-07','Secretária',1182,708),(1299,'Davi Moreira','2014-09-28','Estudante',1181,709),(1300,'Cristina Macedo','1980-02-08','Do lar',1182,710),(1301,'Murilo Souza','2005-07-03','Estudante',1181,711),(1302,'Robson Santos','1992-10-31','Frentista',1182,712),(1303,'Michele Duarte','2006-01-16','Estudante',1181,713),(1304,'Nayara Pinheiro','1986-06-20','Auxiliar de Serviços Gerais',1182,714),(1305,'Éder Tavares','2009-11-27','Estudante',1181,715),(1306,'Cristiane Dias','1978-04-01','Aposentada',1187,716),(1307,'Vinícius Castro','2012-02-22','Estudante',1181,717),(1308,'Alana Freitas','1990-07-15','Cozinheira',1182,718),(1309,'Thiago Barbosa','2013-03-18','Estudante',1181,719),(1310,'Lúcia Ferreira','1984-09-02','Manicure',1182,720),(1311,'Clara Pires','2011-06-24','Estudante',1181,721),(1312,'Sandro Queiroz','1999-01-04','Entregador',1182,722),(1313,'Luan Santana','2007-12-12','Estudante',1181,723),(1314,'Amanda Lemos','1985-08-30','Costureira',1182,724),(1315,'Rodrigo Goulart','2008-01-26','Estudante',1181,725),(1316,'Juliana Dias','1970-03-14','Aposentada',1187,726),(1317,'Daniele Souza','2009-05-20','Estudante',1181,727),(1318,'Antônio Bezerra','1982-07-11','Auxiliar de Almoxarifado',1182,728),(1319,'Karla Mendes','2010-10-22','Estudante',1181,729),(1320,'Paulo Lima','1991-02-15','Vigilante',1182,730),(1321,'Renata Oliveira','2014-12-17','Estudante',1181,731),(1322,'César Fagundes','1989-09-30','Motoboy',1182,732),(1323,'Aline Garcia','2013-08-06','Estudante',1181,733),(1324,'Bruno Queiroz','1993-06-28','Pedreiro',1182,734),(1325,'Mayara Silva','2007-11-14','Estudante',1181,735),(1326,'Rosemery Lima','1983-01-18','Autônoma',1182,736),(1327,'Leonardo Ramos','2010-05-25','Estudante',1181,737),(1328,'Kátia Barbosa','1974-02-10','Aposentada',1187,738),(1329,'Luiz Felipe Dias','2006-06-13','Estudante',1181,739),(1330,'Bianca Souza','1995-09-21','Recepcionista',1182,740),(1331,'Hugo Nascimento','2008-03-08','Estudante',1181,741),(1332,'Vanessa Teles','1990-10-26','Empregada Doméstica',1182,742),(1333,'Renan Teixeira','2004-07-29','Estudante',1181,743),(1334,'Solange Lima','1981-12-01','Do lar',1182,744),(1335,'Yuri Lopes','2009-09-11','Estudante',1181,745),(1336,'Tatiane Vieira','1976-05-03','Aposentada',1187,746),(1337,'Camilo Santos','2010-01-20','Estudante',1181,747),(1338,'Eliane Ribeiro','1988-04-27','Babá',1182,748),(1339,'Rodrigo Costa','2007-02-06','Estudante',1181,749),(1340,'Letícia Fonseca','1999-03-12','Auxiliar de Serviços Gerais',1182,750);
/*!40000 ALTER TABLE `tb_dependente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_genero`
--

DROP TABLE IF EXISTS `tb_genero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_genero` (
  `cd_genero` int NOT NULL,
  `nm_genero` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_genero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_genero`
--

LOCK TABLES `tb_genero` WRITE;
/*!40000 ALTER TABLE `tb_genero` DISABLE KEYS */;
INSERT INTO `tb_genero` VALUES (1001,'Homem'),(1002,'Mulher');
/*!40000 ALTER TABLE `tb_genero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_triagem`
--

DROP TABLE IF EXISTS `tb_triagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_triagem` (
  `cd_triagem` int NOT NULL,
  `dt_triagem` date DEFAULT NULL,
  `ds_vulnerabilidade` text,
  `ic_vulnerabilidade` char(2) DEFAULT NULL,
  `cd_beneficiario` int DEFAULT NULL,
  `cd_vulnerabilidade` int DEFAULT NULL,
  PRIMARY KEY (`cd_triagem`),
  KEY `fk_triagem_beneficiario` (`cd_beneficiario`),
  KEY `fk_triagem_vulnerabilidade` (`cd_vulnerabilidade`),
  CONSTRAINT `fk_triagem_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_triagem_vulnerabilidade` FOREIGN KEY (`cd_vulnerabilidade`) REFERENCES `tb_vulnerabilidade` (`cd_vulnerabilidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_triagem`
--

LOCK TABLES `tb_triagem` WRITE;
/*!40000 ALTER TABLE `tb_triagem` DISABLE KEYS */;
INSERT INTO `tb_triagem` VALUES (1033,'2022-03-25','Situação relatada referente à acesso à moradia.','S',603,1025),(1034,'2022-04-18','Situação relatada referente à educação.','S',604,1020),(1035,'2022-05-01','Situação relatada referente à violência doméstica.','S',605,1012),(1036,'2022-05-29','Situação relatada referente à saúde.','N',606,1026),(1037,'2022-06-17','Situação relatada referente à dependência na família.','S',607,1014),(1038,'2022-07-03','Situação relatada referente à discriminação.','N',608,1028),(1039,'2022-07-20','Situação relatada referente à condição econômica.','S',609,1010),(1040,'2022-08-12','Situação relatada referente à saúde.','S',610,1015),(1041,'2022-08-30','Situação relatada referente à acesso à moradia.','N',611,1025),(1042,'2022-09-18','Situação relatada referente à educação.','S',612,1020),(1043,'2022-10-07','Situação relatada referente à saúde.','S',613,1026),(1044,'2022-10-23','Situação relatada referente à dependência na família.','S',614,1014),(1045,'2022-11-15','Situação relatada referente à violência doméstica.','S',615,1012),(1046,'2022-12-01','Situação relatada referente à condição econômica.','N',616,1011),(1047,'2022-12-21','Situação relatada referente à educação.','S',617,1020),(1048,'2023-01-10','Situação relatada referente à saúde.','S',618,1026),(1049,'2023-01-29','Situação relatada referente à acesso à moradia.','S',619,1013),(1050,'2023-02-16','Situação relatada referente à discriminação.','N',620,1028),(1051,'2023-03-05','Situação relatada referente à saúde.','S',621,1026),(1052,'2023-03-19','Situação relatada referente à educação.','N',622,1020),(1053,'2023-04-04','Situação relatada referente à violência doméstica.','S',623,1012),(1054,'2023-04-17','Situação relatada referente à dependência na família.','S',624,1014),(1055,'2023-05-02','Situação relatada referente à discriminação.','N',625,1029),(1056,'2023-05-16','Situação relatada referente à condição econômica.','S',626,1010),(1057,'2023-05-31','Situação relatada referente à acesso à moradia.','S',627,1025),(1058,'2023-06-12','Situação relatada referente à saúde.','N',628,1026),(1059,'2023-06-26','Situação relatada referente à violência doméstica.','S',629,1012),(1060,'2023-07-10','Situação relatada referente à educação.','S',630,1020),(1061,'2023-07-23','Situação relatada referente à condição econômica.','S',631,1011),(1062,'2023-08-06','Situação relatada referente à dependência na família.','N',632,1014),(1063,'2023-08-20','Situação relatada referente à saúde.','S',633,1015),(1064,'2023-09-03','Situação relatada referente à discriminação.','S',634,1028),(1065,'2023-09-17','Situação relatada referente à acesso à moradia.','S',635,1025),(1066,'2023-10-01','Situação relatada referente à violência doméstica.','S',636,1012),(1067,'2023-10-15','Situação relatada referente à saúde.','N',637,1026),(1068,'2023-10-29','Situação relatada referente à educação.','S',638,1020),(1069,'2023-11-12','Situação relatada referente à dependência na família.','S',639,1014),(1070,'2023-11-26','Situação relatada referente à condição econômica.','S',640,1011),(1071,'2023-12-10','Situação relatada referente à discriminação.','S',641,1029),(1072,'2023-12-24','Situação relatada referente à acesso à moradia.','S',642,1025),(1073,'2024-01-07','Situação relatada referente à saúde.','N',643,1026),(1074,'2024-01-21','Situação relatada referente à violência doméstica.','S',644,1012),(1075,'2024-02-04','Situação relatada referente à educação.','S',645,1020),(1076,'2024-02-18','Situação relatada referente à saúde.','S',646,1026),(1077,'2024-03-03','Situação relatada referente à acesso à moradia.','N',647,1025),(1078,'2024-03-17','Situação relatada referente à discriminação.','S',648,1028),(1079,'2024-03-31','Situação relatada referente à dependência na família.','S',649,1014),(1080,'2024-04-14','Situação relatada referente à violência doméstica.','S',650,1012),(1081,'2024-04-28','Situação relatada referente à educação.','S',651,1020),(1082,'2024-05-12','Situação relatada referente à saúde.','N',652,1026),(1083,'2024-05-26','Situação relatada referente à discriminação.','S',653,1028),(1084,'2024-06-09','Situação relatada referente à acesso à moradia.','S',654,1025),(1085,'2024-06-23','Situação relatada referente à dependência na família.','S',655,1014),(1086,'2024-07-07','Situação relatada referente à condição econômica.','S',656,1010),(1087,'2024-07-21','Situação relatada referente à saúde.','N',657,1026),(1088,'2024-08-04','Situação relatada referente à violência doméstica.','S',658,1012),(1089,'2024-08-18','Situação relatada referente à discriminação.','S',659,1029),(1090,'2024-09-01','Situação relatada referente à educação.','S',660,1020),(1091,'2024-09-15','Situação relatada referente à saúde.','N',661,1026),(1092,'2024-09-29','Situação relatada referente à dependência na família.','S',662,1014),(1093,'2024-10-13','Situação relatada referente à acesso à moradia.','S',663,1025),(1094,'2024-10-27','Situação relatada referente à condição econômica.','S',664,1011),(1095,'2024-11-10','Situação relatada referente à saúde.','S',665,1015),(1096,'2024-11-24','Situação relatada referente à educação.','S',666,1020),(1097,'2024-12-08','Situação relatada referente à violência doméstica.','S',667,1012),(1098,'2024-12-22','Situação relatada referente à discriminação.','S',668,1028),(1099,'2025-01-05','Situação relatada referente à dependência na família.','S',669,1014),(1100,'2025-01-19','Situação relatada referente à saúde.','S',670,1026),(1101,'2025-02-02','Situação relatada referente à educação.','S',671,1020),(1102,'2025-02-16','Situação relatada referente à discriminação.','N',672,1029),(1103,'2025-03-02','Situação relatada referente à dependência na família.','S',673,1014),(1104,'2025-03-16','Situação relatada referente à acesso à moradia.','S',674,1025),(1105,'2025-03-30','Situação relatada referente à violência doméstica.','S',675,1012),(1106,'2025-04-13','Situação relatada referente à condição econômica.','S',676,1011),(1107,'2025-04-27','Situação relatada referente à saúde.','N',677,1026),(1108,'2025-05-11','Situação relatada referente à educação.','S',678,1020),(1109,'2025-05-25','Situação relatada referente à discriminação.','S',679,1028),(1110,'2025-06-08','Situação relatada referente à dependência na família.','S',680,1014),(1111,'2025-06-22','Situação relatada referente à acesso à moradia.','S',681,1025),(1112,'2025-07-06','Situação relatada referente à saúde.','S',682,1015),(1113,'2025-07-20','Situação relatada referente à educação.','N',683,1020),(1114,'2025-08-03','Situação relatada referente à violência doméstica.','S',684,1012),(1115,'2025-08-17','Situação relatada referente à discriminação.','S',685,1029),(1116,'2025-08-31','Situação relatada referente à dependência na família.','S',686,1014),(1117,'2025-09-14','Situação relatada referente à acesso à moradia.','S',687,1025),(1118,'2025-09-28','Situação relatada referente à condição econômica.','S',688,1010),(1119,'2025-10-12','Situação relatada referente à saúde.','S',689,1026),(1120,'2025-10-26','Situação relatada referente à violência doméstica.','S',690,1012),(1121,'2025-11-09','Situação relatada referente à educação.','S',691,1020),(1122,'2025-11-23','Situação relatada referente à discriminação.','S',692,1028),(1123,'2025-12-07','Situação relatada referente à dependência na família.','S',693,1014),(1124,'2025-12-21','Situação relatada referente à acesso à moradia.','S',694,1025),(1125,'2026-01-04','Situação relatada referente à saúde.','N',695,1026),(1126,'2026-01-18','Situação relatada referente à violência doméstica.','S',696,1012),(1127,'2026-02-01','Situação relatada referente à educação.','S',697,1020),(1128,'2026-02-15','Situação relatada referente à discriminação.','S',698,1028),(1129,'2026-02-26','Situação relatada referente à dependência na família.','S',699,1014),(1130,'2026-03-14','Situação relatada referente à condição econômica.','S',700,1011),(1131,'2026-03-28','Situação relatada referente à acesso à moradia.','S',701,1025),(1132,'2026-04-11','Situação relatada referente à saúde.','S',702,1026),(1133,'2026-04-25','Situação relatada referente à violência doméstica.','S',703,1012),(1134,'2026-05-09','Situação relatada referente à educação.','S',704,1020),(1135,'2026-05-23','Situação relatada referente à discriminação.','S',705,1028),(1136,'2026-06-06','Situação relatada referente à dependência na família.','S',706,1014),(1137,'2026-06-20','Situação relatada referente à acesso à moradia.','S',707,1025),(1138,'2026-07-04','Situação relatada referente à saúde.','N',708,1026),(1139,'2026-07-18','Situação relatada referente à violência doméstica.','S',709,1012),(1140,'2026-08-01','Situação relatada referente à educação.','S',710,1020),(1141,'2026-08-15','Situação relatada referente à discriminação.','S',711,1028),(1142,'2026-08-29','Situação relatada referente à dependência na família.','S',712,1014),(1143,'2026-09-12','Situação relatada referente à acesso à moradia.','S',713,1025),(1144,'2026-09-26','Situação relatada referente à saúde.','S',714,1015),(1145,'2026-10-10','Situação relatada referente à violência doméstica.','S',715,1012),(1146,'2026-10-24','Situação relatada referente à educação.','S',716,1020),(1147,'2026-11-07','Situação relatada referente à discriminação.','S',717,1029),(1148,'2026-11-21','Situação relatada referente à dependência na família.','S',718,1014),(1149,'2026-12-05','Situação relatada referente à acesso à moradia.','S',719,1025),(1150,'2026-12-19','Situação relatada referente à saúde.','S',720,1026),(1151,'2027-01-02','Situação relatada referente à educação.','S',721,1020),(1152,'2027-01-16','Situação relatada referente à discriminação.','S',722,1029),(1153,'2027-01-30','Situação relatada referente à dependência na família.','S',723,1014),(1154,'2027-02-13','Situação relatada referente à acesso à moradia.','S',724,1025),(1155,'2027-02-27','Situação relatada referente à saúde.','S',725,1026),(1156,'2027-03-13','Situação relatada referente à violência doméstica.','S',726,1012),(1157,'2027-03-27','Situação relatada referente à educação.','S',727,1020),(1158,'2027-04-10','Situação relatada referente à discriminação.','S',728,1028),(1159,'2027-04-24','Situação relatada referente à dependência na família.','S',729,1014),(1160,'2027-05-08','Situação relatada referente à acesso à moradia.','S',730,1025),(1161,'2027-05-22','Situação relatada referente à saúde.','N',731,1015),(1162,'2027-06-05','Situação relatada referente à violência doméstica.','S',732,1012),(1163,'2027-06-19','Situação relatada referente à educação.','S',733,1020),(1164,'2027-07-03','Situação relatada referente à discriminação.','S',734,1029),(1165,'2027-07-17','Situação relatada referente à dependência na família.','S',735,1014),(1166,'2027-07-31','Situação relatada referente à acesso à moradia.','S',736,1025),(1167,'2027-08-14','Situação relatada referente à condição econômica.','S',737,1011),(1168,'2027-08-28','Situação relatada referente à saúde.','S',738,1026),(1169,'2027-09-11','Situação relatada referente à violência doméstica.','S',739,1012),(1170,'2027-09-25','Situação relatada referente à educação.','S',740,1020),(1171,'2027-10-09','Situação relatada referente à discriminação.','S',741,1028),(1172,'2027-10-23','Situação relatada referente à dependência na família.','S',742,1014),(1173,'2027-11-06','Situação relatada referente à acesso à moradia.','S',743,1025),(1174,'2027-11-20','Situação relatada referente à saúde.','S',744,1026),(1175,'2027-12-04','Situação relatada referente à violência doméstica.','S',745,1012),(1176,'2027-12-18','Situação relatada referente à educação.','S',746,1020),(1177,'2028-01-01','Situação relatada referente à discriminação.','S',747,1029),(1178,'2028-01-15','Situação relatada referente à dependência na família.','S',748,1014),(1179,'2028-01-29','Situação relatada referente à acesso à moradia.','S',749,1025),(1180,'2028-02-12','Situação relatada referente à saúde.','S',750,1026);
/*!40000 ALTER TABLE `tb_triagem` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trdelete_triagem` BEFORE DELETE ON `tb_triagem` FOR EACH ROW begin
    insert into log_erros (cd_erro, desc_erro, nm_username)
    values (
        unix_timestamp(), 
        concat('Tentativa de exclusão de Triagem da data: ', old.dt_triagem, ' Referente a vulnerabilidade: ', old.ds_vulnerabilidade),
        user()
    );

    -- Em vez de SIGNAL, podemos forçar uma violação
    set @msg = 'Exclusão de triagens não permitida!';
    insert into log_erros (cd_erro, desc_erro, nm_username)
    VALUES (
        unix_timestamp() + 1,
        @msg,
        user()
    );
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tb_uf`
--

DROP TABLE IF EXISTS `tb_uf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_uf` (
  `sg_uf` char(2) NOT NULL,
  `nm_uf` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`sg_uf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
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
-- Table structure for table `tb_vulnerabilidade`
--

DROP TABLE IF EXISTS `tb_vulnerabilidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_vulnerabilidade` (
  `cd_vulnerabilidade` int NOT NULL,
  `nm_vulnerabilidade` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_vulnerabilidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_vulnerabilidade`
--

LOCK TABLES `tb_vulnerabilidade` WRITE;
/*!40000 ALTER TABLE `tb_vulnerabilidade` DISABLE KEYS */;
INSERT INTO `tb_vulnerabilidade` VALUES (1010,'Desemprego'),(1011,'Baixa renda'),(1012,'Violência doméstica'),(1013,'Falta de moradia'),(1014,'Dependência química na família'),(1015,'Pessoa com deficiência'),(1016,'Pessoa idosa sem rede de apoio'),(1017,'Mãe solo'),(1018,'Fome ou insegurança alimentar'),(1019,'Vítima de abuso ou exploração'),(1020,'Analfabetismo ou baixa escolaridade'),(1021,'Trabalho infantil'),(1022,'Criança ou adolescente em risco social'),(1023,'Migrante ou refugiado'),(1024,'Reinserção pós-cárcere'),(1025,'Situação de rua'),(1026,'Doença crônica sem assistência'),(1027,'Violência urbana ou comunitária'),(1028,'Discriminação racial ou de gênero'),(1029,'Dificuldade de acesso à saúde'),(1030,'Dificuldade de acesso à educação');
/*!40000 ALTER TABLE `tb_vulnerabilidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_dependente`
--

DROP TABLE IF EXISTS `tipo_dependente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_dependente` (
  `cd_tipo` int NOT NULL,
  `nm_tipo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cd_tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_dependente`
--

LOCK TABLES `tipo_dependente` WRITE;
/*!40000 ALTER TABLE `tipo_dependente` DISABLE KEYS */;
INSERT INTO `tipo_dependente` VALUES (1181,'Filho(a)'),(1182,'Cônjuge'),(1183,'Enteado(a)'),(1184,'Irmão(ã)'),(1185,'Sobrinho(a)'),(1186,'Neto(a)'),(1187,'Avô/Avó'),(1188,'Outro Parente'),(1189,'Pessoa sob Tutela'),(1190,'Companheiro(a) não legalizado');
/*!40000 ALTER TABLE `tipo_dependente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_bairros_vulneraveis`
--

DROP TABLE IF EXISTS `vw_bairros_vulneraveis`;
/*!50001 DROP VIEW IF EXISTS `vw_bairros_vulneraveis`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_bairros_vulneraveis` AS SELECT 
 1 AS `nm_bairro`,
 1 AS `nm_cidade`,
 1 AS `sg_uf`,
 1 AS `nm_uf`,
 1 AS `Quantidade de Beneficiários`,
 1 AS `Ìndice de Vulnerabilidade`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_beneficiario_detalhados`
--

DROP TABLE IF EXISTS `vw_beneficiario_detalhados`;
/*!50001 DROP VIEW IF EXISTS `vw_beneficiario_detalhados`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_beneficiario_detalhados` AS SELECT 
 1 AS `cd_beneficiario`,
 1 AS `nm_beneficiario`,
 1 AS `dt_nascimento`,
 1 AS `nm_profissao`,
 1 AS `ic_trabalho`,
 1 AS `nm_estado`,
 1 AS `nm_genero`,
 1 AS `nm_bairro`,
 1 AS `nm_cidade`,
 1 AS `nm_uf`,
 1 AS `Nome do Curso`,
 1 AS `Descrição do curso`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwbeneficio`
--

DROP TABLE IF EXISTS `vwbeneficio`;
/*!50001 DROP VIEW IF EXISTS `vwbeneficio`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwbeneficio` AS SELECT 
 1 AS `Código_Beneficiario`,
 1 AS `Beneficiario`,
 1 AS `CPF_Beneficiario`,
 1 AS `Telefone`,
 1 AS `Email`,
 1 AS `Beneficio`,
 1 AS `Data_Ínicio_Benefício`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwcestabasica`
--

DROP TABLE IF EXISTS `vwcestabasica`;
/*!50001 DROP VIEW IF EXISTS `vwcestabasica`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwcestabasica` AS SELECT 
 1 AS `Código_Beneficiario`,
 1 AS `Beneficiario`,
 1 AS `CPF_Beneficiario`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwcurso`
--

DROP TABLE IF EXISTS `vwcurso`;
/*!50001 DROP VIEW IF EXISTS `vwcurso`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwcurso` AS SELECT 
 1 AS `Código_Beneficiário`,
 1 AS `Nome`,
 1 AS `Gênero`,
 1 AS `Ano_Início_Curso`,
 1 AS `Mês_Início_Curso`,
 1 AS `Nome_Curso`,
 1 AS `Descrição_Curso`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwqtd_dependentes`
--

DROP TABLE IF EXISTS `vwqtd_dependentes`;
/*!50001 DROP VIEW IF EXISTS `vwqtd_dependentes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwqtd_dependentes` AS SELECT 
 1 AS `Código_Beneficiário`,
 1 AS `Beneficiário`,
 1 AS `CPF`,
 1 AS `Bairro`,
 1 AS `QTD_Dependentes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwtriagem2024`
--

DROP TABLE IF EXISTS `vwtriagem2024`;
/*!50001 DROP VIEW IF EXISTS `vwtriagem2024`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwtriagem2024` AS SELECT 
 1 AS `Código_Beneficiario`,
 1 AS `Beneficiario`,
 1 AS `CPF_Beneficiario`,
 1 AS `Data_Nascimento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vwvulnerabilidade`
--

DROP TABLE IF EXISTS `vwvulnerabilidade`;
/*!50001 DROP VIEW IF EXISTS `vwvulnerabilidade`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vwvulnerabilidade` AS SELECT 
 1 AS `Código_Beneficiario`,
 1 AS `Beneficiario`,
 1 AS `CPF_Beneficiario`,
 1 AS `Gênero`,
 1 AS `Vulnerabilidade`,
 1 AS `Descrição_Vulnerabilidade`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'db_ong'
--

--
-- Dumping routines for database 'db_ong'
--
/*!50003 DROP PROCEDURE IF EXISTS `spBenecomdep` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spBenecomdep`(in nm_benel varchar(100))
begin
	select b.nm_beneficiario,
    (select count(*)
		from tb_dependente as d
        where d.cd_beneficiario = b.cd_beneficiario) as qntdedependentes
		from tb_beneficiario as b
        where b.nm_beneficiario = nm_benel;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spBeneficiarios_Cidade` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spBeneficiarios_Cidade`(in cidade varchar(50))
begin
    select b.nm_beneficiario as 'Beneficiário', b.cd_cpf as 'CPF Beneficiário', ba.nm_bairro as 'Bairro', c.nm_cidade as 'Cidade', u.nm_uf as 'Estado'
    from tb_beneficiario as b
    join tb_bairro as ba on b.cd_bairro = ba.cd_bairro
    join tb_cidade as c on ba.cd_cidade = c.cd_cidade
    join tb_uf as u on c.sg_uf = u.sg_uf
    where c.nm_cidade = cidade;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spBeneficiarios_Estado_Civil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spBeneficiarios_Estado_Civil`(in estadocivil varchar(45))
begin
    select b.nm_beneficiario 'Beneficiário', b.cd_cpf 'CPF', ec.nm_estado as 'Estado'
    from tb_beneficiario as b
    join estado_civil as ec on b.cd_estado_civil = ec.cd_estado_civil
    where ec.nm_estado = estadocivil;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spBeneficios_Beneficiario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spBeneficios_Beneficiario`(in beneficiario int)
begin
    select b.nm_beneficiario as 'Beneficiário', be.nm_beneficio as 'Benefício', bb.dt_beneficio as 'Data_Início_Benefício'
    from tb_beneficiarioBE as bb
    join tb_beneficio as be on bb.cd_beneficio = be.cd_beneficio
    join tb_beneficiario as b on bb.cd_beneficiario = b.cd_beneficiario
    where b.cd_beneficiario = beneficiario;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spbeneporgenero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spbeneporgenero`(in nm_genero varchar(100))
begin
    select 
        c.nm_curso as curso, count(b.cd_beneficiario) as totalgenero,
          (
    select timestampdiff(year, b.dt_nascimento, curdate())
  ) as idade
        
    from tb_beneficiario b
    join tb_beneficiarioc as bc on b.cd_beneficiario = bc.cd_beneficiario
    inner join tb_curso c on bc.cd_curso = c.cd_curso
    inner join tb_genero g on b.cd_genero = g.cd_genero

    where g.nm_genero = nm_genero
    group by c.nm_curso, c.cd_curso, g.cd_genero, b.dt_nascimento
    order by totalgenero asc;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCadastrar_Beneficiario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCadastrar_Beneficiario`(in nome varchar(100), in cpf varchar(15), in idade int, in bairro int)
begin
    if idade >= 16 then
        insert into tb_beneficiario (nm_beneficiario, cd_cpf, idade, cd_bairro)
        values (nome, cpf, idade, bairro);
    else
        select 'Erro: Beneficiário deve ter pelo menos 16 anos.' as Mensagem;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCadastrar_Dependente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCadastrar_Dependente`(in idBeneficiario int, in nome varchar(100), in tipo int)
begin
    if exists (select 1 from tipo_dependente where cd_tipo = tipo) then
        insert into tb_dependente (cd_beneficiario, nm_dependente, cd_tipo)
        values (idBeneficiario, nome, tipo);
    else
        select 'Erro: Tipo de dependente inválido.' as Mensagem;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spConceder_Beneficio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spConceder_Beneficio`(in idBeneficiario int, in beneficio varchar(100))
begin
    if exists (select 1 from tb_triagem where cd_beneficiario = idBeneficiario) then
        insert into tb_beneficio (cd_beneficiario, ds_beneficio, dt_concessao)
        values (idBeneficiario, beneficio, current_date());
    else
        select 'Erro: Beneficiário não possui triagem registrada. Benefício não concedido.' as Mensagem;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCrudBeneficiario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCrudBeneficiario`(
    in p_acao char(1),
    in p_cd_beneficiario int,
    in p_nm_beneficiario varchar(45),
    in p_dt_nascimento date,
    in p_cd_rg varchar(11),
    in p_cd_cpf char(11),
    in p_nm_endereco varchar(80),
    in p_cd_cep char(8),
    in p_nm_complemento varchar(80),
    in p_qt_moradores varchar(45),
    in p_nm_profissao varchar(45),
    in p_ic_trabalho char(1),
    in p_cd_genero int,
    in p_cd_estado_civil int,
    in p_cd_bairro int
)
begin
    -- create
    if p_acao = 'c' then
        insert into tb_beneficiario (
            nm_beneficiario, dt_nascimento, cd_rg, cd_cpf, nm_endereco, cd_cep,
            nm_complemento, qt_moradores, nm_profissao, ic_trabalho,
            dt_primeiro_contato, cd_genero, cd_estado_civil, cd_bairro
        ) values (
            p_nm_beneficiario, p_dt_nascimento, p_cd_rg, p_cd_cpf, p_nm_endereco,
            p_cd_cep, p_nm_complemento, p_qt_moradores, p_nm_profissao,
            p_ic_trabalho, curdate(), p_cd_genero, p_cd_estado_civil, p_cd_bairro
        );
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_beneficiario is null then
            select * from tb_beneficiario;
        else
            select * from tb_beneficiario where cd_beneficiario = p_cd_beneficiario;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update tb_beneficiario
        set nm_beneficiario = p_nm_beneficiario,
            dt_nascimento = p_dt_nascimento,
            cd_rg = p_cd_rg,
            cd_cpf = p_cd_cpf,
            nm_endereco = p_nm_endereco,
            cd_cep = p_cd_cep,
            nm_complemento = p_nm_complemento,
            qt_moradores = p_qt_moradores,
            nm_profissao = p_nm_profissao,
            ic_trabalho = p_ic_trabalho,
            cd_genero = p_cd_genero,
            cd_estado_civil = p_cd_estado_civil,
            cd_bairro = p_cd_bairro
        where cd_beneficiario = p_cd_beneficiario;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from tb_beneficiario
        where cd_beneficiario = p_cd_beneficiario;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCrudBeneficiarioCurso` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCrudBeneficiarioCurso`(
    in p_acao char(1),
    in p_cd_beneficiario int,
    in p_cd_curso int,
    in p_nm_meses varchar(20),
    in p_aa_curso year
)
begin
    -- create
    if p_acao = 'c' then
        insert into beneficiario_curso (cd_beneficiario, cd_curso, nm_mes, aa_curso)
        values (p_cd_beneficiario, p_cd_curso, p_nm_meses, p_aa_curso);
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_beneficiario is null then
            select bc.cd_beneficiario, bc.cd_curso, bc.nm_mes, bc.aa_curso, c.nm_curso
            from beneficiario_curso as bc
            inner join tb_curso as c on bc.cd_curso = c.cd_curso;
        else
            select bc.cd_beneficiario, bc.cd_curso, bc.nm_mes, bc.aa_curso, c.nm_curso
            from beneficiario_curso as bc
            inner join tb_curso as c on bc.cd_curso = c.cd_curso
            where bc.cd_beneficiario = p_cd_beneficiario;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update beneficiario_curso
        set nm_mes = p_nm_meses,
            aa_curso = p_aa_curso
        where cd_beneficiario = p_cd_beneficiario
          and cd_curso = p_cd_curso;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from beneficiario_curso
        where cd_beneficiario = p_cd_beneficiario
          and cd_curso = p_cd_curso;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCrudContato` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCrudContato`(
    in p_acao char(1),
    in p_cd_contato int,
    in p_cd_telefone char(11),
    in p_nm_email varchar(100),
    in p_cd_beneficiario int
)
begin
    -- create
    if p_acao = 'c' then
        insert into tb_contato (cd_contato, cd_telefone, nm_email, cd_beneficiario)
        values (p_cd_contato, p_cd_telefone, p_nm_email, p_cd_beneficiario);
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_contato is null then
            select * from tb_contato;
        else
            select * from tb_contato where cd_contato = p_cd_contato;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update tb_contato
        set cd_telefone = p_cd_telefone,
            nm_email = p_nm_email,
            cd_beneficiario = p_cd_beneficiario
        where cd_contato = p_cd_contato;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from tb_contato
        where cd_contato = p_cd_contato;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCursos_Beneficiario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCursos_Beneficiario`(in beneficiario int)
begin
    select b.nm_beneficiario as 'Beneficiário', c.nm_curso as 'Curso', bc.nm_mes as 'Mês_Início_Curso', bc.aa_curso as 'Ano_Início_Curso'
    from tb_beneficiarioC as bc
    join tb_curso as c on bc.cd_curso = c.cd_curso
    join tb_beneficiario as b on bc.cd_beneficiario = b.cd_beneficiario
    where b.cd_beneficiario = beneficiario;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spIdadeperestado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spIdadeperestado`(in p_estado varchar(45))
begin
    select e.nm_estado,
           avg(timestampdiff(year, b.dt_nascimento, curdate())) as media_idade
    from tb_beneficiario b
    inner join estado_civil e on b.cd_estado_civil = e.cd_estado_civil
    where e.nm_estado = p_estado
    group by e.nm_estado;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spPessoasporbairro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spPessoasporbairro`(in nm_bairro varchar(100) )
begin
	select b.cd_bairro, b.nm_bairro,
		(select count(*)
			from tb_beneficiario as be
				where be.cd_bairro = b.cd_bairro
					and be.cd_beneficiario in(
						select cd_beneficiario from tb_vulnerabilidade)) as Pessoas
						from tb_bairro as b
							where b.nm_bairro = nm_bairro;								
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spRegistrar_Triagem` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spRegistrar_Triagem`(in idBeneficiario int, in ano int, in vulnerabilidade varchar(100))
begin
    if not exists (select 1 from tb_triagem where cd_beneficiario = idBeneficiario and ano_triagem = ano) then
        insert into tb_triagem (cd_beneficiario, ano_triagem, ds_vulnerabilidade)
        values (idBeneficiario, ano, vulnerabilidade);
    else
        select 'Erro: Já existe triagem registrada para este beneficiário neste ano.' as Mensagem;
    end if;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spRelatorio_Vulnerabilidade_Bairro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spRelatorio_Vulnerabilidade_Bairro`()
begin
    select ba.nm_bairro as Bairro, count(distinct b.cd_beneficiario) as Qtd_Beneficiarios
    from tb_beneficiario b
    join tb_bairro ba on b.cd_bairro = ba.cd_bairro
    join tb_triagem t on b.cd_beneficiario = t.cd_beneficiario
    group by ba.nm_bairro
    order by Qtd_Beneficiarios desc;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spTriagem_Vulnerabilidade` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spTriagem_Vulnerabilidade`(in vulnerabilidade varchar(45))
begin
    select b.nm_beneficiario as 'Beneficiário', t.dt_triagem as 'Data_Triagem', v.nm_vulnerabilidade as 'Vulnerabilidade', t.ds_vulnerabilidade as 'Descrição_Vulnerabilidade'
    from tb_triagem as t
    join tb_vulnerabilidade as v on t.cd_vulnerabilidade = v.cd_vulnerabilidade
    join tb_beneficiario as b on t.cd_beneficiario = b.cd_beneficiario
    where v.nm_vulnerabilidade = vulnerabilidade;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_bairros_vulneraveis`
--

/*!50001 DROP VIEW IF EXISTS `vw_bairros_vulneraveis`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_bairros_vulneraveis` AS select `br`.`nm_bairro` AS `nm_bairro`,`cid`.`nm_cidade` AS `nm_cidade`,`u`.`sg_uf` AS `sg_uf`,`u`.`nm_uf` AS `nm_uf`,(select count(0) from `tb_beneficiario` `bc` where (`bc`.`cd_bairro` = `br`.`cd_bairro`)) AS `Quantidade de Beneficiários`,(select count(0) from ((`tb_vulnerabilidade` `vr` join `tb_triagem` `tr` on((`tr`.`cd_vulnerabilidade` = `vr`.`cd_vulnerabilidade`))) join `tb_beneficiario` `bc` on((`bc`.`cd_beneficiario` = `tr`.`cd_beneficiario`))) where (`bc`.`cd_bairro` = `br`.`cd_bairro`)) AS `Ìndice de Vulnerabilidade` from ((`tb_bairro` `br` left join `tb_cidade` `cid` on((`cid`.`cd_cidade` = `br`.`cd_cidade`))) left join `tb_uf` `u` on((`u`.`sg_uf` = `cid`.`sg_uf`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_beneficiario_detalhados`
--

/*!50001 DROP VIEW IF EXISTS `vw_beneficiario_detalhados`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_beneficiario_detalhados` AS select `b`.`cd_beneficiario` AS `cd_beneficiario`,`b`.`nm_beneficiario` AS `nm_beneficiario`,`b`.`dt_nascimento` AS `dt_nascimento`,`b`.`nm_profissao` AS `nm_profissao`,`b`.`ic_trabalho` AS `ic_trabalho`,`e`.`nm_estado` AS `nm_estado`,`g`.`nm_genero` AS `nm_genero`,`br`.`nm_bairro` AS `nm_bairro`,`c`.`nm_cidade` AS `nm_cidade`,`u`.`nm_uf` AS `nm_uf`,(select `cso`.`nm_curso` from (`tb_beneficiarioc` `bc` join `tb_curso` `cso` on((`bc`.`cd_curso` = `cso`.`cd_curso`))) where (`bc`.`cd_beneficiario` = `b`.`cd_beneficiario`)) AS `Nome do Curso`,(select `cso`.`ds_curso` from (`tb_beneficiarioc` `bc` join `tb_curso` `cso` on((`bc`.`cd_curso` = `cso`.`cd_curso`))) where (`bc`.`cd_beneficiario` = `b`.`cd_beneficiario`)) AS `Descrição do curso` from (((((`tb_beneficiario` `b` left join `estado_civil` `e` on((`b`.`cd_estado_civil` = `e`.`cd_estado_civil`))) left join `tb_genero` `g` on((`b`.`cd_genero` = `g`.`cd_genero`))) left join `tb_bairro` `br` on((`b`.`cd_bairro` = `br`.`cd_bairro`))) left join `tb_cidade` `c` on((`br`.`cd_cidade` = `c`.`cd_cidade`))) left join `tb_uf` `u` on((`c`.`sg_uf` = `u`.`sg_uf`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwbeneficio`
--

/*!50001 DROP VIEW IF EXISTS `vwbeneficio`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwbeneficio` (`Código_Beneficiario`,`Beneficiario`,`CPF_Beneficiario`,`Telefone`,`Email`,`Beneficio`,`Data_Ínicio_Benefício`) AS select `b`.`cd_beneficiario` AS `cd_beneficiario`,`b`.`nm_beneficiario` AS `nm_beneficiario`,`b`.`cd_cpf` AS `cd_cpf`,`c`.`cd_telefone` AS `cd_telefone`,`c`.`nm_email` AS `nm_email`,`be`.`nm_beneficio` AS `nm_beneficio`,`bb`.`dt_beneficio` AS `dt_beneficio` from (((`tb_beneficio` `be` join `tb_beneficiariobe` `bb` on((`be`.`cd_beneficio` = `bb`.`cd_beneficio`))) join `tb_beneficiario` `b` on((`b`.`cd_beneficiario` = `bb`.`cd_beneficiario`))) join `tb_contato` `c` on((`c`.`cd_beneficiario` = `b`.`cd_beneficiario`))) order by `be`.`nm_beneficio` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwcestabasica`
--

/*!50001 DROP VIEW IF EXISTS `vwcestabasica`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwcestabasica` (`Código_Beneficiario`,`Beneficiario`,`CPF_Beneficiario`) AS select `tb_beneficiario`.`cd_beneficiario` AS `cd_beneficiario`,`tb_beneficiario`.`nm_beneficiario` AS `nm_beneficiario`,`tb_beneficiario`.`cd_cpf` AS `cd_cpf` from `tb_beneficiario` where `tb_beneficiario`.`cd_beneficiario` in (select `tb_beneficiariobe`.`cd_beneficiario` from `tb_beneficiariobe` where (`tb_beneficiariobe`.`cd_beneficio` = (select `tb_beneficio`.`cd_beneficio` from `tb_beneficio` where (`tb_beneficio`.`nm_beneficio` = 'Cesta Básica')))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwcurso`
--

/*!50001 DROP VIEW IF EXISTS `vwcurso`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwcurso` (`Código_Beneficiário`,`Nome`,`Gênero`,`Ano_Início_Curso`,`Mês_Início_Curso`,`Nome_Curso`,`Descrição_Curso`) AS select `b`.`cd_beneficiario` AS `Código do Beneficiário`,`b`.`nm_beneficiario` AS `Nome do Beneficiário`,`g`.`nm_genero` AS `Gênero`,`bc`.`aa_curso` AS `Ano de Ínico do Curso`,`bc`.`nm_mes` AS `Mês de Ínicio do Curso`,`cu`.`nm_curso` AS `Nome do Curso`,`cu`.`ds_curso` AS `Descrição do Curso` from (((`tb_genero` `g` join `tb_beneficiario` `b` on((`g`.`cd_genero` = `b`.`cd_genero`))) join `tb_beneficiarioc` `bc` on((`bc`.`cd_beneficiario` = `b`.`cd_beneficiario`))) join `tb_curso` `cu` on((`bc`.`cd_curso` = `cu`.`cd_curso`))) where (`cu`.`nm_curso` in ('Design de Sobrancelhas','Barbeiro','Informática Básica','Eletricista Residencial')) order by `b`.`nm_beneficiario` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwqtd_dependentes`
--

/*!50001 DROP VIEW IF EXISTS `vwqtd_dependentes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwqtd_dependentes` (`Código_Beneficiário`,`Beneficiário`,`CPF`,`Bairro`,`QTD_Dependentes`) AS select `b`.`cd_beneficiario` AS `cd_beneficiario`,`b`.`nm_beneficiario` AS `nm_beneficiario`,`b`.`cd_cpf` AS `cd_cpf`,`br`.`nm_bairro` AS `nm_bairro`,(select count(0) from `tb_dependente` `d` where (`d`.`cd_beneficiario` = `b`.`cd_beneficiario`)) AS `qtd_dependentes` from (`tb_beneficiario` `b` join `tb_bairro` `br` on((`b`.`cd_bairro` = `br`.`cd_bairro`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwtriagem2024`
--

/*!50001 DROP VIEW IF EXISTS `vwtriagem2024`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwtriagem2024` (`Código_Beneficiario`,`Beneficiario`,`CPF_Beneficiario`,`Data_Nascimento`) AS select `tb_beneficiario`.`cd_beneficiario` AS `cd_beneficiario`,`tb_beneficiario`.`nm_beneficiario` AS `nm_beneficiario`,`tb_beneficiario`.`cd_cpf` AS `cd_cpf`,`tb_beneficiario`.`dt_nascimento` AS `dt_nascimento` from `tb_beneficiario` where `tb_beneficiario`.`cd_beneficiario` in (select `tb_triagem`.`cd_beneficiario` from `tb_triagem` where (year(`tb_triagem`.`dt_triagem`) >= 2024)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vwvulnerabilidade`
--

/*!50001 DROP VIEW IF EXISTS `vwvulnerabilidade`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vwvulnerabilidade` (`Código_Beneficiario`,`Beneficiario`,`CPF_Beneficiario`,`Gênero`,`Vulnerabilidade`,`Descrição_Vulnerabilidade`) AS select `b`.`cd_beneficiario` AS `cd_beneficiario`,`b`.`nm_beneficiario` AS `nm_beneficiario`,`b`.`cd_cpf` AS `cd_cpf`,`g`.`nm_genero` AS `nm_genero`,`v`.`nm_vulnerabilidade` AS `nm_vulnerabilidade`,`t`.`ds_vulnerabilidade` AS `ds_vulnerabilidade` from (((`tb_vulnerabilidade` `v` join `tb_triagem` `t` on((`v`.`cd_vulnerabilidade` = `t`.`cd_vulnerabilidade`))) join `tb_beneficiario` `b` on((`b`.`cd_beneficiario` = `t`.`cd_beneficiario`))) join `tb_genero` `g` on((`b`.`cd_genero` = `g`.`cd_genero`))) order by `b`.`cd_beneficiario` */;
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

-- Dump completed on 2025-10-02 14:40:10

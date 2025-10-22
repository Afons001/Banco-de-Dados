CREATE DATABASE  IF NOT EXISTS `db_ong` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_ong`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: db_ong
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
/*!40000 ALTER TABLE `estado_civil` ENABLE KEYS */;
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
/*!40000 ALTER TABLE `tb_beneficiario` ENABLE KEYS */;
UNLOCK TABLES;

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
/*!40000 ALTER TABLE `tb_beneficiariobe` ENABLE KEYS */;
UNLOCK TABLES;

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
/*!40000 ALTER TABLE `tb_contato` ENABLE KEYS */;
UNLOCK TABLES;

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
  `cd_beneficiario` int DEFAULT NULL,
  `cd_tipo` int DEFAULT NULL,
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
  `cd_dependente` int DEFAULT NULL,
  `cd_vulnerabilidade` int DEFAULT NULL,
  PRIMARY KEY (`cd_triagem`),
  KEY `fk_triagem_beneficiario` (`cd_beneficiario`),
  KEY `fk_triagem_dependente` (`cd_dependente`),
  KEY `fk_triagem_vulnerabilidade` (`cd_vulnerabilidade`),
  CONSTRAINT `fk_triagem_beneficiario` FOREIGN KEY (`cd_beneficiario`) REFERENCES `tb_beneficiario` (`cd_beneficiario`),
  CONSTRAINT `fk_triagem_dependente` FOREIGN KEY (`cd_dependente`) REFERENCES `tb_dependente` (`cd_dependente`),
  CONSTRAINT `fk_triagem_vulnerabilidade` FOREIGN KEY (`cd_vulnerabilidade`) REFERENCES `tb_vulnerabilidade` (`cd_vulnerabilidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_triagem`
--

LOCK TABLES `tb_triagem` WRITE;
/*!40000 ALTER TABLE `tb_triagem` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_triagem` ENABLE KEYS */;
UNLOCK TABLES;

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
/*!40000 ALTER TABLE `tipo_dependente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_ong'
--

--
-- Dumping routines for database 'db_ong'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-22 20:30:06

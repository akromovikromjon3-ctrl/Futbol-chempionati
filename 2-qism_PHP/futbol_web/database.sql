-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: futbol_chempionati
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Current Database: `futbol_chempionati`
--

/*!40000 DROP DATABASE IF EXISTS `futbol_chempionati`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `futbol_chempionati` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `futbol_chempionati`;

--
-- Table structure for table `futbolchilar`
--

DROP TABLE IF EXISTS `futbolchilar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `futbolchilar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jamoa_id` int NOT NULL,
  `ism` varchar(50) NOT NULL,
  `familiya` varchar(50) NOT NULL,
  `pozitsiya` varchar(30) NOT NULL,
  `raqam` int NOT NULL,
  `gollar` int NOT NULL DEFAULT '0',
  `millati` varchar(50) NOT NULL,
  `tugilgan_kuni` date NOT NULL,
  `narxi_eur` decimal(12,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `jamoa_id` (`jamoa_id`),
  KEY `futbolchi_b` (`ism`),
  KEY `futbolchi_idx` (`ism`,`familiya`,`pozitsiya`),
  CONSTRAINT `futbolchilar_ibfk_1` FOREIGN KEY (`jamoa_id`) REFERENCES `jamoalar` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=258 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `futbolchilar`
--

LOCK TABLES `futbolchilar` WRITE;
/*!40000 ALTER TABLE `futbolchilar` DISABLE KEYS */;
INSERT INTO `futbolchilar` VALUES (1,1,'Erling','Haaland','Hujumchi',9,27,'Norvegiya','2000-07-21',220000000.00),(2,50,'Kevin','De Bruyne','Yarim himoyachi',17,1,'Belgiya','1991-06-28',8500000.00),(3,2,'Bukayo','Saka','Hujumchi',7,25,'Angliya','2001-09-05',140000000.00),(4,3,'Mohamed','Salah','Hujumchi',11,15,'Misr','1992-06-15',55000000.00),(5,21,'Jude','Bellingham','Yarim himoyachi',5,1,'Angliya','2003-06-29',160000000.00),(6,21,'Vinicius','Junior','Hujumchi',7,25,'Braziliya','2000-07-12',170000000.00),(7,21,'Kylian','Mbappe','Hujumchi',9,27,'Fransiya','1998-12-20',200000000.00),(8,22,'Lamine','Yamal','Hujumchi',19,29,'Ispaniya','2007-07-13',220000000.00),(9,22,'Robert','Lewandowski','Hujumchi',9,3,'Polsha','1988-08-21',12000000.00),(10,41,'Lautaro','Martinez','Hujumchi',10,24,'Argentina','1997-08-22',85000000.00),(11,3,'Florian','Wirtz','Yarim himoyachi',10,1,'Germaniya','2003-05-03',95000000.00),(12,63,'Harry','Kane','Hujumchi',9,26,'Angliya','1993-07-28',90000000.00),(13,79,'Ousmane','Dembele','Hujumchi',10,21,'Fransiya','1997-05-15',75000000.00),(14,101,'Oybek','Bozorov','Hujumchi',77,14,'O`zbekiston','1997-08-07',900000.00),(15,97,'Zafarmurod','Abdirahmatov','Himoyachi',34,0,'O`zbekiston','2003-04-28',800000.00),(16,98,'Lyupcho','Doriev','Hujumchi',10,10,'Shimoliy Makedoniya','1995-05-02',800000.00),(17,102,'Jamshid','Iskanderov','Yarim himoyachi',10,1,'O`zbekiston','1993-10-16',750000.00),(18,102,'Xurshid','G`iyosov','Yarim himoyachi',7,1,'O`zbekiston','1995-04-13',850000.00),(19,103,'Dragan','Ceran','Hujumchi',10,2,'Serbiya','1987-10-06',400000.00),(20,99,'Diyor','Xolmatov','Yarim himoyachi',8,1,'O`zbekiston','2002-07-22',750000.00),(21,102,'Jamshid','G`iyosov','Yarim himoyachi',70,1,'O`zbekiston','1996-01-20',600000.00),(22,1,'Phil','Foden','Yarim himoyachi',47,1,'Angliya','2000-05-28',110000000.00),(23,1,'Josko','Gvardiol','Himoyachi',24,0,'Xorvatiya','2002-01-23',75000000.00),(24,2,'Viktor','Gyokeres','Hujumchi',14,21,'Shvetsiya','1998-06-04',65000000.00),(25,2,'Declan','Rice','Yarim himoyachi',41,1,'Angliya','1999-01-14',110000000.00),(26,2,'William','Saliba','Himoyachi',2,0,'Fransiya','2001-03-24',80000000.00),(27,3,'Alexander','Isak','Hujumchi',9,23,'Shvetsiya','1999-09-21',95000000.00),(28,3,'Virgil','van Dijk','Himoyachi',4,0,'Niderlandiya','1991-07-08',28000000.00),(29,4,'Ollie','Watkins','Hujumchi',11,13,'Angliya','1995-12-30',55000000.00),(30,4,'Morgan','Rogers','Yarim himoyachi',27,1,'Angliya','2002-07-26',50000000.00),(31,5,'Richarlison','de Andrade','Hujumchi',9,1,'Braziliya','1997-05-10',32000000.00),(32,5,'Destiny','Udogie','Himoyachi',13,0,'Italiya','2002-11-28',45000000.00),(33,5,'Guglielmo','Vicario','Darvozabon',1,0,'Italiya','1996-10-07',35000000.00),(34,6,'Cole','Palmer','Yarim himoyachi',20,1,'Angliya','2002-05-06',100000000.00),(35,6,'Moises','Caicedo','Yarim himoyachi',25,1,'Ekvador','2001-11-02',80000000.00),(36,7,'Anthony','Gordon','Hujumchi',10,17,'Angliya','2001-02-24',60000000.00),(37,7,'Bruno','Guimaraes','Yarim himoyachi',39,1,'Braziliya','1997-11-16',80000000.00),(38,8,'Bruno','Fernandes','Yarim himoyachi',8,1,'Portugaliya','1994-09-08',55000000.00),(39,8,'Benjamin','Sesko','Hujumchi',30,19,'Sloveniya','2003-05-31',65000000.00),(40,8,'Bryan','Mbeumo','Hujumchi',19,11,'Kamerun','1999-08-07',55000000.00),(41,9,'Jarrod','Bowen','Hujumchi',20,7,'Angliya','1996-12-20',45000000.00),(42,9,'Lucas','Paqueta','Yarim himoyachi',10,1,'Braziliya','1997-08-27',40000000.00),(43,10,'Eberechi','Eze','Yarim himoyachi',10,1,'Angliya','1998-06-29',55000000.00),(44,10,'Marc','Guehi','Himoyachi',6,0,'Angliya','2000-07-13',45000000.00),(45,11,'Kaoru','Mitoma','Hujumchi',22,5,'Yaponiya','1997-05-20',45000000.00),(46,11,'Danny','Welbeck','Hujumchi',18,1,'Angliya','1990-11-26',5000000.00),(47,12,'Antoine','Semenyo','Hujumchi',24,3,'Gana','2000-01-07',45000000.00),(48,12,'Francisco','Evanilson','Hujumchi',9,1,'Braziliya','1999-10-06',38000000.00),(49,13,'Antonee','Robinson','Himoyachi',33,0,'AQSH','1997-08-08',35000000.00),(50,13,'Harry','Wilson','Yarim himoyachi',8,1,'Uels','1997-03-22',20000000.00),(51,14,'Matheus','Cunha','Hujumchi',10,9,'Braziliya','1999-05-27',55000000.00),(52,14,'Joao','Gomes','Yarim himoyachi',8,1,'Braziliya','2001-02-12',40000000.00),(53,15,'Jordan','Pickford','Darvozabon',1,0,'Angliya','1994-03-07',22000000.00),(54,15,'James','Garner','Yarim himoyachi',37,1,'Angliya','2001-03-13',25000000.00),(55,16,'Igor','Thiago','Hujumchi',9,1,'Braziliya','2001-06-26',35000000.00),(56,16,'Mikkel','Damsgaard','Yarim himoyachi',24,1,'Daniya','2000-07-03',28000000.00),(57,17,'Morgan','Gibbs-White','Yarim himoyachi',10,1,'Angliya','2000-01-27',50000000.00),(58,17,'Matz','Sels','Darvozabon',26,0,'Belgiya','1992-02-26',12000000.00),(59,18,'Bilal','El Khannouss','Yarim himoyachi',11,1,'Marokash','2004-05-10',30000000.00),(60,18,'Abdul','Fatawu','Hujumchi',7,1,'Gana','2004-03-08',20000000.00),(61,19,'Leif','Davis','Himoyachi',3,0,'Angliya','1999-12-31',22000000.00),(62,19,'Omari','Hutchinson','Yarim himoyachi',20,1,'Angliya','2003-10-29',22000000.00),(63,20,'Tyler','Dibling','Yarim himoyachi',33,1,'Angliya','2006-02-17',25000000.00),(64,20,'Aaron','Ramsdale','Darvozabon',30,0,'Angliya','1998-05-14',20000000.00),(65,21,'Trent','Alexander-Arnold','Himoyachi',12,0,'Angliya','1998-10-07',58000000.00),(66,21,'Federico','Valverde','Yarim himoyachi',8,1,'Urugvay','1998-07-22',130000000.00),(67,22,'Rodrigo','Hernandez (Rodri)','Yarim himoyachi',16,1,'Ispaniya','1996-06-22',55000000.00),(68,22,'Pedri','Gonzalez','Yarim himoyachi',8,1,'Ispaniya','2002-11-25',120000000.00),(69,22,'Raphinha','Belloli','Hujumchi',11,21,'Braziliya','1996-12-14',80000000.00),(70,23,'Viktor','Tsygankov','Hujumchi',8,13,'Ukraina','1997-11-15',22000000.00),(71,23,'Yangel','Herrera','Yarim himoyachi',21,1,'Venesuela','1998-01-07',20000000.00),(72,24,'Julian','Alvarez','Hujumchi',19,23,'Argentina','2000-01-31',90000000.00),(73,24,'Antoine','Griezmann','Hujumchi',7,11,'Fransiya','1991-03-21',20000000.00),(74,25,'Nico','Williams','Hujumchi',10,19,'Ispaniya','2002-07-12',70000000.00),(75,25,'Oihan','Sancet','Yarim himoyachi',8,1,'Ispaniya','2000-04-25',50000000.00),(76,25,'Unai','Simon','Darvozabon',1,0,'Ispaniya','1997-06-11',28000000.00),(77,26,'Takefusa','Kubo','Hujumchi',14,17,'Yaponiya','2001-06-04',40000000.00),(78,26,'Mikel','Oyarzabal','Hujumchi',10,15,'Ispaniya','1997-04-21',35000000.00),(79,27,'Isco','Alarcon','Yarim himoyachi',22,1,'Ispaniya','1992-04-21',10000000.00),(80,27,'Pablo','Fornals','Yarim himoyachi',18,1,'Ispaniya','1996-02-22',14000000.00),(81,28,'Alex','Baena','Yarim himoyachi',16,1,'Ispaniya','2001-07-20',50000000.00),(82,28,'Ayoze','Perez','Hujumchi',22,5,'Ispaniya','1993-07-29',15000000.00),(83,29,'Hugo','Duro','Hujumchi',9,7,'Ispaniya','1999-11-10',18000000.00),(84,29,'Jose Luis','Gaya','Himoyachi',14,0,'Ispaniya','1995-05-25',20000000.00),(85,30,'Antonio','Sivera','Darvozabon',1,0,'Ispaniya','1996-08-11',8000000.00),(86,30,'Carlos','Vicente','Hujumchi',7,1,'Ispaniya','1999-04-23',10000000.00),(87,31,'Ante','Budimir','Hujumchi',17,1,'Xorvatiya','1991-07-22',5000000.00),(88,31,'Aimar','Oroz','Yarim himoyachi',10,1,'Ispaniya','2001-11-27',18000000.00),(89,32,'Mauro','Arambarri','Yarim himoyachi',8,1,'Urugvay','1995-09-30',12000000.00),(90,32,'David','Soria','Darvozabon',13,0,'Ispaniya','1993-04-04',8000000.00),(91,33,'Iago','Aspas','Hujumchi',10,1,'Ispaniya','1987-08-01',2500000.00),(92,33,'Oscar','Mingueza','Himoyachi',3,0,'Ispaniya','1999-05-13',20000000.00),(93,34,'Dodi','Lukebakio','Hujumchi',11,9,'Belgiya','1997-09-24',20000000.00),(94,34,'Juanlu','Sanchez','Himoyachi',26,0,'Ispaniya','2003-08-15',15000000.00),(95,35,'Vedat','Muriqi','Hujumchi',7,1,'Kosovo','1994-04-24',10000000.00),(96,35,'Sergi','Darder','Yarim himoyachi',10,1,'Ispaniya','1993-12-22',7000000.00),(97,36,'Alberto','Moleiro','Yarim himoyachi',10,1,'Ispaniya','2003-09-30',25000000.00),(98,36,'Kirian','Rodriguez','Yarim himoyachi',20,1,'Ispaniya','1996-03-05',12000000.00),(99,37,'Isi','Palazon','Hujumchi',7,1,'Ispaniya','1994-12-27',10000000.00),(100,37,'Alvaro','Garcia','Hujumchi',18,1,'Ispaniya','1992-10-27',6000000.00),(101,38,'Juan','Cruz','Hujumchi',11,1,'Ispaniya','2000-04-25',8000000.00),(102,38,'Marko','Dmitrovic','Darvozabon',13,0,'Serbiya','1992-01-24',2500000.00),(103,39,'Luis','Perez','Himoyachi',2,0,'Ispaniya','1995-02-04',2500000.00),(104,39,'Ivan','Sanchez','Yarim himoyachi',10,1,'Ispaniya','1992-09-23',1800000.00),(105,40,'Javi','Puado','Hujumchi',7,1,'Ispaniya','1998-05-25',12000000.00),(106,40,'Leandro','Cabrera','Himoyachi',6,0,'Urugvay','1991-06-17',2500000.00),(107,41,'Alessandro','Bastoni','Himoyachi',95,0,'Italiya','1999-04-13',75000000.00),(108,41,'Marcus','Thuram','Hujumchi',9,22,'Fransiya','1997-08-06',75000000.00),(109,42,'Rafael','Leao','Hujumchi',10,18,'Portugaliya','1999-06-10',70000000.00),(110,42,'Christian','Pulisic','Hujumchi',11,16,'AQSH','1998-09-18',70000000.00),(111,43,'Kenan','Yildiz','Hujumchi',10,20,'Turkiya','2005-05-04',75000000.00),(112,43,'Gleison','Bremer','Himoyachi',3,0,'Braziliya','1997-03-18',55000000.00),(113,44,'Ademola','Lookman','Hujumchi',11,14,'Nigeriya','1997-10-20',55000000.00),(114,44,'Ederson','dos Santos','Yarim himoyachi',13,1,'Braziliya','1999-07-07',50000000.00),(115,45,'Riccardo','Orsolini','Hujumchi',7,10,'Italiya','1997-01-24',25000000.00),(116,45,'Lewis','Ferguson','Yarim himoyachi',19,1,'Shotlandiya','1999-08-24',24000000.00),(117,46,'Paulo','Dybala','Hujumchi',21,1,'Argentina','1993-11-15',15000000.00),(118,46,'Donyell','Malen','Hujumchi',14,12,'Niderlandiya','1999-01-19',28000000.00),(119,46,'Mile','Svilar','Darvozabon',99,0,'Serbiya','1999-08-27',22000000.00),(120,47,'Mattia','Zaccagni','Hujumchi',10,2,'Italiya','1995-06-16',20000000.00),(121,47,'Valentin','Castellanos','Hujumchi',11,8,'Argentina','1998-10-03',25000000.00),(122,48,'David','de Gea','Darvozabon',43,0,'Ispaniya','1990-11-07',5000000.00),(123,48,'Nicolo','Fagioli','Yarim himoyachi',44,1,'Italiya','2001-02-12',20000000.00),(124,49,'Samuele','Ricci','Yarim himoyachi',28,1,'Italiya','2001-08-21',30000000.00),(125,49,'Duvan','Zapata','Hujumchi',91,1,'Kolumbiya','1991-04-01',6000000.00),(126,50,'Romelu','Lukaku','Hujumchi',11,6,'Belgiya','1993-05-13',22000000.00),(127,50,'Scott','McTominay','Yarim himoyachi',8,1,'Shotlandiya','1996-12-08',45000000.00),(128,51,'Leo','Ostigard','Himoyachi',55,0,'Norvegiya','1999-11-28',8000000.00),(129,51,'Vitinha','Oliveira','Hujumchi',9,1,'Portugaliya','2000-03-15',14000000.00),(130,52,'Dany','Mota','Hujumchi',47,1,'Portugaliya','1998-05-02',7000000.00),(131,52,'Stefano','Turati','Darvozabon',30,0,'Italiya','2001-09-05',8000000.00),(132,53,'Suat','Serdar','Yarim himoyachi',25,1,'Germaniya','1997-04-11',6500000.00),(133,53,'Darko','Lazovic','Yarim himoyachi',8,1,'Serbiya','1990-09-15',1500000.00),(134,54,'Nikola','Krstovic','Hujumchi',9,1,'Chernogoriya','2000-04-05',12000000.00),(135,54,'Wladimiro','Falcone','Darvozabon',30,0,'Italiya','1995-04-12',8000000.00),(136,55,'Lorenzo','Lucca','Hujumchi',17,4,'Italiya','2000-09-10',22000000.00),(137,55,'Florian','Thauvin','Hujumchi',10,1,'Fransiya','1993-01-26',4500000.00),(138,56,'Elia','Caprile','Darvozabon',25,0,'Italiya','2001-08-25',10000000.00),(139,56,'Zito','Luvumbo','Hujumchi',77,1,'Angola','2002-03-09',8000000.00),(140,57,'Sebastiano','Esposito','Hujumchi',99,1,'Italiya','2002-07-02',10000000.00),(141,57,'Jacopo','Fazzini','Yarim himoyachi',10,1,'Italiya','2003-03-16',10000000.00),(142,58,'Ange-Yoan','Bonny','Hujumchi',13,1,'Fransiya','2003-10-25',20000000.00),(143,58,'Dennis','Man','Hujumchi',98,1,'Ruminiya','1998-08-26',17000000.00),(144,59,'Nico','Paz','Yarim himoyachi',79,1,'Argentina','2004-09-08',35000000.00),(145,59,'Anastasios','Douvikas','Hujumchi',11,1,'Gretsiya','1999-08-02',10000000.00),(146,60,'Joel','Pohjanpalo','Hujumchi',20,1,'Finlyandiya','1994-09-13',4500000.00),(147,60,'Gaetano','Oristanio','Yarim himoyachi',11,1,'Italiya','2002-09-28',8000000.00),(148,61,'Patrik','Schick','Hujumchi',14,12,'Chexiya','1996-01-24',27000000.00),(149,61,'Alejandro','Grimaldo','Himoyachi',20,0,'Ispaniya','1995-09-20',40000000.00),(150,62,'Deniz','Undav','Hujumchi',26,14,'Germaniya','1996-07-19',28000000.00),(151,62,'Ermedin','Demirovic','Hujumchi',9,10,'Bosniya','1998-03-25',25000000.00),(152,63,'Michael','Olise','Hujumchi',17,28,'Fransiya','2001-12-12',200000000.00),(153,63,'Aleksandar','Pavlovic','Yarim himoyachi',45,1,'Germaniya','2004-05-03',100000000.00),(154,63,'Jamal','Musiala','Yarim himoyachi',42,1,'Germaniya','2003-02-26',50000000.00),(155,64,'Antonio','Nusa','Hujumchi',7,24,'Norvegiya','2005-04-17',70000000.00),(156,64,'Lois','Openda','Hujumchi',11,22,'Belgiya','2000-02-16',55000000.00),(157,65,'Felix','Nmecha','Yarim himoyachi',8,1,'Germaniya','2000-10-10',70000000.00),(158,65,'Serhou','Guirassy','Hujumchi',9,20,'Gvineya','1996-03-12',40000000.00),(159,66,'Can','Uzun','Yarim himoyachi',20,1,'Turkiya','2005-11-11',25000000.00),(160,66,'Jonathan','Burkardt','Hujumchi',9,18,'Germaniya','2000-07-11',30000000.00),(161,67,'Andrej','Kramaric','Hujumchi',27,2,'Xorvatiya','1991-06-19',6000000.00),(162,67,'Fisnik','Asllani','Hujumchi',11,4,'Kosovo','2002-08-08',12000000.00),(163,68,'Kevin','Muller','Darvozabon',1,0,'Germaniya','1991-03-15',2000000.00),(164,68,'Marvin','Pieringer','Hujumchi',8,1,'Germaniya','1999-10-04',5000000.00),(165,69,'Jens','Stage','Yarim himoyachi',6,1,'Daniya','1996-11-08',12000000.00),(166,69,'Marco','Grull','Hujumchi',17,1,'Avstriya','1998-07-06',5500000.00),(167,70,'Noah','Atubolu','Darvozabon',1,0,'Germaniya','2002-05-25',18000000.00),(168,70,'Yuito','Suzuki','Yarim himoyachi',14,1,'Yaponiya','2001-10-25',12000000.00),(169,71,'Finn','Dahmen','Darvozabon',1,0,'Germaniya','1998-03-27',9000000.00),(170,71,'Fabian','Rieder','Yarim himoyachi',32,1,'Shveytsariya','2002-02-16',10000000.00),(171,72,'Mohamed','Amoura','Hujumchi',9,16,'Jazoir','2000-05-09',30000000.00),(172,72,'Maximilian','Arnold','Yarim himoyachi',27,1,'Germaniya','1994-05-27',8000000.00),(173,73,'Nadiem','Amiri','Yarim himoyachi',18,1,'Germaniya','1996-10-27',20000000.00),(174,73,'Phillip','Tietz','Hujumchi',21,1,'Germaniya','1997-07-09',6000000.00),(175,74,'Tim','Kleindienst','Hujumchi',11,8,'Germaniya','1995-08-31',17000000.00),(176,74,'Franck','Honorat','Hujumchi',9,6,'Fransiya','1996-08-11',14000000.00),(177,75,'Frederik','Ronnow','Darvozabon',1,0,'Daniya','1992-08-04',5000000.00),(178,75,'Diogo','Leite','Himoyachi',4,0,'Portugaliya','1999-01-23',17000000.00),(179,76,'Bernardo','Fernandes','Himoyachi',5,0,'Braziliya','1995-05-14',5500000.00),(180,76,'Myron','Boadu','Hujumchi',9,1,'Niderlandiya','2001-01-14',6000000.00),(181,77,'Jackson','Irvine','Yarim himoyachi',7,1,'Avstraliya','1993-03-07',3500000.00),(182,77,'Nikola','Vasilj','Darvozabon',22,0,'Bosniya','1995-12-02',4000000.00),(183,78,'Shuto','Machino','Hujumchi',18,1,'Yaponiya','1999-09-30',5000000.00),(184,78,'Phil','Harres','Hujumchi',19,1,'Germaniya','2002-03-25',4000000.00),(185,79,'Khvicha','Kvaratskhelia','Hujumchi',7,23,'Gruziya','2001-02-12',85000000.00),(186,79,'Desire','Doue','Yarim himoyachi',14,1,'Fransiya','2005-06-03',80000000.00),(187,80,'Denis','Zakaria','Yarim himoyachi',6,1,'Shveytsariya','1996-11-20',30000000.00),(188,80,'Folarin','Balogun','Hujumchi',9,15,'AQSH','2001-07-03',25000000.00),(189,81,'Ludovic','Ajorque','Hujumchi',19,1,'Fransiya','1994-02-25',6000000.00),(190,81,'Pierre','Lees-Melou','Yarim himoyachi',20,1,'Fransiya','1993-05-25',10000000.00),(191,82,'Jonathan','David','Hujumchi',9,19,'Kanada','2000-01-14',45000000.00),(192,82,'Berke','Ozer','Darvozabon',1,0,'Turkiya','2000-05-25',10000000.00),(193,83,'Jonathan','Clauss','Himoyachi',92,0,'Fransiya','1992-09-25',10000000.00),(194,83,'Evann','Guessand','Hujumchi',29,13,'Kot-d`Ivuar','2001-07-01',25000000.00),(195,84,'Rayan','Cherki','Yarim himoyachi',18,1,'Fransiya','2003-08-17',35000000.00),(196,84,'Dominik','Greif','Darvozabon',1,0,'Slovakiya','1997-04-06',6000000.00),(197,85,'Adrien','Thomasson','Yarim himoyachi',28,1,'Fransiya','1993-12-10',5000000.00),(198,85,'Mamadou','Sangare','Yarim himoyachi',8,1,'Mali','2002-06-26',8000000.00),(199,86,'Mason','Greenwood','Hujumchi',10,17,'Angliya','2001-10-01',40000000.00),(200,86,'Geronimo','Rulli','Darvozabon',1,0,'Argentina','1992-05-20',8000000.00),(201,87,'Keito','Nakamura','Hujumchi',17,5,'Yaponiya','2000-07-28',12000000.00),(202,87,'Junya','Ito','Hujumchi',7,1,'Yaponiya','1993-03-09',7000000.00),(203,88,'Esteban','Lepaul','Hujumchi',9,11,'Fransiya','2000-04-18',15000000.00),(204,88,'Brice','Samba','Darvozabon',30,0,'Fransiya','1994-04-25',15000000.00),(205,89,'Zakaria','Aboukhlal','Hujumchi',7,3,'Marokash','2000-02-18',12000000.00),(206,89,'Guillaume','Restes','Darvozabon',50,0,'Fransiya','2005-03-11',20000000.00),(207,90,'Teji','Savanier','Yarim himoyachi',11,1,'Fransiya','1991-12-22',4000000.00),(208,90,'Mousa','Tamari','Hujumchi',9,1,'Iordaniya','1997-06-10',7000000.00),(209,91,'Joaquin','Panichelli','Hujumchi',9,1,'Argentina','2002-10-07',12000000.00),(210,91,'Andrey','Santos','Yarim himoyachi',8,1,'Braziliya','2004-05-03',28000000.00),(211,92,'Moses','Simon','Hujumchi',27,1,'Nigeriya','1995-07-12',12000000.00),(212,92,'Matthis','Abline','Hujumchi',10,7,'Fransiya','2003-03-28',14000000.00),(213,93,'Mory','Diaw','Darvozabon',99,0,'Senegal','1993-06-22',2500000.00),(214,93,'Issa','Soumare','Hujumchi',11,1,'Senegal','2000-10-10',4000000.00),(215,94,'Donovan','Leon','Darvozabon',16,0,'Fransiya','1992-11-03',2000000.00),(216,94,'Hamed','Traore','Yarim himoyachi',25,1,'Kot-d`Ivuar','2000-02-16',18000000.00),(217,95,'Herve','Koffi','Darvozabon',16,0,'Burkina-Faso','1996-10-16',3000000.00),(218,95,'Jordan','Lefort','Himoyachi',21,0,'Fransiya','1993-08-09',2000000.00),(219,96,'Zuriko','Davitashvili','Hujumchi',22,1,'Gruziya','2001-02-15',10000000.00),(220,96,'Lucas','Stassin','Hujumchi',32,9,'Belgiya','2004-11-29',15000000.00),(221,97,'Abduvohid','Ne`matov','Darvozabon',35,0,'O`zbekiston','2001-04-20',1500000.00),(222,97,'Paata','Gudushauri','Yarim himoyachi',7,1,'Gruziya','1997-07-07',450000.00),(223,98,'Zoran','Petrovic','Hujumchi',9,6,'Chernogoriya','1997-07-14',450000.00),(224,98,'Jasur','Yoqubov','Himoyachi',4,0,'O`zbekiston','1999-03-26',350000.00),(225,99,'Ruslanbek','Jiyanov','Hujumchi',7,12,'O`zbekiston','2001-06-05',900000.00),(226,99,'Vanya','Ilich','Yarim himoyachi',10,1,'Serbiya','1999-01-12',500000.00),(227,100,'Giorgi','Papava','Yarim himoyachi',15,1,'Gruziya','1993-02-16',400000.00),(228,100,'Javohir','Ilyosov','Darvozabon',35,0,'O`zbekiston','1994-06-02',450000.00),(229,101,'Akmal','Mozgovoy','Yarim himoyachi',8,1,'O`zbekiston','1999-04-02',1500000.00),(230,101,'Sherzod','Nasrullayev','Himoyachi',34,0,'O`zbekiston','1998-07-23',1200000.00),(231,101,'Hojiakbar','Alijonov','Himoyachi',7,0,'O`zbekiston','1997-04-19',1000000.00),(232,101,'Muhammadrasul','Abdumajidov','Himoyachi',5,0,'O`zbekiston','2004-07-23',1000000.00),(233,102,'Koffi','Kouao','Himoyachi',22,0,'Kot-d`Ivuar','1998-05-20',2000000.00),(234,102,'Jan','Sasse','Hujumchi',11,18,'Germaniya','1999-03-14',1200000.00),(235,102,'Marcus','Forss','Hujumchi',9,16,'Finlyandiya','1999-06-18',1000000.00),(236,103,'Bektemir','Abdumannonov','Hujumchi',77,4,'O`zbekiston','2002-07-12',450000.00),(237,103,'Islom','Mamatkazin','Himoyachi',5,0,'O`zbekiston','2002-02-14',350000.00),(238,104,'Anvar','Xojimirzayev','Hujumchi',10,8,'O`zbekiston','1994-10-21',500000.00),(239,104,'Ratinho','da Silva','Yarim himoyachi',8,1,'Braziliya','1996-05-12',450000.00),(240,105,'Jahongir','Abdusalomov','Hujumchi',10,1,'O`zbekiston','1999-05-21',400000.00),(241,105,'Behzod','Shamsiyev','Himoyachi',4,0,'O`zbekiston','2001-06-04',350000.00),(242,106,'Elguja','Lobjanidze','Hujumchi',9,1,'Gruziya','1992-09-17',400000.00),(243,106,'Shakhzod','Rahmatullayev','Yarim himoyachi',7,1,'O`zbekiston','2003-05-07',350000.00),(244,107,'Hamidullo','Abdunabiyev','Darvozabon',1,0,'O`zbekiston','2002-08-20',450000.00),(245,107,'Usmonali','Ismonaliyev','Yarim himoyachi',7,1,'O`zbekiston','1998-02-09',450000.00),(246,108,'Otabek','Boymurodov','Darvozabon',13,0,'O`zbekiston','2003-06-05',300000.00),(247,108,'Sunnatillo','Abdullajonov','Hujumchi',11,1,'O`zbekiston','1996-10-22',250000.00),(248,109,'Shahzodbek','Ubaydullayev','Hujumchi',9,1,'O`zbekiston','1998-03-02',350000.00),(249,109,'Davron','Ergashev','Himoyachi',5,0,'Tojikiston','1988-03-19',200000.00),(250,110,'Temurxo`ja','Abduxoliqov','Hujumchi',11,1,'O`zbekiston','1991-09-25',250000.00),(251,110,'Bilol','To`pliyev','Yarim himoyachi',7,1,'O`zbekiston','2003-08-28',400000.00),(252,112,'Muhammadanas','Hasanov','Yarim himoyachi',10,1,'O`zbekiston','1996-01-23',350000.00),(253,112,'Javohir','Qahramonov','Hujumchi',7,1,'O`zbekiston','1996-03-21',350000.00),(256,22,'Joan','Garsia','Darvozabon',10,0,'Ispaniya','1999-12-06',45000000.00);
/*!40000 ALTER TABLE `futbolchilar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hakamlar`
--

DROP TABLE IF EXISTS `hakamlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hakamlar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ism` varchar(50) NOT NULL,
  `familiya` varchar(50) NOT NULL,
  `millati` varchar(50) NOT NULL,
  `tugilgan_kuni` date NOT NULL,
  `fifa_toifasi` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hakamlar`
--

LOCK TABLES `hakamlar` WRITE;
/*!40000 ALTER TABLE `hakamlar` DISABLE KEYS */;
INSERT INTO `hakamlar` VALUES (1,'Ravshan','Irmatov','O`zbekiston','1977-08-09',1),(2,'Ilgiz','Tantashev','O`zbekiston','1984-04-05',1),(3,'Rustam','Lutfullin','O`zbekiston','1991-04-05',1),(4,'Szymon','Marciniak','Polsha','1981-01-07',1),(5,'Anthony','Taylor','Angliya','1978-10-20',1),(6,'Clement','Turpin','Fransiya','1982-05-16',1);
/*!40000 ALTER TABLE `hakamlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jamoalar`
--

DROP TABLE IF EXISTS `jamoalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jamoalar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `liga_id` int NOT NULL,
  `nomi` varchar(100) NOT NULL,
  `qisqartma` varchar(10) NOT NULL,
  `shahar` varchar(50) NOT NULL,
  `stadion` varchar(100) NOT NULL,
  `tashkil_topgan_yil` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `liga_id` (`liga_id`),
  KEY `jamoa_idx` (`nomi`),
  CONSTRAINT `jamoalar_ibfk_1` FOREIGN KEY (`liga_id`) REFERENCES `ligalar` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jamoalar`
--

LOCK TABLES `jamoalar` WRITE;
/*!40000 ALTER TABLE `jamoalar` DISABLE KEYS */;
INSERT INTO `jamoalar` VALUES (1,1,'Manchester City','MCI','Manchester','Etihad Stadium',1880),(2,1,'Arsenal','ARS','London','Emirates Stadium',1886),(3,1,'Liverpool','LIV','Liverpool','Anfield',1892),(4,1,'Aston Villa','AVL','Birmingem','Villa Park',1874),(5,1,'Tottenham Hotspur','TOT','London','Tottenham Stadium',1882),(6,1,'Chelsea','CHE','London','Stamford Bridge',1905),(7,1,'Newcastle United','NEW','Nyukasl','St James Park',1892),(8,1,'Manchester United','MUN','Manchester','Old Trafford',1878),(9,1,'West Ham United','WHU','London','London Stadium',1895),(10,1,'Crystal Palace','CRY','London','Selhurst Park',1905),(11,1,'Brighton & Hove Albion','BHA','Brayton','Amex Stadium',1901),(12,1,'AFC Bournemouth','BOU','Bornmut','Vitality Stadium',1899),(13,1,'Fulham','FUL','London','Craven Cottage',1879),(14,1,'Wolverhampton Wanderers','WOL','Vulverxempton','Molineux',1877),(15,1,'Everton','EVE','Liverpul','Goodison Park',1878),(16,1,'Brentford','BRE','London','Gtech Stadium',1889),(17,1,'Nottingham Forest','NFO','Nottingem','City Ground',1865),(18,1,'Leicester City','LEI','Lester','King Power Stadium',1884),(19,1,'Ipswich Town','IPS','Ipsvich','Portman Road',1878),(20,1,'Southampton','SOU','Sautgempton','St Marys',1885),(21,2,'Real Madrid','RMA','Madrid','Santiago Bernabeu',1902),(22,2,'FC Barcelona','BAR','Barselona','Camp Nou',1899),(23,2,'Girona FC','GIR','Jirona','Montilivi',1930),(24,2,'Atletico Madrid','ATM','Madrid','Metropolitano',1903),(25,2,'Athletic Bilbao','ATH','Bilbao','San Mames',1898),(26,2,'Real Sociedad','RSO','San-Sebastyan','Reale Arena',1909),(27,2,'Real Betis','BET','Sevilya','Benito Villamarin',1907),(28,2,'Villarreal CF','VIL','Vilyarreal','Ceramica',1923),(29,2,'Valencia CF','VAL','Valensiya','Mestalla',1919),(30,2,'Deportivo Alaves','ALA','Vitoriya','Mendizorrotza',1921),(31,2,'CA Osasuna','OSA','Pamplona','El Sadar',1920),(32,2,'Getafe CF','GET','Getafe','Coliseum',1983),(33,2,'Celta Vigo','CEL','Vigo','Balaidos',1923),(34,2,'Sevilla FC','SEV','Sevilya','Sanchez-Pizjuan',1890),(35,2,'RCD Mallorca','MLL','Palma','Son Moix',1916),(36,2,'UD Las Palmas','LPA','Las-Palmas','Gran Canaria',1949),(37,2,'Rayo Vallecano','RAY','Madrid','Vallecas',1924),(38,2,'CD Leganes','LEG','Leganes','Butarque',1928),(39,2,'Real Valladolid','VLL','Valyadolid','Jose Zorrilla',1928),(40,2,'RCD Espanyol','ESP','Barselona','Stage Front Stadium',1900),(41,3,'Inter Milan','INT','Milan','San Siro',1908),(42,3,'AC Milan','MIL','Milan','San Siro',1899),(43,3,'Juventus','JUV','Turin','Allianz Stadium',1897),(44,3,'Atalanta','ATA','Bergamo','Gewiss Stadium',1907),(45,3,'Bologna FC','BOL','Bolonya','DallAra',1909),(46,3,'AS Roma','ROM','Rim','Stadio Olimpico',1927),(47,3,'SS Lazio','LAZ','Rim','Stadio Olimpico',1900),(48,3,'ACF Fiorentina','FIO','Florensiya','Artemio Franchi',1926),(49,3,'Torino FC','TOR','Turin','Olimpico Torino',1906),(50,3,'SSC Napoli','NAP','Neapol','Maradona Stadium',1926),(51,3,'Genoa CFC','GEN','Genuya','Luigi Ferraris',1893),(52,3,'AC Monza','MON','Montsa','U-Power Stadium',1912),(53,3,'Hellas Verona','VER','Verona','Bentegodi',1903),(54,3,'US Lecce','LEC','Lechche','Via del Mare',1908),(55,3,'Udinese Calcio','UDI','Udine','Bluenergy Stadium',1896),(56,3,'Cagliari Calcio','CAG','Kalyari','Unipol Domus',1920),(57,3,'Empoli FC','EMP','Empoli','Carlo Castellani',1920),(58,3,'Parma Calcio','PAR','Parma','Ennio Tardini',1913),(59,3,'Como 1907','COM','Komo','Sinigaglia',1907),(60,3,'Venezia FC','VEN','Venetsiya','Pier Luigi Penzo',1907),(61,4,'Bayer Leverkusen','B04','Leverkuzen','BayArena',1904),(62,4,'VfB Stuttgart','VFB','Shtutgart','MHPArena',1893),(63,4,'Bayern Munich','BAY','Myunxen','Allianz Arena',1900),(64,4,'RB Leipzig','RBL','Leypsig','Red Bull Arena',2009),(65,4,'Borussia Dortmund','BVB','Dortmund','Signal Iduna Park',1909),(66,4,'Eintracht Frankfurt','SGE','Frankfurt','Deutsche Bank Park',1899),(67,4,'TSG Hoffenheim','TSG','Zinsxaym','PreZero Arena',1899),(68,4,'FC Heidenheim','FCH','Xaydenxaym','Voith-Arena',1846),(69,4,'Werder Bremen','SVW','Bremen','Weserstadion',1899),(70,4,'SC Freiburg','SCF','Frayburg','Europa-Park',1904),(71,4,'FC Augsburg','FCA','Augsburg','WWK Arena',1907),(72,4,'VfL Wolfsburg','WOB','Volfsburg','Volkswagen Arena',1945),(73,4,'Mainz 05','M05','Mayns','Mewa Arena',1905),(74,4,'Borussia Mgladbach','BMG','Myonxengladbax','Borussia-Park',1900),(75,4,'Union Berlin','FCU','Berlin','Alte Forsterei',1966),(76,4,'VfL Bochum','BOC','Boxum','Ruhrstadion',1848),(77,4,'FC St. Pauli','STP','Gamburg','Millerntor',1910),(78,4,'Holstein Kiel','KSV','Kil','Holstein-Stadion',1900),(79,5,'Paris Saint-Germain','PSG','Parij','Parc des Princes',1970),(80,5,'AS Monaco','ASM','Monako','Stade Louis II',1924),(81,5,'Stade Brestois','BRE','Brest','Francis-Le Ble',1950),(82,5,'Lille OSC','LIL','Lil','Decathlon Arena',1944),(83,5,'OGC Nice','NIC','Nitstsa','Allianz Riviera',1904),(84,5,'Olympique Lyonnais','OL','Lion','Groupama Stadium',1950),(85,5,'RC Lens','RCL','Lans','Bollaert-Delelis',1906),(86,5,'Olympique Marseille','OM','Marsel','Velodrome',1899),(87,5,'Stade de Reims','SDR','Reyms','Auguste-Delaune',1931),(88,5,'Stade Rennais','SRFC','Renn','Roazhon Park',1901),(89,5,'Toulouse FC','TFC','Tuluza','Stadium de Toulouse',1970),(90,5,'Montpellier HSC','MHSC','Monpelye','Stade de la Mosson',1974),(91,5,'RC Strasbourg','RCSA','Strasburg','Stade de la Meinau',1906),(92,5,'FC Nantes','FCN','Nant','Beaujoire',1943),(93,5,'Le Havre AC','HAC','Gavr','Stade Oceane',1872),(94,5,'AJ Auxerre','AJA','Oser','Abbe-Deschamps',1905),(95,5,'Angers SCO','SCO','Anje','Raymond Kopa',1919),(96,5,'AS Saint-Etienne','ASSE','Sent-Eten','Geoffroy-Guichard',1933),(97,6,'Nasaf Qarshi','NAS','Qarshi','Markaziy Qarshi',1986),(98,6,'So`g`diyona Jizzax','SOG','Jizzax','So`g`diyona Stadioni',1970),(99,6,'Navbahor Namangan','NAV','Namangan','Markaziy Namangan',1978),(100,6,'OKMK Olmaliq','AGMK','Olmaliq','OKMK Stadioni',2004),(101,6,'Paxtakor Toshkent','PAK','Toshkent','Paxtakor Markaziy',1956),(102,6,'Neftchi Farg`ona','NEF','Farg`ona','Istiqlol Stadioni',1962),(103,6,'Andijon','AND','Andijon','Bobur Arena',1964),(104,6,'Dinamo Samarqand','DIN','Samarqand','Dinamo Stadioni',1960),(105,6,'Surxon Termiz','SUR','Termiz','Surxon Arena',1968),(106,6,'Qizilqum Navoiy','QIZ','Navoiy','Yoshlar Stadioni',1967),(107,6,'Bunyodkor Toshkent','BUN','Toshkent','Bunyodkor Stadioni',2005),(108,6,'Olimpik Toshkent','OLI','Toshkent','Jar Stadioni',2021),(109,6,'Metallurg Bekobod','MET','Bekobod','Metallurg Stadioni',1945),(110,6,'Lokomotiv Toshkent','LOK','Toshkent','Lokomotiv Stadioni',2002),(112,6,'Qoqon1912','QOQ1912','Qoqon','Qoqon stadioni',1912);
/*!40000 ALTER TABLE `jamoalar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ligalar`
--

DROP TABLE IF EXISTS `ligalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ligalar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nomi` varchar(100) NOT NULL,
  `davlat` varchar(50) NOT NULL,
  `mavsum` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ligalar`
--

LOCK TABLES `ligalar` WRITE;
/*!40000 ALTER TABLE `ligalar` DISABLE KEYS */;
INSERT INTO `ligalar` VALUES (1,'Premier League','Angliya','2025/2026'),(2,'La Liga','Ispaniya','2025/2026'),(3,'Serie A','Italiya','2025/2026'),(4,'Bundesliga','Germaniya','2025/2026'),(5,'Ligue 1','Fransiya','2025/2026'),(6,'O`zbekiston Superligasi','O`zbekiston','2025/2026');
/*!40000 ALTER TABLE `ligalar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `murabbiylar`
--

DROP TABLE IF EXISTS `murabbiylar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `murabbiylar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jamoa_id` int NOT NULL,
  `ism` varchar(50) NOT NULL,
  `familiya` varchar(50) NOT NULL,
  `millati` varchar(50) NOT NULL,
  `tugilgan_kuni` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jamoa_id` (`jamoa_id`),
  KEY `murabbiy_idx` (`ism`,`familiya`),
  CONSTRAINT `murabbiylar_ibfk_1` FOREIGN KEY (`jamoa_id`) REFERENCES `jamoalar` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `murabbiylar`
--

LOCK TABLES `murabbiylar` WRITE;
/*!40000 ALTER TABLE `murabbiylar` DISABLE KEYS */;
INSERT INTO `murabbiylar` VALUES (1,1,'Pep','Guardiola','Ispaniya','1971-01-18'),(2,2,'Mikel','Arteta','Ispaniya','1982-03-26'),(3,3,'Arne','Slot','Niderlandiya','1978-09-17'),(4,4,'Unai','Emery','Ispaniya','1971-11-03'),(5,5,'Ange','Postecoglou','Avstraliya','1965-08-27'),(6,6,'Enzo','Maresca','Italiya','1980-02-10'),(7,7,'Eddie','Howe','Angliya','1977-11-29'),(8,8,'Ruben','Amorim','Portugaliya','1985-01-27'),(9,9,'Julen','Lopetegui','Ispaniya','1966-08-28'),(10,10,'Oliver','Glasner','Avstriya','1974-08-28'),(11,11,'Fabian','Hurzeler','Germaniya','1993-02-26'),(12,12,'Andoni','Iraola','Ispaniya','1982-06-22'),(13,13,'Marco','Silva','Portugaliya','1977-07-12'),(14,14,'Gary','ONeil','Angliya','1983-05-18'),(15,15,'Sean','Dyche','Angliya','1971-06-28'),(16,16,'Thomas','Frank','Daniya','1973-10-09'),(17,17,'Nuno','Espirito Santo','Portugaliya','1974-01-25'),(18,18,'Steve','Cooper','Uels','1979-12-10'),(19,19,'Kieran','McKenna','Shimoliy Irlandiya','1986-05-14'),(20,20,'Russell','Martin','Shotlandiya','1986-01-04'),(21,21,'Carlo','Ancelotti','Italiya','1959-06-10'),(22,22,'Hansi','Flick','Germaniya','1965-02-24'),(23,23,'Michel','Sanchez','Ispaniya','1975-10-30'),(24,24,'Diego','Simeone','Argentina','1970-04-28'),(25,25,'Ernesto','Valverde','Ispaniya','1964-02-09'),(26,26,'Imanol','Alguacil','Ispaniya','1971-07-04'),(27,27,'Manuel','Pellegrini','Chili','1953-09-16'),(28,28,'Marcelino','Garcia Toral','Ispaniya','1965-08-14'),(29,29,'Ruben','Baraja','Ispaniya','1975-07-11'),(30,30,'Luis','Garcia Plaza','Ispaniya','1972-12-01'),(31,31,'Vicente','Moreno','Ispaniya','1974-10-26'),(32,32,'Jose','Bordalas','Ispaniya','1964-03-05'),(33,33,'Claudio','Giraldez','Ispaniya','1988-02-24'),(34,34,'Francisco','Garcia Pimienta','Ispaniya','1974-08-03'),(35,35,'Jagoba','Arrasate','Ispaniya','1978-04-22'),(36,36,'Luis','Carrion','Ispaniya','1979-05-07'),(37,37,'Inigo','Perez','Ispaniya','1988-01-18'),(38,38,'Borja','Jimenez','Ispaniya','1985-01-21'),(39,39,'Paulo','Pezzolano','Urugvay','1983-04-25'),(40,40,'Manolo','Gonzalez','Ispaniya','1979-01-14'),(41,41,'Simone','Inzaghi','Italiya','1976-04-05'),(42,42,'Paulo','Fonseca','Portugaliya','1973-03-05'),(43,43,'Thiago','Motta','Italiya','1982-08-28'),(44,44,'Gian Piero','Gasperini','Italiya','1958-01-26'),(45,45,'Vincenzo','Italiano','Italiya','1977-12-10'),(46,46,'Ivan','Juric','Xorvatiya','1975-08-25'),(47,47,'Marco','Baroni','Italiya','1963-09-11'),(48,48,'Raffaele','Palladino','Italiya','1984-04-17'),(49,49,'Paolo','Vanoli','Italiya','1972-08-12'),(50,50,'Antonio','Conte','Italiya','1969-07-31'),(51,51,'Alberto','Gilardino','Italiya','1982-07-05'),(52,52,'Alessandro','Nesta','Italiya','1976-03-19'),(53,53,'Paolo','Zanetti','Italiya','1982-12-16'),(54,54,'Luca','Gotti','Italiya','1967-09-13'),(55,55,'Kosta','Runjaic','Germaniya','1971-06-04'),(56,56,'Davide','Nicola','Italiya','1973-03-05'),(57,57,'Roberto','DAversa','Italiya','1975-08-12'),(58,58,'Fabio','Pecchia','Italiya','1973-08-24'),(59,59,'Cesc','Fabregas','Ispaniya','1987-05-04'),(60,60,'Eusebio','Di Francesco','Italiya','1969-09-08'),(61,61,'Xabi','Alonso','Ispaniya','1981-11-25'),(62,62,'Sebastian','Hoeness','Germaniya','1982-05-12'),(63,63,'Vincent','Kompany','Belgiya','1986-04-10'),(64,64,'Marco','Rose','Germaniya','1976-09-11'),(65,65,'Nuri','Sahin','Turkiya','1988-09-05'),(66,66,'Dino','Toppmoller','Germaniya','1980-11-23'),(67,67,'Pellegrino','Matarazzo','AQSH','1977-11-28'),(68,68,'Frank','Schmidt','Germaniya','1974-01-03'),(69,69,'Ole','Werner','Germaniya','1988-05-04'),(70,70,'Julian','Schuster','Germaniya','1985-04-15'),(71,71,'Jess','Thorup','Daniya','1970-02-21'),(72,72,'Ralph','Hasenhuttl','Avstriya','1967-08-09'),(73,73,'Bo','Henriksen','Daniya','1975-02-07'),(74,74,'Gerardo','Seoane','Shveytsariya','1978-10-30'),(75,75,'Bo','Svensson','Daniya','1979-08-04'),(76,76,'Peter','Zeidler','Germaniya','1962-08-08'),(77,77,'Alexander','Blessin','Germaniya','1973-05-28'),(78,78,'Marcel','Rapp','Germaniya','1979-04-16'),(79,79,'Luis','Enrique','Ispaniya','1970-05-08'),(80,80,'Adi','Hutter','Avstriya','1970-02-11'),(81,81,'Eric','Roy','Fransiya','1967-09-26'),(82,82,'Bruno','Genesio','Fransiya','1966-09-01'),(83,83,'Franck','Haise','Fransiya','1971-04-15'),(84,84,'Pierre','Sage','Fransiya','1979-05-05'),(85,85,'Will','Still','Belgiya','1992-10-14'),(86,86,'Roberto','De Zerbi','Italiya','1979-06-06'),(87,87,'Luka','Elsner','Sloveniya','1982-08-02'),(88,88,'Julien','Stephan','Fransiya','1980-09-18'),(89,89,'Carles','Martinez Novell','Ispaniya','1984-05-18'),(90,90,'Michel','Der Zakarian','Armaniston','1963-02-18'),(91,91,'Liam','Rosenior','Angliya','1984-07-09'),(92,92,'Antoine','Kombouare','Fransiya','1963-11-16'),(93,93,'Didier','Digard','Fransiya','1986-07-12'),(94,94,'Christophe','Pelissier','Fransiya','1965-10-05'),(95,95,'Alexandre','Dujoux','Fransiya','1976-01-18'),(96,96,'Olivier','DallOglio','Fransiya','1964-05-16'),(97,97,'Ro`ziqul','Berdiyev','O`zbekiston','1971-10-22'),(98,98,'Ivan','Boskovic','Chernogoriya','1982-01-01'),(99,99,'Sergey','Lushan','O`zbekiston','1973-06-14'),(100,100,'Mirjalol','Qosimov','O`zbekiston','1970-09-17'),(101,101,'Kamoliddin','Tojiyev','O`zbekiston','1983-05-03'),(102,102,'Vitaliy','Levchenko','Tojikiston','1972-03-28'),(103,103,'Aleksandr','Xomyakov','Rossiya','1969-07-15'),(104,104,'Vadim','Abramov','O`zbekiston','1962-08-05'),(105,105,'Fevzi','Davletov','O`zbekiston','1972-09-20'),(106,106,'Jamshid','Saidov','O`zbekiston','1975-12-14'),(107,107,'Ilyos','Zeytulayev','O`zbekiston','1984-08-13'),(108,108,'Temur','Kapadze','O`zbekiston','1981-09-05'),(109,109,'Grigoriy','Kolosovskiy','O`zbekiston','1971-11-26'),(110,110,'Aleksandr','Krestinin','Rossiya','1978-09-19');
/*!40000 ALTER TABLE `murabbiylar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oyinlar`
--

DROP TABLE IF EXISTS `oyinlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oyinlar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `liga_id` int NOT NULL,
  `mezbon_jamoa_id` int NOT NULL,
  `mehmon_jamoa_id` int NOT NULL,
  `hakam_id` int DEFAULT NULL,
  `oyin_sanasi` datetime NOT NULL,
  `mezbon_gol` int DEFAULT NULL,
  `mehmon_gol` int DEFAULT NULL,
  `holati` varchar(20) DEFAULT 'Tugagan',
  PRIMARY KEY (`id`),
  KEY `liga_id` (`liga_id`),
  KEY `mezbon_jamoa_id` (`mezbon_jamoa_id`),
  KEY `mehmon_jamoa_id` (`mehmon_jamoa_id`),
  KEY `hakam_id` (`hakam_id`),
  CONSTRAINT `oyinlar_ibfk_1` FOREIGN KEY (`liga_id`) REFERENCES `ligalar` (`id`) ON DELETE CASCADE,
  CONSTRAINT `oyinlar_ibfk_2` FOREIGN KEY (`mezbon_jamoa_id`) REFERENCES `jamoalar` (`id`) ON DELETE CASCADE,
  CONSTRAINT `oyinlar_ibfk_3` FOREIGN KEY (`mehmon_jamoa_id`) REFERENCES `jamoalar` (`id`) ON DELETE CASCADE,
  CONSTRAINT `oyinlar_ibfk_4` FOREIGN KEY (`hakam_id`) REFERENCES `hakamlar` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oyinlar`
--

LOCK TABLES `oyinlar` WRITE;
/*!40000 ALTER TABLE `oyinlar` DISABLE KEYS */;
INSERT INTO `oyinlar` VALUES (1,1,1,2,5,'2025-10-15 19:30:00',3,1,'Tugagan'),(2,2,21,22,6,'2025-10-20 21:00:00',3,2,'Tugagan'),(3,3,41,42,4,'2025-10-22 20:45:00',2,1,'Tugagan'),(4,6,101,97,2,'2025-11-02 18:00:00',1,2,'Tugagan'),(5,1,3,6,5,'2026-12-06 20:00:00',2,1,'Tugagan'),(6,1,5,8,4,'2026-12-08 21:30:00',2,2,'Tugagan'),(7,1,2,3,5,'2026-12-19 20:30:00',NULL,NULL,'Rejalashtirilgan'),(8,1,6,1,6,'2026-12-21 21:30:00',NULL,NULL,'Rejalashtirilgan'),(9,1,4,7,5,'2026-12-26 19:00:00',NULL,NULL,'Rejalashtirilgan'),(10,2,24,25,6,'2026-12-07 22:00:00',2,0,'Tugagan'),(11,2,23,26,4,'2026-12-09 21:00:00',1,1,'Tugagan'),(12,2,22,24,4,'2026-12-20 23:00:00',NULL,NULL,'Rejalashtirilgan'),(13,2,25,21,6,'2026-12-22 22:00:00',NULL,NULL,'Rejalashtirilgan'),(14,2,27,28,5,'2026-12-27 20:00:00',NULL,NULL,'Rejalashtirilgan'),(15,3,43,50,4,'2026-12-06 22:45:00',1,0,'Tugagan'),(16,3,44,46,6,'2026-12-08 22:45:00',3,1,'Tugagan'),(17,3,42,43,4,'2026-12-19 22:45:00',NULL,NULL,'Rejalashtirilgan'),(18,3,50,41,5,'2026-12-21 22:45:00',NULL,NULL,'Rejalashtirilgan'),(19,3,46,47,6,'2026-12-28 22:45:00',NULL,NULL,'Rejalashtirilgan'),(20,4,63,65,4,'2026-12-05 21:30:00',3,1,'Tugagan'),(21,4,61,64,5,'2026-12-07 19:30:00',2,2,'Tugagan'),(22,4,62,66,6,'2026-12-11 22:30:00',2,1,'Tugagan'),(23,4,61,63,4,'2026-12-19 21:30:00',NULL,NULL,'Rejalashtirilgan'),(24,4,65,64,5,'2026-12-21 19:30:00',NULL,NULL,'Rejalashtirilgan'),(25,4,66,70,6,'2026-12-26 19:30:00',NULL,NULL,'Rejalashtirilgan'),(26,5,79,86,6,'2026-12-06 23:00:00',3,0,'Tugagan'),(27,5,80,84,4,'2026-12-08 21:00:00',2,1,'Tugagan'),(28,5,82,85,6,'2026-12-10 23:00:00',1,1,'Tugagan'),(29,5,80,79,6,'2026-12-20 23:00:00',NULL,NULL,'Rejalashtirilgan'),(30,5,86,84,4,'2026-12-22 23:00:00',NULL,NULL,'Rejalashtirilgan'),(31,5,82,83,5,'2026-12-27 21:00:00',NULL,NULL,'Rejalashtirilgan'),(32,6,99,102,1,'2026-12-05 18:00:00',2,1,'Tugagan'),(33,6,98,100,3,'2026-12-09 17:30:00',1,1,'Tugagan'),(34,6,97,99,1,'2026-12-18 18:00:00',NULL,NULL,'Rejalashtirilgan'),(35,6,101,102,2,'2026-12-20 18:00:00',NULL,NULL,'Rejalashtirilgan'),(36,6,103,112,3,'2026-12-24 17:00:00',NULL,NULL,'Rejalashtirilgan');
/*!40000 ALTER TABLE `oyinlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turnir_jadvali`
--

DROP TABLE IF EXISTS `turnir_jadvali`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turnir_jadvali` (
  `id` int NOT NULL AUTO_INCREMENT,
  `liga_id` int NOT NULL,
  `jamoa_id` int NOT NULL,
  `oyinlarsoni` int DEFAULT '0',
  `galaba` int DEFAULT '0',
  `durang` int DEFAULT '0',
  `maglubiyat` int DEFAULT '0',
  `urilgan_gol` int DEFAULT '0',
  `otkazilgan_gol` int DEFAULT '0',
  `toflar_farqi` int DEFAULT '0',
  `ochko` int DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jamoa_id` (`jamoa_id`),
  KEY `liga_id` (`liga_id`),
  CONSTRAINT `turnir_jadvali_ibfk_1` FOREIGN KEY (`liga_id`) REFERENCES `ligalar` (`id`) ON DELETE CASCADE,
  CONSTRAINT `turnir_jadvali_ibfk_2` FOREIGN KEY (`jamoa_id`) REFERENCES `jamoalar` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turnir_jadvali`
--

LOCK TABLES `turnir_jadvali` WRITE;
/*!40000 ALTER TABLE `turnir_jadvali` DISABLE KEYS */;
INSERT INTO `turnir_jadvali` VALUES (1,1,1,38,28,7,3,96,34,62,91),(2,1,2,38,28,5,5,91,29,62,89),(3,1,3,38,24,10,4,86,41,45,82),(4,1,4,38,20,8,10,76,61,15,68),(5,1,5,38,20,6,12,74,61,13,66),(6,1,6,38,18,9,11,77,63,14,63),(7,1,7,38,18,6,14,85,62,23,60),(8,1,8,38,18,6,14,57,58,-1,60),(9,1,9,38,14,10,14,60,74,-14,52),(10,1,10,38,13,10,15,57,58,-1,49),(11,1,11,38,12,12,14,55,62,-7,48),(12,1,12,38,13,9,16,54,67,-13,48),(13,1,13,38,13,8,17,55,61,-6,47),(14,1,14,38,13,7,18,50,65,-15,46),(15,1,15,38,13,9,16,40,51,-11,40),(16,1,16,38,10,9,19,56,65,-9,39),(17,1,17,38,9,9,20,49,67,-18,32),(18,1,18,38,8,8,22,41,69,-28,32),(19,1,19,38,6,10,22,39,78,-39,28),(20,1,20,38,5,9,24,35,82,-47,24),(21,2,21,38,29,8,1,87,26,61,95),(22,2,22,38,26,7,5,79,44,35,85),(23,2,23,38,25,6,7,85,46,39,81),(24,2,24,38,24,4,10,70,43,27,76),(25,2,25,38,19,11,8,61,37,24,68),(26,2,26,38,16,12,10,51,39,12,60),(27,2,27,38,14,15,9,48,45,3,57),(28,2,28,38,14,11,13,65,65,0,53),(29,2,29,38,13,10,15,40,45,-5,49),(30,2,30,38,12,10,16,36,46,-10,46),(31,2,31,38,12,9,17,45,56,-11,45),(32,2,32,38,10,13,15,42,54,-12,43),(33,2,33,38,10,11,17,46,57,-11,41),(34,2,34,38,10,11,17,48,54,-6,41),(35,2,35,38,8,16,14,33,44,-11,40),(36,2,36,38,10,10,18,33,47,-14,40),(37,2,37,38,8,14,16,29,48,-19,38),(38,2,38,38,8,12,18,32,52,-20,36),(39,2,39,38,7,10,21,30,60,-30,31),(40,2,40,38,5,11,22,28,66,-38,26),(41,3,41,38,29,7,2,89,22,67,94),(42,3,42,38,22,9,7,76,49,27,75),(43,3,43,38,19,14,5,54,31,23,71),(44,3,44,38,21,6,11,72,42,30,69),(45,3,45,38,18,14,6,54,32,22,68),(46,3,46,38,18,9,11,65,46,19,63),(47,3,47,38,18,7,13,49,39,10,61),(48,3,48,38,17,9,12,61,46,15,60),(49,3,49,38,13,14,11,36,36,0,53),(50,3,50,38,13,14,11,55,48,7,53),(51,3,51,38,12,13,13,45,45,0,49),(52,3,52,38,11,12,15,39,51,-12,45),(53,3,53,38,9,11,18,38,51,-13,38),(54,3,54,38,8,14,16,32,54,-22,38),(55,3,55,38,6,19,13,37,53,-16,37),(56,3,56,38,8,12,18,42,68,-26,36),(57,3,57,38,9,9,20,29,54,-25,36),(58,3,58,38,7,12,19,35,58,-23,33),(59,3,59,38,6,13,19,31,62,-31,31),(60,3,60,38,5,11,22,27,65,-38,26),(61,4,61,34,28,6,0,89,24,65,90),(62,4,62,34,23,4,7,78,39,39,73),(63,4,63,34,23,3,8,94,45,49,72),(64,4,64,34,19,8,7,77,39,38,65),(65,4,65,34,18,9,7,68,43,25,63),(66,4,66,34,11,14,9,51,50,1,47),(67,4,67,34,13,7,14,66,66,0,46),(68,4,68,34,10,12,12,50,55,-5,42),(69,4,69,34,11,9,14,48,54,-6,42),(70,4,70,34,11,9,14,45,58,-13,42),(71,4,71,34,10,9,15,50,60,-10,39),(72,4,72,34,10,7,17,41,56,-15,37),(73,4,73,34,7,14,13,39,51,-12,35),(74,4,74,34,7,13,14,56,67,-11,34),(75,4,75,34,9,6,19,33,58,-25,33),(76,4,76,34,7,12,15,42,74,-32,33),(77,4,77,34,6,10,18,32,60,-28,28),(78,4,78,34,5,8,21,30,68,-38,23),(79,5,79,34,22,10,2,81,33,48,76),(80,5,80,34,20,7,7,68,42,26,67),(81,5,81,34,17,10,7,53,34,19,61),(82,5,82,34,16,11,7,52,34,18,59),(83,5,83,34,15,10,9,40,29,11,55),(84,5,84,34,16,5,13,61,55,6,53),(85,5,85,34,15,6,13,45,37,8,51),(86,5,86,34,13,11,10,52,41,11,50),(87,5,87,34,13,8,13,42,47,-5,47),(88,5,88,34,12,10,12,53,46,7,46),(89,5,89,34,11,10,13,42,46,-4,43),(90,5,90,34,10,12,12,43,48,-5,41),(91,5,91,34,10,9,15,38,50,-12,39),(92,5,92,34,9,6,19,30,55,-25,33),(93,5,93,34,7,11,16,34,45,-11,32),(94,5,94,34,7,10,17,31,54,-23,31),(95,5,95,34,6,11,17,28,56,-28,29),(96,5,96,34,5,9,20,26,62,-36,24),(97,6,97,26,17,7,2,45,17,28,58),(98,6,98,26,15,6,5,41,23,18,51),(99,6,99,26,14,8,4,40,20,20,50),(100,6,100,26,14,6,6,44,28,16,48),(101,6,101,26,13,7,6,42,27,15,46),(102,6,102,26,12,7,7,33,22,11,43),(103,6,103,26,10,8,8,35,32,3,38),(104,6,104,26,9,7,10,36,37,-1,34),(105,6,105,26,8,8,10,27,30,-3,32),(106,6,106,26,7,9,10,27,34,-7,30),(107,6,107,26,6,9,11,28,38,-10,27),(108,6,108,26,5,7,14,22,41,-19,22),(109,6,109,26,3,10,13,21,38,-17,19),(110,6,110,26,4,5,17,24,48,-24,17),(111,6,112,26,5,7,14,24,41,-17,22);
/*!40000 ALTER TABLE `turnir_jadvali` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `view_jamoalar_va_murabbiylar`
--

DROP TABLE IF EXISTS `view_jamoalar_va_murabbiylar`;
/*!50001 DROP VIEW IF EXISTS `view_jamoalar_va_murabbiylar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_jamoalar_va_murabbiylar` AS SELECT 
 1 AS `jamoa`,
 1 AS `liga`,
 1 AS `davlat`,
 1 AS `shahar`,
 1 AS `stadion`,
 1 AS `murabbiy`,
 1 AS `murabbiy_millati`,
 1 AS `murabbiy_tugilgan_kuni`,
 1 AS `ochko`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_kuchli_15_talik_kubok`
--

DROP TABLE IF EXISTS `view_kuchli_15_talik_kubok`;
/*!50001 DROP VIEW IF EXISTS `view_kuchli_15_talik_kubok`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_kuchli_15_talik_kubok` AS SELECT 
 1 AS `jamoa`,
 1 AS `liga`,
 1 AS `davlat`,
 1 AS `murabbiy`,
 1 AS `oyinlar`,
 1 AS `galaba`,
 1 AS `durang`,
 1 AS `maglubiyat`,
 1 AS `toflar_farqi`,
 1 AS `ochko`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `yosh_futbolchilar`
--

DROP TABLE IF EXISTS `yosh_futbolchilar`;
/*!50001 DROP VIEW IF EXISTS `yosh_futbolchilar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `yosh_futbolchilar` AS SELECT 
 1 AS `id`,
 1 AS `jamoa_id`,
 1 AS `ism`,
 1 AS `familiya`,
 1 AS `pozitsiya`,
 1 AS `raqam`,
 1 AS `millati`,
 1 AS `tugilgan_kuni`,
 1 AS `narxi_eur`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'futbol_chempionati'
--
/*!50003 DROP PROCEDURE IF EXISTS `futbolchi2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `futbolchi2`()
select upper(ism) as ism, lower(pozitsiya) as pozitsiya, familiya, year(tugilgan_kuni) as yil from futbolchilar where year(tugilgan_kuni) > 2005 ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `futbolchi3` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp866 */ ;
/*!50003 SET character_set_results = cp866 */ ;
/*!50003 SET collation_connection  = cp866_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `futbolchi3`(in x int)
select upper(ism) as ism, lower(pozitsiya) as pozitsiya, familiya, year(tugilgan_kuni) as yil from futbolchilar where year(tugilgan_kuni) > x ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `futbol_chempionati`
--

USE `futbol_chempionati`;

--
-- Final view structure for view `view_jamoalar_va_murabbiylar`
--

/*!50001 DROP VIEW IF EXISTS `view_jamoalar_va_murabbiylar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_jamoalar_va_murabbiylar` AS select `j`.`nomi` AS `jamoa`,`l`.`nomi` AS `liga`,`l`.`davlat` AS `davlat`,`j`.`shahar` AS `shahar`,`j`.`stadion` AS `stadion`,concat(`m`.`ism`,' ',`m`.`familiya`) AS `murabbiy`,`m`.`millati` AS `murabbiy_millati`,`m`.`tugilgan_kuni` AS `murabbiy_tugilgan_kuni`,`t`.`ochko` AS `ochko` from (((`jamoalar` `j` join `ligalar` `l` on((`j`.`liga_id` = `l`.`id`))) left join `murabbiylar` `m` on((`j`.`id` = `m`.`jamoa_id`))) join `turnir_jadvali` `t` on((`j`.`id` = `t`.`jamoa_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_kuchli_15_talik_kubok`
--

/*!50001 DROP VIEW IF EXISTS `view_kuchli_15_talik_kubok`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_kuchli_15_talik_kubok` AS select `j`.`nomi` AS `jamoa`,`l`.`nomi` AS `liga`,`l`.`davlat` AS `davlat`,concat(`m`.`ism`,' ',`m`.`familiya`) AS `murabbiy`,`t`.`oyinlarsoni` AS `oyinlar`,`t`.`galaba` AS `galaba`,`t`.`durang` AS `durang`,`t`.`maglubiyat` AS `maglubiyat`,`t`.`toflar_farqi` AS `toflar_farqi`,`t`.`ochko` AS `ochko` from (((`turnir_jadvali` `t` join `jamoalar` `j` on((`t`.`jamoa_id` = `j`.`id`))) join `ligalar` `l` on((`t`.`liga_id` = `l`.`id`))) left join `murabbiylar` `m` on((`j`.`id` = `m`.`jamoa_id`))) order by `t`.`ochko` desc,`t`.`toflar_farqi` desc limit 15 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `yosh_futbolchilar`
--

/*!50001 DROP VIEW IF EXISTS `yosh_futbolchilar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp866 */;
/*!50001 SET character_set_results     = cp866 */;
/*!50001 SET collation_connection      = cp866_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `yosh_futbolchilar` AS select `futbolchilar`.`id` AS `id`,`futbolchilar`.`jamoa_id` AS `jamoa_id`,`futbolchilar`.`ism` AS `ism`,`futbolchilar`.`familiya` AS `familiya`,`futbolchilar`.`pozitsiya` AS `pozitsiya`,`futbolchilar`.`raqam` AS `raqam`,`futbolchilar`.`millati` AS `millati`,`futbolchilar`.`tugilgan_kuni` AS `tugilgan_kuni`,`futbolchilar`.`narxi_eur` AS `narxi_eur` from `futbolchilar` where ((year(curdate()) - year(`futbolchilar`.`tugilgan_kuni`)) between 19 and 25) */;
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

-- Dump completed on 2026-12-15  0:12:57

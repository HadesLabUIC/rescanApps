-- MySQL dump 10.13  Distrib 5.7.33, for Linux (x86_64)
--
-- Host: localhost    Database: hotcrp_db
-- ------------------------------------------------------
-- Server version	5.7.33

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE IF NOT EXISTS `hotcrp_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `hotcrp_db`;

--
-- Table structure for table `ActionLog`
--

DROP TABLE IF EXISTS `ActionLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ActionLog` (
  `logId` int(11) NOT NULL AUTO_INCREMENT,
  `contactId` int(11) NOT NULL,
  `destContactId` int(11) NOT NULL DEFAULT '0',
  `paperId` int(11) DEFAULT NULL,
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ipaddr` varbinary(39) DEFAULT NULL,
  `action` varbinary(4096) NOT NULL,
  PRIMARY KEY (`logId`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ActionLog`
--

LOCK TABLES `ActionLog` WRITE;
/*!40000 ALTER TABLE `ActionLog` DISABLE KEYS */;
INSERT INTO `ActionLog` VALUES (1,1,1,NULL,'2021-04-05 12:42:12',_binary '172.21.0.1',_binary 'Created account'),(2,1,1,NULL,'2021-04-05 12:42:12',_binary '172.21.0.1',_binary 'Added as sysadmin'),(3,1,1,NULL,'2021-04-05 12:43:38',_binary '172.21.0.1',_binary 'Added as pc'),(4,1,1,NULL,'2021-04-05 12:43:38',_binary '172.21.0.1',_binary 'Added as chair'),(5,1,1,NULL,'2021-04-05 12:45:54',_binary '172.21.0.1',_binary 'Updated settings opt.shortName, opt.longName, opt.contactName, opt.contactEmail'),(6,2,2,NULL,'2021-04-05 12:46:48',_binary '172.21.0.1',_binary 'Created account'),(7,1,1,NULL,'2021-04-05 12:49:57',_binary '172.21.0.1',_binary 'Updated settings sub_open, sub_freeze, pc_seeall'),(8,2,2,1,'2021-04-05 12:52:55',_binary '172.21.0.1',_binary 'Submitted title, abstract, authors, collaborators, pc_conflicts, contacts, submission'),(9,2,2,1,'2021-04-05 12:53:20',_binary '172.21.0.1',_binary 'Updated authors, contacts'),(10,2,2,1,'2021-04-05 12:53:25',_binary '172.21.0.1',_binary 'Submitted status'),(11,1,1,1,'2021-04-05 12:55:02',_binary '172.21.0.1',_binary 'Review 1 submitted OveMer, RevExp, PapSum, ComAut, ComPC');
/*!40000 ALTER TABLE `ActionLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Capability`
--

DROP TABLE IF EXISTS `Capability`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Capability` (
  `capabilityType` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `paperId` int(11) NOT NULL,
  `timeExpires` bigint(11) NOT NULL,
  `salt` varbinary(255) NOT NULL,
  `data` varbinary(4096) DEFAULT NULL,
  PRIMARY KEY (`salt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Capability`
--

LOCK TABLES `Capability` WRITE;
/*!40000 ALTER TABLE `Capability` DISABLE KEYS */;
/*!40000 ALTER TABLE `Capability` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ContactInfo`
--

DROP TABLE IF EXISTS `ContactInfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ContactInfo` (
  `contactId` int(11) NOT NULL AUTO_INCREMENT,
  `firstName` varbinary(120) NOT NULL DEFAULT '',
  `lastName` varbinary(120) NOT NULL DEFAULT '',
  `unaccentedName` varbinary(240) NOT NULL DEFAULT '',
  `email` varchar(120) NOT NULL,
  `preferredEmail` varchar(120) DEFAULT NULL,
  `affiliation` varbinary(2048) NOT NULL DEFAULT '',
  `phone` varbinary(64) DEFAULT NULL,
  `country` varbinary(256) DEFAULT NULL,
  `password` varbinary(2048) NOT NULL,
  `passwordTime` bigint(11) NOT NULL DEFAULT '0',
  `passwordUseTime` bigint(11) NOT NULL DEFAULT '0',
  `collaborators` varbinary(8192) DEFAULT NULL,
  `creationTime` bigint(11) NOT NULL DEFAULT '0',
  `updateTime` bigint(11) NOT NULL DEFAULT '0',
  `lastLogin` bigint(11) NOT NULL DEFAULT '0',
  `defaultWatch` int(11) NOT NULL DEFAULT '2',
  `roles` tinyint(1) NOT NULL DEFAULT '0',
  `disabled` tinyint(1) NOT NULL DEFAULT '0',
  `contactTags` varbinary(4096) DEFAULT NULL,
  `birthday` int(11) DEFAULT NULL,
  `gender` varbinary(24) DEFAULT NULL,
  `data` varbinary(32767) DEFAULT NULL,
  PRIMARY KEY (`contactId`),
  UNIQUE KEY `email` (`email`),
  KEY `roles` (`roles`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ContactInfo`
--

LOCK TABLES `ContactInfo` WRITE;
/*!40000 ALTER TABLE `ContactInfo` DISABLE KEYS */;
INSERT INTO `ContactInfo` VALUES (1,_binary 'Jack',_binary 'Russel',_binary 'Jack Russel','admin@example.com',NULL,_binary 'IDCS',NULL,_binary 'United States of America',_binary ' $$2y$10$6XdX2OaHOhQr/sSYcwYvj.q7IZZagufOyVlCb87Bin82TT4HWWq8O',1617626618,1617627217,'',1617626532,1617626618,1617627302,0,7,0,'',NULL,NULL,NULL),(2,_binary 'Marika',_binary 'Smith',_binary 'Marika Smith','user123@example.com',NULL,_binary 'POOPS',NULL,'',_binary ' $$2y$10$6oCGyhYsmLaCLcmX1aO2qeXp3GPa6j6LuqAMH6h9GqVKpDPKTBfdy',1617626929,1617627013,'',1617626808,1617626929,1617627205,2,0,0,'',NULL,NULL,NULL);
/*!40000 ALTER TABLE `ContactInfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DeletedContactInfo`
--

DROP TABLE IF EXISTS `DeletedContactInfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `DeletedContactInfo` (
  `contactId` int(11) NOT NULL,
  `firstName` varbinary(120) NOT NULL,
  `lastName` varbinary(120) NOT NULL,
  `unaccentedName` varbinary(240) NOT NULL,
  `email` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DeletedContactInfo`
--

LOCK TABLES `DeletedContactInfo` WRITE;
/*!40000 ALTER TABLE `DeletedContactInfo` DISABLE KEYS */;
/*!40000 ALTER TABLE `DeletedContactInfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DocumentLink`
--

DROP TABLE IF EXISTS `DocumentLink`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `DocumentLink` (
  `paperId` int(11) NOT NULL,
  `linkId` int(11) NOT NULL,
  `linkType` int(11) NOT NULL,
  `documentId` int(11) NOT NULL,
  PRIMARY KEY (`paperId`,`linkId`,`linkType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DocumentLink`
--

LOCK TABLES `DocumentLink` WRITE;
/*!40000 ALTER TABLE `DocumentLink` DISABLE KEYS */;
/*!40000 ALTER TABLE `DocumentLink` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FilteredDocument`
--

DROP TABLE IF EXISTS `FilteredDocument`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `FilteredDocument` (
  `inDocId` int(11) NOT NULL,
  `filterType` int(11) NOT NULL,
  `outDocId` int(11) NOT NULL,
  `createdAt` bigint(11) NOT NULL,
  PRIMARY KEY (`inDocId`,`filterType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FilteredDocument`
--

LOCK TABLES `FilteredDocument` WRITE;
/*!40000 ALTER TABLE `FilteredDocument` DISABLE KEYS */;
/*!40000 ALTER TABLE `FilteredDocument` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Formula`
--

DROP TABLE IF EXISTS `Formula`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Formula` (
  `formulaId` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `heading` varchar(200) NOT NULL DEFAULT '',
  `headingTitle` varbinary(4096) NOT NULL,
  `expression` varbinary(4096) NOT NULL,
  `createdBy` int(11) NOT NULL DEFAULT '0',
  `timeModified` bigint(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`formulaId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Formula`
--

LOCK TABLES `Formula` WRITE;
/*!40000 ALTER TABLE `Formula` DISABLE KEYS */;
/*!40000 ALTER TABLE `Formula` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MailLog`
--

DROP TABLE IF EXISTS `MailLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `MailLog` (
  `mailId` int(11) NOT NULL AUTO_INCREMENT,
  `recipients` varbinary(200) NOT NULL,
  `q` varbinary(4096) DEFAULT NULL,
  `t` varbinary(200) DEFAULT NULL,
  `paperIds` blob,
  `cc` blob,
  `replyto` blob,
  `subject` blob,
  `emailBody` blob,
  `fromNonChair` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`mailId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MailLog`
--

LOCK TABLES `MailLog` WRITE;
/*!40000 ALTER TABLE `MailLog` DISABLE KEYS */;
/*!40000 ALTER TABLE `MailLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Paper`
--

DROP TABLE IF EXISTS `Paper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Paper` (
  `paperId` int(11) NOT NULL AUTO_INCREMENT,
  `title` varbinary(512) DEFAULT NULL,
  `authorInformation` varbinary(8192) DEFAULT NULL,
  `abstract` varbinary(16384) DEFAULT NULL,
  `collaborators` varbinary(8192) DEFAULT NULL,
  `timeSubmitted` bigint(11) NOT NULL DEFAULT '0',
  `timeWithdrawn` bigint(11) NOT NULL DEFAULT '0',
  `timeFinalSubmitted` bigint(11) NOT NULL DEFAULT '0',
  `timeModified` bigint(11) NOT NULL DEFAULT '0',
  `paperStorageId` int(11) NOT NULL DEFAULT '0',
  `sha1` varbinary(64) NOT NULL DEFAULT '',
  `finalPaperStorageId` int(11) NOT NULL DEFAULT '0',
  `blind` tinyint(1) NOT NULL DEFAULT '1',
  `outcome` tinyint(1) NOT NULL DEFAULT '0',
  `leadContactId` int(11) NOT NULL DEFAULT '0',
  `shepherdContactId` int(11) NOT NULL DEFAULT '0',
  `managerContactId` int(11) NOT NULL DEFAULT '0',
  `capVersion` int(1) NOT NULL DEFAULT '0',
  `size` int(11) NOT NULL DEFAULT '0',
  `mimetype` varbinary(80) NOT NULL DEFAULT '',
  `timestamp` bigint(11) NOT NULL DEFAULT '0',
  `pdfFormatStatus` bigint(11) NOT NULL DEFAULT '0',
  `withdrawReason` varbinary(1024) DEFAULT NULL,
  `paperFormat` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`paperId`),
  KEY `timeSubmitted` (`timeSubmitted`),
  KEY `leadContactId` (`leadContactId`),
  KEY `shepherdContactId` (`shepherdContactId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Paper`
--

LOCK TABLES `Paper` WRITE;
/*!40000 ALTER TABLE `Paper` DISABLE KEYS */;
INSERT INTO `Paper` VALUES (1,_binary 'Awesome Web Security Paper',_binary 'Marika	Smith	user123@example.com	POOPS\nArgyris	Green	user456@example.com	SuKS\n',_binary 'This is our paper\'s super duper abstract!','',1617627205,0,0,1617627205,2,_binary 'sha2-=˜ù4´º©ìÁúπDa¡â5Ç`Mh2öA˝K\ÏÖÊ≠¥',0,1,0,0,0,0,0,13264,_binary 'application/pdf',1617627175,0,NULL,NULL);
/*!40000 ALTER TABLE `Paper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperComment`
--

DROP TABLE IF EXISTS `PaperComment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperComment` (
  `paperId` int(11) NOT NULL,
  `commentId` int(11) NOT NULL AUTO_INCREMENT,
  `contactId` int(11) NOT NULL,
  `timeModified` bigint(11) NOT NULL,
  `timeNotified` bigint(11) NOT NULL DEFAULT '0',
  `timeDisplayed` bigint(11) NOT NULL DEFAULT '0',
  `comment` varbinary(32767) DEFAULT NULL,
  `commentType` int(11) NOT NULL DEFAULT '0',
  `replyTo` int(11) NOT NULL,
  `paperStorageId` int(11) NOT NULL DEFAULT '0',
  `ordinal` int(11) NOT NULL DEFAULT '0',
  `authorOrdinal` int(11) NOT NULL DEFAULT '0',
  `commentTags` varbinary(1024) DEFAULT NULL,
  `commentRound` int(11) NOT NULL DEFAULT '0',
  `commentFormat` tinyint(1) DEFAULT NULL,
  `commentOverflow` longblob,
  PRIMARY KEY (`paperId`,`commentId`),
  UNIQUE KEY `commentId` (`commentId`),
  KEY `contactId` (`contactId`),
  KEY `timeModifiedContact` (`timeModified`,`contactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperComment`
--

LOCK TABLES `PaperComment` WRITE;
/*!40000 ALTER TABLE `PaperComment` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperComment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperConflict`
--

DROP TABLE IF EXISTS `PaperConflict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperConflict` (
  `paperId` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `conflictType` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`contactId`,`paperId`),
  KEY `paperId` (`paperId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperConflict`
--

LOCK TABLES `PaperConflict` WRITE;
/*!40000 ALTER TABLE `PaperConflict` DISABLE KEYS */;
INSERT INTO `PaperConflict` VALUES (1,1,2),(1,2,10);
/*!40000 ALTER TABLE `PaperConflict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperOption`
--

DROP TABLE IF EXISTS `PaperOption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperOption` (
  `paperId` int(11) NOT NULL,
  `optionId` int(11) NOT NULL,
  `value` bigint(11) NOT NULL DEFAULT '0',
  `data` varbinary(32767) DEFAULT NULL,
  `dataOverflow` longblob,
  PRIMARY KEY (`paperId`,`optionId`,`value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperOption`
--

LOCK TABLES `PaperOption` WRITE;
/*!40000 ALTER TABLE `PaperOption` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperOption` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperReview`
--

DROP TABLE IF EXISTS `PaperReview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperReview` (
  `paperId` int(11) NOT NULL,
  `reviewId` int(11) NOT NULL AUTO_INCREMENT,
  `contactId` int(11) NOT NULL,
  `reviewToken` int(11) NOT NULL DEFAULT '0',
  `reviewType` tinyint(1) NOT NULL DEFAULT '0',
  `reviewRound` int(1) NOT NULL DEFAULT '0',
  `requestedBy` int(11) NOT NULL DEFAULT '0',
  `timeRequested` bigint(11) NOT NULL DEFAULT '0',
  `timeRequestNotified` bigint(11) NOT NULL DEFAULT '0',
  `reviewBlind` tinyint(1) NOT NULL DEFAULT '1',
  `reviewModified` bigint(1) NOT NULL DEFAULT '0',
  `reviewAuthorModified` bigint(1) DEFAULT NULL,
  `reviewSubmitted` bigint(1) DEFAULT NULL,
  `reviewNotified` bigint(1) DEFAULT NULL,
  `reviewAuthorNotified` bigint(11) NOT NULL DEFAULT '0',
  `reviewAuthorSeen` bigint(1) DEFAULT NULL,
  `reviewOrdinal` int(1) NOT NULL DEFAULT '0',
  `timeDisplayed` bigint(11) NOT NULL DEFAULT '0',
  `timeApprovalRequested` bigint(11) NOT NULL DEFAULT '0',
  `reviewEditVersion` int(1) NOT NULL DEFAULT '0',
  `reviewNeedsSubmit` tinyint(1) NOT NULL DEFAULT '1',
  `reviewWordCount` int(11) DEFAULT NULL,
  `reviewFormat` tinyint(1) DEFAULT NULL,
  `overAllMerit` tinyint(1) NOT NULL DEFAULT '0',
  `reviewerQualification` tinyint(1) NOT NULL DEFAULT '0',
  `novelty` tinyint(1) NOT NULL DEFAULT '0',
  `technicalMerit` tinyint(1) NOT NULL DEFAULT '0',
  `interestToCommunity` tinyint(1) NOT NULL DEFAULT '0',
  `longevity` tinyint(1) NOT NULL DEFAULT '0',
  `grammar` tinyint(1) NOT NULL DEFAULT '0',
  `likelyPresentation` tinyint(1) NOT NULL DEFAULT '0',
  `suitableForShort` tinyint(1) NOT NULL DEFAULT '0',
  `potential` tinyint(4) NOT NULL DEFAULT '0',
  `fixability` tinyint(4) NOT NULL DEFAULT '0',
  `tfields` longblob,
  `sfields` varbinary(2048) DEFAULT NULL,
  PRIMARY KEY (`paperId`,`reviewId`),
  UNIQUE KEY `reviewId` (`reviewId`),
  KEY `contactId` (`contactId`),
  KEY `reviewType` (`reviewType`),
  KEY `reviewRound` (`reviewRound`),
  KEY `requestedBy` (`requestedBy`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperReview`
--

LOCK TABLES `PaperReview` WRITE;
/*!40000 ALTER TABLE `PaperReview` DISABLE KEYS */;
INSERT INTO `PaperReview` VALUES (1,1,1,0,2,0,1,0,0,1,1617627302,1617627302,1617627302,1617627302,0,NULL,0,1617627302,0,0,0,7,NULL,3,4,0,0,0,0,0,0,0,0,0,_binary '{\"t01\":\"It sucks but it passes\\n\",\"t02\":\"Cool work.\\n\",\"t03\":\"This is literally crap; reject.\\n\"}',NULL);
/*!40000 ALTER TABLE `PaperReview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperReviewPreference`
--

DROP TABLE IF EXISTS `PaperReviewPreference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperReviewPreference` (
  `paperId` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `preference` int(4) NOT NULL DEFAULT '0',
  `expertise` int(4) DEFAULT NULL,
  PRIMARY KEY (`paperId`,`contactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperReviewPreference`
--

LOCK TABLES `PaperReviewPreference` WRITE;
/*!40000 ALTER TABLE `PaperReviewPreference` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperReviewPreference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperReviewRefused`
--

DROP TABLE IF EXISTS `PaperReviewRefused`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperReviewRefused` (
  `paperId` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `requestedBy` int(11) NOT NULL,
  `reason` varbinary(32767) DEFAULT NULL,
  PRIMARY KEY (`paperId`,`contactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperReviewRefused`
--

LOCK TABLES `PaperReviewRefused` WRITE;
/*!40000 ALTER TABLE `PaperReviewRefused` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperReviewRefused` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperStorage`
--

DROP TABLE IF EXISTS `PaperStorage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperStorage` (
  `paperId` int(11) NOT NULL,
  `paperStorageId` int(11) NOT NULL AUTO_INCREMENT,
  `timestamp` bigint(11) NOT NULL,
  `mimetype` varbinary(80) NOT NULL DEFAULT '',
  `paper` longblob,
  `compression` tinyint(1) NOT NULL DEFAULT '0',
  `sha1` varbinary(64) NOT NULL DEFAULT '',
  `documentType` int(3) NOT NULL DEFAULT '0',
  `filename` varbinary(255) DEFAULT NULL,
  `infoJson` varbinary(32768) DEFAULT NULL,
  `size` bigint(11) DEFAULT NULL,
  `filterType` int(3) DEFAULT NULL,
  `originalStorageId` int(11) DEFAULT NULL,
  `inactive` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`paperId`,`paperStorageId`),
  UNIQUE KEY `paperStorageId` (`paperStorageId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperStorage`
--

LOCK TABLES `PaperStorage` WRITE;
/*!40000 ALTER TABLE `PaperStorage` DISABLE KEYS */;
INSERT INTO `PaperStorage` VALUES (0,1,0,_binary 'text/plain','',0,_binary '\⁄9£\Ó^kK\r2Uø\Ôï`êØ\ÿ	',0,NULL,NULL,0,NULL,NULL,0),(1,2,1617627175,_binary 'application/pdf',_binary '%PDF-1.4\n%√§√º√∂√ü\n2 0 obj\n<</Length 3 0 R/Filter/FlateDecode>>\nstream\nxú=é\À\n1E˜˘äªvì∂\È¥0\Ë~†\‡¯\0Ç≥ôﬂ∑≠édì{r\"X\È\rÅ∞¬≤±G\n\ \À\ró^\ﬂY≠\ÂAS!ãú0X™rπbVhl˝£®8Ò\‚(O≤vNö3J\Ë$o\—z6\Î\Ê–°w\Ï˛ö$…ùj®O˝\ËQ¶\ŒNÖföÒÀí(\n\nendstream\nendobj\n\n3 0 obj\n134\nendobj\n\n5 0 obj\n<</Length 6 0 R/Filter/FlateDecode/Length1 23164>>\nstream\nxú\Ì|y|[’ïˇπ˜=-vº»ªºE\œQº*^\‚\ÿq\ÀÒBR7â;\‘§±,+±äm)ñ\⁄&a+`ñÜai)L1¥\Ïm#\Àú\Ze∫\ÃP\“a\⁄\“NÚk°îñ¸\ t(eZb˝æ˜\Íy#Åig~¸>ü_§\‹w\œ=˜l˜ús\œ}Oäy(ÅëBN˜†Àø$13ïà˛âà•∫˜µ?‹ûµi\"”ö\›˛=É_xÚ\ﬂ\Ô#ä\À#2¸t\œ¿˛\›Ôüæ\ŸJîÙ.Q¸{˝W\ﬂ#üy4ô(˚m\»X\Ÿƒ•\”Wõàr ÉñˆØ\Ë2Æ≠\ƒx\∆U>∑\Î∞\ÂZ\–\Á\\ÅqŒ†\Î\nˇ,/ﬁÅ±6\‰\ZÙlT{3\∆Gâ*\Î¸æ@ßT%\⁄(\‰k˛aè?yK\…&¢O$Y|¿1º\≈cfcÆ®£\…øà˛ø|éSûlSûZDà[Ùıô6Ìçæ.\ÊD\œg\Â«ö˛ä\–7Ëß¨Ñi4¡˛LYÙ>\Àf\Ài#©Ù\'d\À:KwR:u\“],ïñR&mßçLçÉnf˜D˜Eﬂ¢ã\Ë\Ô\ËÅ\ËS\Ï\Í\Ëcòˇ\"˝Ω˛MeTGõAøù<ÙñÚuGøBf∫û\—Z\⁄\∆2\…E?¡˚è∞\·v∫Éæ\Õ>}Z\”\Èj»´ßFjå>˝Ä\ \Ëfı∞·ï∏\'\Ë6:¡åQw\‘Kãi	çrGÙ\'\—◊®à∫\ÈkÙ\r\ÿ\‰`S\Í*†\À\È:˙2\ÀV˛–ùÙuöf	|ß\“d8	M\È\Z¢\Z•\«\Ë,ïµ^1º˝lÙM2R\Zï¿&/Ω\≈j\Ÿ&˛†ö]˝9]J\«\Ë{XØxO©ó™.ùnà˛}Ù9 †ßX<{ö=k®6\‹zˆ™\Ë˝\—o!#ãh9<≤zz\È\ZzñæOˇN\‡£iu@Û,üi¨ˇ	\œ\Ê¯\Âe™¿jw\¬\⁄\›GaD\‰8ù†g\‡õ•\”ÙKgπ\Ï¨ó\›\∆˛¿xIπG9™¸ã\ \‘G\·o;\¬GAzêû\ƒ~~ë^b»Øb\Ì\Ï3\Ã«æ\ƒ˛ûù\Êa˛6ˇìjVØQˇ¢û5Müû˛KtsÙèd•˙$]I\·€Ø\—•“è\ÈÙÙ≥∞U¨ü\›\œ\¬\Ï4{õ\«Ò%|˜Ûª¯É¸õ\ f\Â6\ÂYµV]Ø^Ææ®˛\‹\√M&ói˙Éá¶oü˛\ÊÙè¢OEÑ\‹IÇ¸\"jÖGØBV<H\'\ÈeHˇΩJø˘˘k\Ÿˆih	∞\ÿ\Ïõ\Ïˆ#ˆ[¨í\‰{	_Àõ°\’«á·ß´˘\Ì¸h	\ÔS¸\Á¸U˛;˛G≈†,QV*{ï˚ï∞2©úR~≠Z\‘\"µB]ÆnQw®QD¶\⁄p±°\√à\·q\√sÜwåı\∆>£\ﬂ¯\”’¶k\Õˇt∂\Ï\ÏøM\”tˇtxzπkF&]	O|ï@\ﬁE~\0è˛ü¶wÖV¿äa˜j\÷\ \⁄\ÿ&ˆ)vÛ∞´\Ÿı\Ï\Ôÿó\Ÿ=\Ïˆ-¨\0k\‡&\ÿ\Ó\‡çºÉª∏á_ÀØ\Á∑£x\Á\ﬂ\Á?\·Ø3∞<K±+eπ≤QŸ°\\™a\rA\ÂÄr-<{õÚòÚíÚ≤Ú¶Ú\Â¢ñ•.VC\Íï\Í\›\Í\√\ÍQıGÜO\ZÒ~¿p\“0e¯ë\·\√Fn\Ã1\Ê+çü1>b¸•\…hZij7\›h˙\”ò˝,èï¡rm~µ\‡\ŸÿÉã˘c<]=\»\Œ\0ë\œTJ\∆\ àCv\≈PÉ2ç∏$âyÿñ¡≥\’4¡it™a\Ÿ	™e/\–A#WPâ\’\”aø\‡ß\’\Á˘EÙc\÷√≤’áï!\√x=éjtò?\ÕO∞ıtî\◊ÛK¯Ω\n±7\ÿ#ÙÚ˝\n∫É]\ŒÙ8;\√÷∞œ≥:vê˛Ög*\ÏZ™è>¿U\«6≤w\–Uj}˙\„´ [Mø†∑¶ø™&™üC}ö§ª\—o\–k\ÏQ˙33D\ﬂFuSPç\\®27#ﬂØ#Qıvbü\ƒ~\ÃF0æDG≈âb™3ÆSØ§w\Ë?\È-\√qd\‘zT\“7ßΩ\ÍW\’_E\Î¢\Â\ÿa\ÿeÙˆ]?]åÛ≤\‰å\≈\Ë2\ÏÙx‘íj\Ï\Ív\⁄A}ÙyTΩ€¢\·\ËΩ\—k¢˚£>˙G˛ô-cfc\ÿì‡®ß\Ô\·˝E˙ª	˚\‚ˇ\ﬁ)0\›GSÙ[feÖ¨\Z˚\·åaü\·∞\·1\√Q√∑\r/\Zó\√\€\◊\“=\»\Ë_\"õ\„±7˝à~Kbf\ƒ&õñQ\r\Ï]€ªhÄw+\œP\À!?ˆl	\Í¯z}%Hπ\Zﬁª˚˘\ÏçwP\'.£o\”+å≥,¨\»\r˝f\»iÉüwÅ˙!D\Z6L™v˝\ÎNb´x˙úêt™\÷l˙˝\ZﬁéJªñ°.4≥K \ÎOÙ)ÍÉÜï\‘\Œ\∆Å\'i5*k≥ÚO˜Rf°ıl	˚:¯z∞Cì(üV~\≈8-õ\ﬁ]≈Ω\ 38c¢¿è\·Ù •ã\ÿ^Xëåuú•∂Öjß∑¡ÜóâúçùŒÜu’Ø]≥zU]mÕä\Í\ÂUï\Â\Àe•%\≈EÖK\ÌK\n4\€\‚¸º‹úlkVfFzZjä%9)1aQ|ú\Ÿd4®\ng¥¨\≈\ﬁ⁄£Öãz\¬jë}√Ür1∂ªÄp\ÕCÙÑ5†Z“ÑµI¶-§tÇr˜á(ù1J\Á,%≥hıT_æLk±k\·õ\Ì\⁄$€±µ-\Õˆn-|F¬õ$|X¬âÄ\n¿†µX˚õµ0\Î\—Z¬≠˚˙G[zö!n|Q|ìΩ\…_æå\∆\„\\(úe˜è≥¨uL<´e\Õ8\'s\"å\n\Áÿõ[\¬\ŸˆfaAX)lqıÖ€∑vµ4\Átó/≥&∑Ω7Lˆı\·dá$°&©&ll\nõ§\Z\Õ+VC7i\„À¶Foû¥Poè#°\œ\ﬁÁ∫¨+¨∏∫ÖéÙ6á≥Æ|\›:7Ñ‘¶Æ\Î\Á\œ\Ê*£-VØ&Ü££\◊k·©≠]Ûgƒµª2¿\À[{F[°˙f8±≠CÉ6~]wWò]ïöXâXUl}{ã¿Ù|F\«\Ÿ\◊\€˚G?”É\–‰åÜi\€˛ÇHNéÛXÙ4\Â¥h£ù]ˆÇpCÆΩ\€’ú7ûN£\€ˆOd;µ\ÏÖ3\Â\À\∆-)1«é\'%\Î@B\‚|¿3;\'!I.†∂m≥ûe\¬\"˚F$DXsk∞§Àé5≠\œ*\ZuØ^\›\\\·>D\ƒék\Íµ¨x¡6Z\Ï\⁄\Ë	`?ÛˆBåK\«-$ä<ôM5\Ã\œ¿aá#\\V&R\ƒ‘Ñò\¬\∆ur\\[æl\ﬂ$_i˜[4tpµ√∑Æ\Ó5ïpAÅMìN\Í\≈ |hkWl¨QonÑúïé\Ó0\Ô3S33\€\≈Ã°ôôYˆ;2˘®|\»õãfˇ%[2\”Z˙◊ÑY\Ê\«L{bÛmˆ∂≠;∫¥ñ\—›∑mùF±˘U≥s:Nk\ÍRrπÒ\\E\Œ\")/õ%ÉÆÑ∞ZàFô\‘}aI)Lk\r[z6ƒÆ\›Ò\…3i2\œcöåæ#∏d7«¶[^\„X8^ª`º¿∫ÑQˆ™Eº≠s\«\Ëh¸ÇπV†\—\—Vª\÷:\⁄3Íöå\Íµk˚\Ë1˛0x\‘\ﬂ\“3\–\…\ËÒõr√≠7wc˝l\ríï\”˙q;ªaÎ∏ì\›–±£\ÎòOo7tvE8\„M=\Îª«óbÆ\ÎnEú\Àg±b§âµ1$zÑõ\ÂT\Ó1\'\—!9´JÑª\'Iúy\«\»=\…c8ã\ƒ\·Ué\€|\ﬁ8ıM¥˛(g\”F\”$op¶ëAùV(ﬁ§N3\ 6\r\”\\yöQnv≠duXﬁ´?[ø\ŸÚn˝¶≥ı\‘\0\ÿÚ.À´\nR\nR\nqa∏Å¯@S¶>p\Z\Ë/§©S–Ö\'2∏úe!tÆ(1î\ƒ_ú\ÂQ=	Ü≤¨\’Y2ª3˚3\r´≥V\Ê^ü{∑\·ÆE[J!#ûñZòl1g11\”dtj\"nQ\rLºŸôv®ÄiUº %U#\ÕRe\·ñI~”Ñ∂º\√\ÍÄi;Ömõ,;˜æ\Áÿª\Èå4≤A\⁄H;˜≤ùi\’Yôô©\È∏\ƒ\€^¿RVT◊≠\„µ5EE\≈Eˆ;x˛S=WMˆî\◊\Ì\ﬁtM\Ô\◊œæ\ÃJ^˝\\›Ü]ıı\Îû0\œ+zn˙\Õ>qÕòª≠Ã¶>˜AmR\Í%/<ˆÿìªSìƒ≥˜-\—ﬂ®∏ØÀ§{ùYüJŸìróAâ3f\Îy}JoKyìõí\'y–ô¢. §¯åÙÙ¯8cZzQFM≤RgR¶S[Zs$ìE3Yféãvf.YZs\ÿ:f\Â~\Î;V˛{+≥\∆/*ä3ã©d–éô\Ÿ;ff\Œ\Œj®ók\ﬂ;\Ï´ﬂå\’;\ﬁC\€t¶\ﬁ\"#UoÅ\Z\Œ/∞ùµF£}IQQ-¢ñûôπ¢z\ÂJ*õ\◊<\„Ω¸±O≤l€∂Ü\r\√e,˚æÌΩü~\Ï.>6m=\ÌYª%Ù:õ˙\À\œ\≈:\‡~˜\À\Í:*fkèQ)åŸô\ﬂ`0\Z2åô	5Jçπ\∆Zco\Ê-\Êk≥=AS*K;\‚zJï\ﬁW˙u\„√¶áû0>ë.=Uz∫4âJ+K\€1q≤ÙµRc©3\'Ø¶\„Cr\“`*PM9˘ôpY$\ﬁT <∑X5YRRäsÛÚää\„ì-E©)\Œµ=)Ãó\¬R&y´39\'∑(?8_\Î\…cy¿-Dt|!*…î\◊ z\ÁJ\ÿ]\“bg#Z=\⁄\“\‚öbÁöãj*ã_*~≠XI.∂*V®X+Æ*é´\≈\Ÿ%øä˘Z∏8ˆB∂ùÅó\ﬂ€π◊ÅD{o\ÔN\—¡\Á\“\Î\‚\›p¶\·KI]MhÀ´ÿ∞c\ÔNÑ¡ëVê±rEuf\÷Jy\Õ\Ã@jêÉKåF	ÕÄòr\”\‘Óª™Z∏,Ù@I˛Ùõ˘\≈[\◊ˆWLøπ∏aec˘Ùõj\—mèvn\ﬂﬁπ\Î≤\Ê/ü\ÌÊªæZQø·¶ª¶9oΩg«≤\÷k\Ô>˚bñ4ΩU›Ü\‹Lc5GSK,m2z\⁄iMHÆ1g&&◊ò\ƒ\≈(.ÜL\‡∏pé-gM\rÇ™&.J2Z8•\’4Æ*\nÉ\€\”z,\Ã2…é8S%\'V&ïêñQï—ì°ºì¡2Ñó’àﬁôö∑∏&#++G]≠8≠\Ÿ5¶L≤bgó#T?1J\≈”â3oeçFU®\Ÿ\È\ﬂã9ÿ±\Èl6Æ¯g=ªπ\≈\”¸kác\Ô&ÀªØS√ôùï\r“µ,uuäÙk\Íj\0¶$ã\ÿ\Ë&„≤≥-l\ÈhØA≈è®:}áXÙùq\œ\Ôxu\„D9FÜ\ËoúIâ)\riñ¥l\\R≠\rú!à>ÇqLVwZAZZ3%)ˆ%\≈\≈b\À\‘%1\«Ù˚\Ã>}cSa”ß∂o›úΩæ∂˜\”\Ÿj\—\Ÿ$˛á¯±ùΩ-I˘Eb†[\‘¿;Ò,¯>j`2\Ó∑GúÖF√±ÙcV\Âb\€c¯âÅß¶&&%QÆ•.I&s\Ê9U/”ñ_ïﬂì\Ô\œ?îo»∑$k,\Ê,Q¯ÚæŸ∫\'™^\Í\Í π⁄∑\"•@CÒ\ÀH7ä\ g\œ\Êr\„◊à∫w\'˚Wñ¥\Ì¿cΩ_\⁄¸ô\Ô?˚¿ë}Mü\ﬁP;f8ûY\Íë\Î\'Ω)g™>7\›S\—\€\ÿﬁüèl˙\÷s-\÷G\√\Œ≥A5\Z\nMöπ\ |\“¸öY≠46s≥ôU¨\'éÃ¶\„<äoSpÚmQ\’\"æHçõøà¯˘ã@˝z\0s\ÀÿπΩb∞\‘c5XHFÅl_RŒú]\À˚\Œ\ﬁk8˛˛ÙÉÔüΩMT\'+˛k\√À®¬ì\Œ\Íï*+S5ãñ“≠≤\Z\Ã\ÍI+\œ\»L\·È©ô)Ii\…dIJcd\·\Èq\Ê\‰El◊¢(e&\ﬁ\»RícÖXVú\◊x\ÿâèíΩ¢¡º\≈\‹nV\Ã%ñ î])<eí©\Œƒ§¥\"ûæã\∆2ß2y&B˜d\\BMfv\÷«∏ó\‰\“{\Î7â\”ÚÉùı\Ô\Ó\Ã~ù¨XõXZ.´´ìÒBy\≈!mEmç(Y&Q22Vd\ÿQ\Ï\÷{W\ﬂ∫\"P‘¥\Ó¢\⁄˛\Á\È7\ÔUã⁄øpm\«\“\ÔXVom{ıÉßîç\"\◊ná±\ﬂ@l\ƒ\Ÿ>rå\‚∞P\Áúq\Ìq¸P\\8n*\ÓT\‹\Ô\„∂∏û∏Éqc@£	øíL\ÃIßƒ®\–N\‹\"\rFì\Z\œMEL{9Æ`içöm÷è\Zá~ Ñ%\»\–\»\Ë`√é4ò\À\–ng\Ÿ\”o≤lıI¶NóO®E8@\ÿ<;\ƒúrñ\n˚\Ì~\»6LN~o0\ÿ=ÜÉÜ1 07%\\)b4c	e´\ÁX¢\Î^\”k8˛\ÁVx£gr1Œ™t\ c_;Fñ\Ë˚\Œ\÷E´\Ôé˚J\‚]ñG«üà;ë8ôc6ß≥\r¸bck¸ñ≈è$>i|2\ÁªÒ\ﬂK¯I¸+	\Ôõ˛îòòóúó\·\ÃÕØ\…p&•\‘$gú\Ãx)CëÖ.yqÉÏì≤\–Û[ú	\…I©\ÌI=I<…ö\ Dd\Á÷∞©\¬\Ïâ|≠FˆKJcΩ£<\÷[Ûd\ÔLNJÆ˜\ÂòΩ+5ô7°.Jµä\\∫\»D¨2£`KK ©\\ºk±oÒ}ã\’\≈\…f\'ä∂9;\ﬂ\€Û∆¶3r˚l:Û.ä¿9g∫\’Yí\ﬁ`u.N\∆%◊ÇK^JÉ,j\rgeLÖ†H∆ÄHˆ†}dÜ\Áù,ÑíÅ0Å\„L\Ãgâ.<øN\Z$\Ë_w†(\ÔîÍìúRíPö$\‘\'9\·,íBQú£ı∏CvÓ•ùÜ#«Æ\’ZhE5)Ú˛$MÜ&cˇ3≥Æ|\Î\»Ù\ÔÆÛ≤Ùóœ∞T\„Yßrµk˝éb\ÂäK.´Øgl[\ÂW\Ó\‚∂Wô\’˘ª\”\œ|˛¶\rl\‡ ÉMM˘1ò¯à\Ô\◊{û˘qˇ\…]\…ı4gõ\ÂßC¸™~\ÓSö\ﬁj¸2™Cmc3üô\÷Mo¶¶π\‘>ÙSÇ(\√w\ÈıWtã)ü®J\‚´q\Á{	\›	‹ó¯cd\≈¯v\—0\◊ûïÙ8≥±ˇ\‰ì|R—î!\Â´\rj\»Y]zï \rƒã#!*i;\Óπ6[|\ÿªKΩí\ƒ›ª4X^\…/Gä\‰¬ù°+\‘\≈,:¨R:\Î\◊aY\Ÿ\Át\ÿ¯6\—w\ÿ7t\ÿLE‹Ø\√q4\ \Ô\“\·xı9E\”\·E\‘k˙•\'\–ns≥\'\Zèö\”\·$∫,˘”≥~;ò|\\á\·6\Àj\Ê§Z\÷\È∞B\À,\ÎuX•xÀê(¡rÖ_´\√&\Íµ\÷a3•Y˛†\√q‘íb\–\·x\ÓJ˘Ñ/¢\Âiè\œ~[∂\"\Ì:ú®\ÏHO\÷\·$™\»Ú\¬¶\nØ\'e}IáU\ \…zP\¬\‡\„≥N\Í∞JôYﬂó∞xc\÷k:¨Rj\÷6â∏d˝Iáã¨®Ñ\Õ¿\'X\”tX%´\’&\·8_kù#æŸµ:9\Ÿ\r:å¯f_¨√êô}ü#æ\Ÿ:å¯fˇ£#æŸø\“a\ƒ7\ÁaF|s^\‘a\ƒ7˜S:å¯j\Ÿ:å¯jü\’a\ƒW˚_:å¯\ﬂ)\·x\·´\‚\◊a¯™8∂\∆E¿ßñd\Î∞JãKNk)Ÿ®√∞ød´ÑìD\ÊóxtX•ºíêÑ-R\Œm:,\‰|M\¬i\¬\Á%\œ\Í0|^Ú]	ß{J~¶√∞ß\‰M	g\0ü^\ tX%≠4C¬ôÇæ¥VáA_\⁄$\·lIøSá˝^	\Áä(ΩMáë•˜H8_\ÿS:Æ√∞ßÙ)	\€$˝˜uX–ø,\·•\"J\ﬂ\“a\‰@\È%\\&¸Sñ®\√OY\Ã\ŒrQ	\ JuXùÅ\Õ\“ˇ≥0\Ï/ì˘cñ\Î*€™\√øK¿	1˙˝:,\◊KX∆•\Ï~z•N\⁄O~Ú\–nrëΩFè¢uRøÑ7ëèÜ–Ç:ïÜä\È£a¿\‚\Í\ﬁ+)4`¿_®Y\‚]ˇCIï≥ñi‘Åô\n\Õ\“Ä€à>¶o9≠∆ªä\ u®Zb¡1Ä~xˆ¿Ü†\‰\⁄y¥a⁄ák®Ü1\Ô\Âz©£\Ô;\◊Ã£\—f©\÷\–%RJ`\÷\Í\–ZÖ∑Ü*ø	X7f}ò˜¡≥A*=Øîèí1G[>œÆ\Œy¯oI\œ\nøıA\∆ ˙a∫8°\Ìø\Ôs\rXº\ÂÖMAiõëÜ±†	\ÍR∑#\ZµK~çä§æM∏nÅ\Ó\›\“˜.\–>§\noèHN!≠\‚<6\≈\‚\ÏÉ^aì¥˚?í\ #ÛK–çH´ˆ\Ã\Íı\Í\Ÿ[.£\Ï£^\›\Í\Õr¶_z\—kñ\Õ\⁄>,gº2S;p\rI´câe\’*\‰Rì¥$(Ω<\„∑aÿ¢Å •\Áb,£º\“˜}2\√D\Œ\rI]Û\„\Ó\÷eπ§mÇsPJv˜Cˇ†îÛæ&≠vI}n=\Z±au@èáKÆ1∆∑6˛^=\€˝z=\“7ôç±\’\ÕD»•\€í\⁄4©aæU3ëæ\„)ª^6Züî\”=Éèy;®{ƒ≠gj\‡∫ dz§Wº\Ëc≤\›:&$=-2j.ß}r\ÁKèH~a©à\Á†\Œ5£¡-˘˜\ÈZΩ˙Jc˚QHòÛ\¬nP\ni1\Ïú_Ω∫w}˙Jºí>$GsQ\r\»,ê÷ù?\'fjk`v-bnP õì!\Í\≈Â∫µ.\›ˇnYı4}ó\Œ¯¨O\Í\ﬁ#±1~±√ºz˚\ÂæÛ\Î9\‚\√U\Ï\Ë}∫∑cÊ™ΩK\∆*ñöÙ°[_øWFm@\“¯\Âﬁãe\„ê‰å≠d~v{g3K\Ï¸+Ù\»JkDn\Ó\”˜V¨\Ó\Ã\⁄1(Gs\Ÿ¸–â¯\–˙‹∫é^)!$=›∑ 7=¥¯œä\‹vœÆp∑\ÃmM\Ê¿“∑ôw¡\Ÿzã∫∞=∂ﬂÉz’àÌ¶Äûes\’36;(#\‚¢+%\Ãj!\◊-g\Á2-¶ΩOz\À/w\…˛\ŸU\Ã\Ëí5SÃª§\'Üub≈ºî¸3\œH˜\À\Zîus∆∂\nyˆ1∑gj%\‰äwÖ§ö_a+du\ZEø\‹KÄ\r\…y\‰(@ªd\ƒ\"^1K˘W√àÃò≠gûñÕ®Ùù8˜[—öêy\ﬁ¨8Zq˝§ƒ∑\0”Å´\»Õãq¥\‡ΩIb;)OS¢u\ l\nú\'◊¥Y|lü\ƒ<\Í\◊}>ó£\›)6ôôä<\Á^9ªÙ°Yù\Ó\Ÿ\⁄\À\ÁπÛh~µåUéπ:\Z€ø^ΩfÙ=ΩGJÒ\Ã\÷D±[ªumbw\Ô\”ki\Ô\Ïi\”¸\œ\Ã\‘Œë\Ÿ\Í\‰\—wúg6ßáe˝\Í˚y∑ûè\ÁÛ\◊\Ã.ÛÃì2∑ã\œ\’◊ßüÄ\"{eeåY›´GfHó|æ\ÀU-ÙT¨\"üõ\Ájû©m¢äπ‰Ω®ZtoÙ\ZÚQ∫Ö˜∑3Wg˜üè~ó1ˇû+VΩ]\“\"øÙ¨Wø\”˘kbÆ\Èπ84Ø∂\Õ\Ëï§Oz\⁄;\ÔûwØºlñzx^\ﬁŒù\›\Ô)a›†î?ìWæÚFd¸/ó—ú:S\Á(}†ç›°Ü§«Ö¸˛\Ÿı\ƒÏöü›ÉzEç˘?∂´¸z~\ÃUﬁÖ9Ùq+öÀèçr\Ì\ÁFn\Ê\ﬁKú9˝-∂ö\ÿ˝û[Fu\ËC1˛êø\Á$\‰\›jH\ﬁı\«Œ°}Ú\ﬁhÑ\Ê\ﬂ]˝\◊—üë7¨\ﬂˇyıgûÛ\›≈ù«ò∑\Ê\ÓX\›R\Êπ˚x&bÆ˘z˜\ﬂdÌúó\œ’∞º_hëGøã\r\‚Ïôë ûO\Z)ˆ$PÇ{¯\Z™\√ÛóÜ\Îrå\ Ò|U#ü≤ƒß#€©Mß¨\¬\Ïr\Ã\‘\Ëpû\∆\Í$\◊J™≈≥ÄhB˙\ﬂv\÷˝˜O∆ôπ\ yoˆ<\Ï\‹\Ô˜\Ïvπ=⁄£ZgøG\€\‰ÚÅ“ö|\√~ﬂ∞+\Ëı\ri˛wÖ\÷\Ï\n∫˛¢J!L\Î\rÑ&†m\ﬂÚ’´´\ q©Æ\–\Z¥m\ﬁ=˝¡Ä∂\Õ\ÔÛÙ5{]\Î}}32\◊Hå&Pk.ÒÑ\ËUUZ\…&Ø{\ÿ\ÌñŒëÃßê\ÿr)´S¬èhù√Æ>œ†k¯rÕ∑˚c-◊Ü={ºÅ†g\ÿ”ßyá¥ H∑whÌÆ†V§un“∂\Ï\ﬁ]°πÜ˙4\œ@¿3\“≤äYIX≥oœ∞\Àﬂø> £5ªFºC{Ø\Ó-◊∂˘z!z≥\◊\›\Ôpñ	\È\√^∑◊•u∏BC}X\\µ™∫\…7Ù\n€Ü˜kºGywk}ûÄw\œ\–2-∂v7®\\^L˙Ü=Zh\–5Û5wøk\ÿ\Â\∆20∫XákH\√\‹~±~/\‹\Ó\«=nO \‡É:± \‰á\‹˝öW%\ZÚh#\ﬁ`øt√†\œ\◊\'∏≥É0\ƒ\rßfp¡\œP\–\Îµ@hxÖ&=\Ì\€\Áv!\ﬁ¡aè+8à)¡\‡!\Ê°L\ƒ\—3,M\ÿ\Z\0(mÖ˙Aîxá˙BÅ†\\j ∏¿3\ﬂ\"[Bãgx\–;$)Ü}óC¨ˆªCP`ü◊µ\«\'\ÊG˙\·s≠\ﬂ3\‡áG|\⁄\Ô>è$êi\Ô\“\‡m\–\ﬂ\ry\› w˘˝∏q\»ÌÅíòªΩ\¬Yö\Á\n,f\–3∞_\√\⁄»ù!c\–; \›\‘7R@\◊\ÁGØGêR“õûΩ!al\»-¸Ø\Ìˆa…êàEÉ\"O∞Ùa\‚Dj L∏L¶\'ÜÉÆ=Æ+ΩC\Ì	∫ó≈úˆ>o¿?\‡\⁄/T\Ó!\œH¿\ÔÚ\√4êÙ¡ƒ†7 rˇ∞o\–\'•UÙÉ˛5ïï###Éz\¬V∏}Éï˝¡¡Å\ ¡†¯€í\ ¡¿.óXxÖ@˛ï#û`=íeÛñŒç≠õ\Z;7nŸ¨mi\’>π±©esGã\÷xÒ∂ññM-õ;\„\„;˚\·\÷Ø	ãò¿P¨ (=zû-&#Y¨πwø∂\ﬂúnëm≥\‹G±¥Dr\»E|±˝Ü@\Ó\⁄3\ÏÒàL¨–∫¡\÷\ÔB\Z¯z\≈6gpÅ1\";GD:y8èÙ∞\«Dúw√èsvâ˙ˆx$âÒ,BÉ\Ï\Ì\r!\Zf˙∞£\Ê-®80cy\÷≥\Ã\"€¥}ÆÅê´\Ê\n C\ÊsWh€ád\Œ\ÓüY÷§W.§∑K¯=n/äŒπ+\◊\‡\≈!ômÇ\◊\’\◊\Á9Å¨ñUyô@K\ﬂ\ \›˝!£ºÉ^± (ët#æ\·\À±$ï˘(ëæ\‘P\ÔÄ7\–/Ù@V\Ã›ÉHTÿèP˘˜k±\‰\’=¥PëÙ\«\∆\›sã\’ko\»êjP˜‹û\·!}√∫›í8\–\Ô\rÙa\ÌÛzFb\Â\Íú\Â:D“É\n\–7W\‚f\◊≥dau\Áb,\Ê“≠\ﬁ}~±\“\‰Y}\ﬂÎÇ†\«\\#∂w4\‚(YUSW™\’-_U^USU∑Ω\r»™\Â\Àkjp≠[Qß’≠¨]]ª:1˛#v\›\«nF1™\‘Õì˚è´˝&I\‹\Í\Ãˇòe\·LêB,∑o-†ô\√Ó¶Ösk:¶Uˇ\–c˛åéSnPûQæ£ú\ƒu|˛¸¸ÖØ\r.|mp\·kÉ_\\¯\⁄\‡\¬\◊æ6∏µ¡ÖØ\r.|mp\·kÉ_\\¯\⁄\‡\¬\◊æ6¯¯kÉ\Ÿ\œºÙQü,\ƒf>â>ñ≠>â	-†=wˆbY5®fp≠Ù∆ó\”{†∏Öü:,úõ·ôπøÚùW\‚\‹\Ï%öO\√lê£}ÚÛéÖÛg\⁄ı\”7$ü˝|rWŒß>\ﬂ¸|O˘>“á>’¶ÆS◊™M\ÍJuï\ÍT/R\€\‘\’Û©\œ;\ﬂy\ﬁOtÊ∞≠\Á¨\'Üi#∂4Û\Á\Ê∞m˙Ω\È\Â≤xû•\–/;≤d\ﬁ¸,\ÓØÕõø\“7µºè\À+˝ˇ\ÀS¥ò~J\Áy}õ:ïØP2cdãN)_û∞§W;\'ïª\'í”™ùç\ÂNjG\„V6\—\Z\'ürD\„ oãî/Ø>&Äâ¯§j\Ëo\"\r\ÌöBc∏29v¢	˙õ&\“2Ö¯k\"\…)íÔ≥ë™ö0a±V∑7¶+WS<\ \Ÿ…¶@øΩ}>˙^•ïB\ÿ\ÈúH∂TÇæê7((C6•Q…§jÙ\ÕJ\ÂJ≤P$)¶\'))´nåWö´$IVQèläY1E™m\⁄	E¸Ÿ∞Sπa\"në∞ÔÜà%£˙\Â:\≈D\È†:™,[Ú3J<U¢âïtN\ƒ%VnLP:±\ÃN∏≈¶àˇ¨üº:ï°A_ãíGôòª\\…ßÙ≠\ \‚HÜm\ÍÑrª$˚;!˙\÷E\Ã+D7ëòT=\’ßàø+∑\¬\„∑Jmá\'äVUScëRBUä¯	M9\Ë†¯\œ\‚\ (†QÑi°EhFa\≈(˘1s#h*ï+…Øå\–a¥˚\0´ôÅèI`iIı1%[±\¬ñ6g\".IXfç§¶I2\ÎDBRu\√3JÄ∂†qú»≤V˚N(er)\À&¨πÇ¡âKÄ\Î≤b±\0c¶à¡3Jû≤Xz\"_z \‹h√òQ≤b#\∆¿O	\Ôó˘èE|\≈O˙\»˛ı˛EΩˇa¨èNÒS\–\‚ú\‰ˇ,˙”çy¸\r\€\≈_•˚\0q~Ç?è£\∆\∆\Œ\'Ö¸g¸5†\„>Ù\«–Ø@<R=\€$üú@\€\Ôâ$fä\≈Ú\Á#éJ∞\Í@VÆ§fV7Ú\Á¯≥î?Eø˝≥|äñ†?âﬁä~ä\È{\Ëü‡µ¥˝QΩˇZ\‰4ä?â3\”\∆\'\"I¬Ñp\ƒ$∫#£\Ëæ°ÿ®Ω\“ˆ4ˇúr@˙\ÕHQ∞èL-µ%üÄ<\∆\‰¡Hæ-µ1û\ﬂœ∫ÿª \Z£WDO©¸ÅHùr8Ú¥f;\∆Û\√Nkù≥\–Y\Ó|H©*¨*ØzH\—\nµr≠N{Hk¥[\…\0\Áa\√Úõp\≈˘Ãë=hN¥\√¸∆àZn<ã5âuq:ÑÎòÑzpıKàpµ\ÃŒæ#°~mA\„êq\0\Ì \⁄!¥´H\≈ıJ¥œ¢}\ÌÛD°ç†|¯¡\·á~\…\·á~p¯%á_j°	épÙÄ£=í£=\‡\ËGè\‰ˆˆÄ£Gr¥É£\Ì\‡hó\Ì\‡hG;8\⁄%G;8\⁄¡\—.9ú\‡pÇ\√	ß\‰pÇ\√	\'8úí\√	\'8úí£\nU\‡®Gï\‰®G8™¿Q%9™¿Qé*…°ÅCáMrh\‡\–¿°ÅCì\Z84phí\√8,\‡∞H8,‡∞Ä\√\"9,2>!4¡q\Zß¡q\Zß%\«ipú\«ipúñß¡q\Zß˘»∏r™Ò∞ú\À)∞úí,ß¿r\n,ß¿rJ≤ú\À)∞ú“óî\Œ\‡Hõh\—°	\ﬁ)NÅw\nºSíwJ¶WMÜ¡Ga\…GapÑ%GapÑ%\«8\∆¿1é1\…1é1påÅcLrå\…\ƒ\r°	éø=)ˇ\Ê\–´Xóá+?\ƒJeêﬁñ˝zEˆüßq\Ÿéí˝g\Èj\Ÿ_Iu≤°\"\ŸCû\ÏÉd3≥à≠.π1%`\⁄.4\⁄}hG\–N¢ô$Ù\⁄khQ^\Î\\¢&õ∂ò\Ó31ù4éòNõx≤qãÒ>\„\„I£\·àÒ¥ëkçπ<Q\÷Qî˙¢º\ƒı˜h8DpmêPØÅ\ﬁ\Z\‘\ŸZºkxç3\Âåˆ˚2ˆR;Y∆éî±/ñ±\∆8~1Se•√ù>á\·¨ÀôP¥\Œˆ\nZ]QÒ:T¶[ü|;\À)ZiõdO«∫Rß˝\€h\„h°]çVáVçVéVàfì∏2\–w9ó\Ë\"üF+F+@”Ñ\n\ \Ã\ƒ\›Mjä\Ÿyå\'≤á&^H§8°ß∏|\'\"\≈U\Ë&#\≈[\–=)\Óµ5∆±\'©X\‹±\'π\«\—â\ÿ^\«Ù7c\›7\"∂\Ëâ\ÿj\–\ÌåW†ª4R¸¢≠1ëm\'õ*X;ıæ\Î˝∂à\Ìêmç\ÿJ\—9\"\≈EÇ∫ä\n1[ ∫\ËuÙÖ:\◊“ò&{ƒ∂›íàmµ†6S±<3Rπ4œÄ&ze˝˛\ÎRôsë\Ìå\Ìv\€\€`ˇãÙ¯ô6©¢{©pí]‚å∑=]˛U7\⁄\"çÒÇ\Á√∏ﬁáEˇÑ\Ì°\¬m˜@+|\“v∑≠\¬vk˘§\Ë[`˜çRE\ƒvµ6\…w¶\ŸŸ™l¡Ú\◊m\€\'l.\€6\€\ŒB\‡#∂\ÀlO3©õuÒ«ü¥µC\‡F¨¢0bª∏pRö\ÿj\€os⁄äm´µßÖiULn]˘\”\¬T”æ˛-+ú9æΩní•8\ÀL\Ôòõ.5≠7≠5\ŸMKLãM˘¶ts™\ŸbN2\'ò\„\Õf≥—¨öπô\Ã\È\‚\Á\‚\œ+”ç\‚Ø\◊…®ä´*aW˚KS\ŒÃú>A\·4•ç∑u¨gm\·)7µıj\·˜:\Ïì,~Îé∞¡æûÖS€®≠s}xï£m\“\›Æs¥ÖM\Ìóvç3vk7∞a~\√$£ŒÆI®\Îr\≈Qç3∫\Óñ\‹c\ƒXˆu∑twì5s_Éµ!u]\ \Í\÷\ÊÛ\\zÙ´c\Óeù\Êá\Ôj\Î\Ë\n?ñ\ﬂÆ@4øª-|ï¯ô™c<ô\'∂4\„I¢\Î\Ó:¶˙yr\À6ÅW˝\Õ\› {]í!õì@F≈¢ôy=iÇıdΩ CåbtE`]Å\Ë@üHEíÆ(>Q“©L–çø¢µ4èkö§)$zE“ºRHÛhê1\‡m/*íTvçu	*\÷e◊§a•Rê\Õírõ$¡ìõM\n≤1©,\\9GR®ì\‘Œí\‘J]\nõ£±\≈h\“Kfh\“K@\„¯æ<\Îlby\Ë¿Û‚óøz\Ï-¥ûM˚˙≠\·CΩö6~ §ˇ$XQOØª_Ù.O8d˜4áÿõµÒ\Âœüg˙y1Ω\‹\ﬁ<Nœ∑tvç?\ÔÙ4Gñ;ó∑\ÿ]\Õ\›\rı]çt\›8´´´˛<\¬ÍÖ∞.°´°Ò<”çb∫A\Ëj∫\ZÖÆgÉ\‘\’\‚y\ﬂ\ﬁ5n¶ı\‚wAd?¡\≈#á{r∫\◊gZ¸\ÎDB[[`=ê{\\%ˆ-rtá\Ï\Î√âhb™º±ºQLaüâ©$ÒÛn˙îı¿⁄Ç\‹\„\Ï}\ tä}=Õ∏ñQ[∏vk[∏†cGóHï∞\”u˛ò\ƒKN[©\≈€åe\√{>%\Œ˚\nû\Ô\nÖ\‚r\‡)π-\\\÷\—^πñòLP\’\”\‹\r\\\≈NQ$n<.Æe2:ÖIå`A°N@&~#¿èß.3éô∏xTN\‰\‰W˚û¡	~\r\œq|$R)üó˘\»ƒíBÒ¸ú®¨çıx>}$ß†Z¸AXE_\Îù)\Â\0.?\\7V8V>Vg?¥ê∂á\ƒQ\Z©|H°†#0\„Ä¡nä˝tÙ\›\…Àóä\«\‡pt;Ú7^\Ë√Æv\Ëø#ß\œ:6†K\rHÒ¡ôÄ\ƒä\«&°¶ê\Œ\"\'CíE*¸?X\€6\nendstream\nendobj\n\n6 0 obj\n10825\nendobj\n\n7 0 obj\n<</Type/FontDescriptor/FontName/BAAAAA+Arial-BoldMT\n/Flags 4\n/FontBBox[-627 -376 2000 1011]/ItalicAngle 0\n/Ascent 905\n/Descent 211\n/CapHeight 1010\n/StemV 80\n/FontFile2 5 0 R>>\nendobj\n\n8 0 obj\n<</Length 272/Filter/FlateDecode>>\nstream\nxú]ë\œnÑ \∆\Ô<\«\ÌaZuªâ1Ÿ∫\Ÿ\ƒCˇ§∂†0ZíäÒ\‡\€\€&=@~\√\Ã7˘f`usm¥r\Ï\’Œ¢G••Öe^≠\0\⁄√®4IR*ïp{Ñ∑ò:Cò◊∂\€\‚`jÙ0ó%ao>∑8ª\—\√E\Œ=\‹ˆb%X•Gz¯®[∑´1_0Åvîì™¢\ﬂ\Á©3\œ\›U\«F˙¥r\€\—K˛\n\ﬁ74\≈8âV\ƒ,a1ù\0\€\ÈH\…yE\À€≠\"†\Âø\\≤K˙A|v÷ó&æîÛ,´<ß»ß<=rq\rú\≈˜s\‡9\ÂÅ\‰˘˚Å¢˘µó\»u\‡\«\»9ö\‹\›ªaü?k†bµ÷Ø\0óé≥á©ïÜ\ﬂ1≥	*<\ﬂ;ïÑ\Ì\nendstream\nendobj\n\n9 0 obj\n<</Type/Font/Subtype/TrueType/BaseFont/BAAAAA+Arial-BoldMT\n/FirstChar 0\n/LastChar 11\n/Widths[750 722 610 889 556 277 666 610 333 277 277 556 ]\n/FontDescriptor 7 0 R\n/ToUnicode 8 0 R\n>>\nendobj\n\n10 0 obj\n<<\n/F1 9 0 R\n>>\nendobj\n\n11 0 obj\n<</Font 10 0 R\n/ProcSet[/PDF/Text]>>\nendobj\n\n1 0 obj\n<</Type/Page/Parent 4 0 R/Resources 11 0 R/MediaBox[0 0 595 842]/Group<</S/Transparency/CS/DeviceRGB/I true>>/Contents 2 0 R>>\nendobj\n\n12 0 obj\n<</Count 1/First 13 0 R/Last 13 0 R\n>>\nendobj\n\n13 0 obj\n<</Title<FEFF00440075006D006D00790020005000440046002000660069006C0065>\n/Dest[1 0 R/XYZ 56.7 773.3 0]/Parent 12 0 R>>\nendobj\n\n4 0 obj\n<</Type/Pages\n/Resources 11 0 R\n/MediaBox[ 0 0 595 842 ]\n/Kids[ 1 0 R ]\n/Count 1>>\nendobj\n\n14 0 obj\n<</Type/Catalog/Pages 4 0 R\n/Outlines 12 0 R\n>>\nendobj\n\n15 0 obj\n<</Author<FEFF004500760061006E00670065006C006F007300200056006C006100630068006F006700690061006E006E00690073>\n/Creator<FEFF005700720069007400650072>\n/Producer<FEFF004F00700065006E004F00660066006900630065002E006F0072006700200032002E0031>\n/CreationDate(D:20070223175637+02\'00\')>>\nendobj\n\nxref\n0 16\n0000000000 65535 f \n0000011997 00000 n \n0000000019 00000 n \n0000000224 00000 n \n0000012330 00000 n \n0000000244 00000 n \n0000011154 00000 n \n0000011176 00000 n \n0000011368 00000 n \n0000011709 00000 n \n0000011910 00000 n \n0000011943 00000 n \n0000012140 00000 n \n0000012196 00000 n \n0000012429 00000 n \n0000012494 00000 n \ntrailer\n<</Size 16/Root 14 0 R\n/Info 15 0 R\n/ID [ <F7D77B3D22B9F92829D49FF5D78B8F28>\n<F7D77B3D22B9F92829D49FF5D78B8F28> ]\n>>\nstartxref\n12787\n%%EOF\n',0,_binary 'sha2-=˜ù4´º©ìÁúπDa¡â5Ç`Mh2öA˝K\ÏÖÊ≠¥',0,_binary 'dummy.pdf',NULL,13264,NULL,NULL,0);
/*!40000 ALTER TABLE `PaperStorage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperTag`
--

DROP TABLE IF EXISTS `PaperTag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperTag` (
  `paperId` int(11) NOT NULL,
  `tag` varchar(80) NOT NULL,
  `tagIndex` float NOT NULL DEFAULT '0',
  PRIMARY KEY (`paperId`,`tag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperTag`
--

LOCK TABLES `PaperTag` WRITE;
/*!40000 ALTER TABLE `PaperTag` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperTag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperTagAnno`
--

DROP TABLE IF EXISTS `PaperTagAnno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperTagAnno` (
  `tag` varchar(80) NOT NULL,
  `annoId` int(11) NOT NULL,
  `tagIndex` float NOT NULL DEFAULT '0',
  `heading` varbinary(8192) DEFAULT NULL,
  `annoFormat` tinyint(1) DEFAULT NULL,
  `infoJson` varbinary(32768) DEFAULT NULL,
  PRIMARY KEY (`tag`,`annoId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperTagAnno`
--

LOCK TABLES `PaperTagAnno` WRITE;
/*!40000 ALTER TABLE `PaperTagAnno` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperTagAnno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperTopic`
--

DROP TABLE IF EXISTS `PaperTopic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperTopic` (
  `paperId` int(11) NOT NULL,
  `topicId` int(11) NOT NULL,
  PRIMARY KEY (`paperId`,`topicId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperTopic`
--

LOCK TABLES `PaperTopic` WRITE;
/*!40000 ALTER TABLE `PaperTopic` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperTopic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaperWatch`
--

DROP TABLE IF EXISTS `PaperWatch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `PaperWatch` (
  `paperId` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `watch` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`paperId`,`contactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaperWatch`
--

LOCK TABLES `PaperWatch` WRITE;
/*!40000 ALTER TABLE `PaperWatch` DISABLE KEYS */;
/*!40000 ALTER TABLE `PaperWatch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ReviewRating`
--

DROP TABLE IF EXISTS `ReviewRating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ReviewRating` (
  `paperId` int(11) NOT NULL,
  `reviewId` int(11) NOT NULL,
  `contactId` int(11) NOT NULL,
  `rating` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`paperId`,`reviewId`,`contactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ReviewRating`
--

LOCK TABLES `ReviewRating` WRITE;
/*!40000 ALTER TABLE `ReviewRating` DISABLE KEYS */;
/*!40000 ALTER TABLE `ReviewRating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ReviewRequest`
--

DROP TABLE IF EXISTS `ReviewRequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ReviewRequest` (
  `paperId` int(11) NOT NULL,
  `email` varchar(120) NOT NULL,
  `firstName` varbinary(120) DEFAULT NULL,
  `lastName` varbinary(120) DEFAULT NULL,
  `affiliation` varbinary(2048) DEFAULT NULL,
  `reason` varbinary(32767) DEFAULT NULL,
  `requestedBy` int(11) NOT NULL,
  `reviewRound` int(1) DEFAULT NULL,
  PRIMARY KEY (`paperId`,`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ReviewRequest`
--

LOCK TABLES `ReviewRequest` WRITE;
/*!40000 ALTER TABLE `ReviewRequest` DISABLE KEYS */;
/*!40000 ALTER TABLE `ReviewRequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Settings`
--

DROP TABLE IF EXISTS `Settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Settings` (
  `name` varbinary(256) NOT NULL,
  `value` bigint(11) NOT NULL,
  `data` varbinary(32767) DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Settings`
--

LOCK TABLES `Settings` WRITE;
/*!40000 ALTER TABLE `Settings` DISABLE KEYS */;
INSERT INTO `Settings` VALUES (_binary '__capability_gc',1617626331,NULL),(_binary 'allowPaperOption',199,NULL),(_binary 'cap_key',1,_binary '67w75FUGhsHairZwtEtVRw=='),(_binary 'conf_key',1,_binary 'B˙6)©dö\ÈZå˛õx\r≤”£ä0¥ÆûésR6?<'),(_binary 'extrev_view',2,NULL),(_binary 'opt.contactEmail',0,''),(_binary 'opt.contactName',0,''),(_binary 'opt.longName',1,_binary 'Super Conference on Web Attacks and Defenses'),(_binary 'opt.shortName',1,_binary 'SuperConf'),(_binary 'outcome_map',1,_binary '{\"0\":\"Unspecified\",\"-1\":\"Rejected\",\"1\":\"Accepted\"}'),(_binary 'pc_seeall',1,NULL),(_binary 'pcrev_any',1,NULL),(_binary 'review_form',1,_binary '{\"overAllMerit\":{\"name\":\"Overall merit\",\"position\":1,\"visibility\":\"au\",\"options\":[\"Reject\",\"Weak reject\",\"Weak accept\",\"Accept\",\"Strong accept\"]},\"reviewerQualification\":{\"name\":\"Reviewer expertise\",\"position\":2,\"visibility\":\"au\",\"options\":[\"No familiarity\",\"Some familiarity\",\"Knowledgeable\",\"Expert\"]},\"t01\":{\"name\":\"Paper summary\",\"position\":3,\"display_space\":5,\"visibility\":\"au\"},\"t02\":{\"name\":\"Comments for author\",\"position\":4,\"display_space\":15,\"visibility\":\"au\"},\"t03\":{\"name\":\"Comments for PC\",\"position\":5,\"display_space\":10,\"visibility\":\"pc\"}}'),(_binary 'sub_freeze',0,NULL),(_binary 'sub_open',1,NULL),(_binary 'sub_pcconf',1,NULL),(_binary 'tag_chair',1,_binary 'accept reject pcpaper');
/*!40000 ALTER TABLE `Settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TopicArea`
--

DROP TABLE IF EXISTS `TopicArea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `TopicArea` (
  `topicId` int(11) NOT NULL AUTO_INCREMENT,
  `topicName` varbinary(1024) DEFAULT NULL,
  PRIMARY KEY (`topicId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TopicArea`
--

LOCK TABLES `TopicArea` WRITE;
/*!40000 ALTER TABLE `TopicArea` DISABLE KEYS */;
/*!40000 ALTER TABLE `TopicArea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TopicInterest`
--

DROP TABLE IF EXISTS `TopicInterest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `TopicInterest` (
  `contactId` int(11) NOT NULL,
  `topicId` int(11) NOT NULL,
  `interest` int(1) NOT NULL,
  PRIMARY KEY (`contactId`,`topicId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TopicInterest`
--

LOCK TABLES `TopicInterest` WRITE;
/*!40000 ALTER TABLE `TopicInterest` DISABLE KEYS */;
/*!40000 ALTER TABLE `TopicInterest` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-04-05 12:55:36

-- MySQL dump 10.13  Distrib 5.7.32, for Linux (x86_64)
--
-- Host: localhost    Database: scarf_db
-- ------------------------------------------------------
-- Server version	5.7.32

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

CREATE USER 'root'@'%' IDENTIFIED BY 'root';
GRANT ALL PRIVILEGES ON scarf_db.* TO 'root'@'%';
FLUSH PRIVILEGES;

CREATE DATABASE IF NOT EXISTS `scarf_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `scarf_db`;

--
-- Table structure for table `authors`
--

DROP TABLE IF EXISTS `authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `authors` (
  `paper_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order` int(11) NOT NULL,
  PRIMARY KEY (`paper_id`,`order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authors`
--

LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` VALUES (1,1,0),(1,2,1);
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comments` (
  `comment_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `paper_id` int(11) NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` datetime NOT NULL,
  `approved` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`comment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `files` (
  `paper_id` int(11) NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ext` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longblob NOT NULL,
  PRIMARY KEY (`paper_id`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `options`
--

DROP TABLE IF EXISTS `options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `options` (
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('text','file','boolean') COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `options`
--

LOCK TABLES `options` WRITE;
/*!40000 ALTER TABLE `options` DISABLE KEYS */;
INSERT INTO `options` VALUES ('Background Image','file','images/container.jpg'),('Banner Image','file','images/logo.jpg'),('Conference Name','text','SuperSec'),('Is Forum Moderated (emails the admins on every post)','boolean','0'),('Style File (CSS)','file','style.css');
/*!40000 ALTER TABLE `options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `papers`
--

DROP TABLE IF EXISTS `papers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `papers` (
  `paper_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abstract` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf` longblob NOT NULL,
  `pdfname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_id` int(11) NOT NULL,
  `order` int(11) NOT NULL,
  PRIMARY KEY (`paper_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `papers`
--

LOCK TABLES `papers` WRITE;
/*!40000 ALTER TABLE `papers` DISABLE KEYS */;
INSERT INTO `papers` VALUES (1,'Sec Paper For the Sec Conf','This is our super dupe abstract.',_binary '%PDF-1.4\n%Ã¤Ã¼Ã¶ÃŸ\n2 0 obj\n<</Length 3 0 R/Filter/FlateDecode>>\nstream\nxœ=\Ë\n1E÷ùŠ»v“¶\é´0\è~ \àø\0‚³™ß·­d“{r\"X\é\r°Â²±G\n\Ê\Ë\r—^\ßY­\åAS!‹œ0Xªr¹bVhlı£¨8ñ\â(O²vNš3J\è$o\Ñz6\ë\æĞ¡w\ìşš$Éj¨Oı\èQ¦\ÎN…fšñË’(\n\nendstream\nendobj\n\n3 0 obj\n134\nendobj\n\n5 0 obj\n<</Length 6 0 R/Filter/FlateDecode/Length1 23164>>\nstream\nxœ\í|y|[Õ•ÿ¹÷=-v¼È»¼E\ÏQ¼*^\â\Øq\ËñBR7‰;\Ô¤±,+±Šm)–\Ú&a+`–†ai)L1´\ìm#\Ëœ\Zeº\ÌP\Òa\Ú\ÒNòk¡”–ü\Êt(eZbı¾÷\êy#ig~ü>Ÿ_¤\Üw\Ï=÷l÷œs\Ï}OŠy(‘BN÷ Ë¿$13•ˆş‰ˆ¥º÷µ?Üµği\"Óš\İş=ƒ_xò\ß\ï#Š\Ë#2üt\ÏÀş\İïŸ¾\ÙJ”ô.Qü{ıW\ß#Ÿy4™(ûm\ÈX\ÙÄ¥\ÓW›ˆr ƒ–ö¯\è2®­\Äx\ÆU>·\ë°\åZ\Ğ\ç\\qÎ \ë\nÿ,/Ş±6\ä\ZôlT{3\ÆG‰*\ëü¾@ğ§T%\Ú(\äkşa?yK\É&¢O$Y|À1¼\Åcfc®¨£\É¿ˆş¿|SlSZDˆ[ôõ™6í¾.\æD\Ïg\åÇšşŠ\Ğ7è§¬„i4ÁşLYô>\Ëf\Ëi#©ô\'d\Ë:KwR:u\Ò],•–R&m§Lƒnf÷D÷Eß¢‹\è\ï\è\èS\ì\ê\èc˜ÿ\"ı½şMeTG›A¿<ô–òuG¿Bfº\ÑZ\Ú\Æ2\ÉE?Áû°\ávºƒ¾\Í>}Z\Ó\éjÈ«§FjŒ>ı€\Ê\èfõ°á•¸\'\è6:ÁŒQw\ÔK‹i	rGô\'\Ñ×¨ˆº\ékô\r\Ø\ä`S\ê* \Ë\é:ú2\ËVşĞôušf	|§\Òd8	M\é\Z¢\Z¥\Ç\è,•µ^1¼ılôM2R\Z•À&/½\Åj\Ù&ş š]ı9]J\Ç\è{X¯xO©—ª.nˆş}ô9Ê §X<{š=k¨6\Üzöª\èı\Ño!#‹h9<²zz\é\Zz–¾OÿN\à£iu@ó,Ÿi¬ÿ	\Ï\æø\åeªÀjw\Â\Ú\İGaD\ä8 g\à›¥\ÓôKg¹\ì¬—\İ\ÆşÀxI¹G9ªü‹\Ê\ÔG\áo;\ÂGAz\Ä~~‘^bÈ¯b\í\ì3\ÌÇ¾\Äş\æaş6ÿ“jV¯Qÿ¢5MŸşKtsôd¥ú$]I\áÛ¯\Ñ¥Ò\éôô³°U¬Ÿ\İ\Ï\Â\ì4{›\Çñ%|÷ó»øƒü›\Êf\å6\åYµV]¯^®¾¨ş\Üğ\ÃM&—iúƒ‡¦oŸş\æô¢OE„\ÜI‚ü\"j…G¯BV<H\'\éeHÿ½J¿ùùk\Ùöih	°\Ø\ì›\ìö#ö[¬’\ä{	_Ë›¡\ÕÇ‡á§«ù\íüh	\ïSü\çüUş;şGÅ ,QV*{•û•°2©œR~­Z\Ô\"µB]®nQw¨QD¦\Úp±¡\Ãğˆ\áq\Ãs†wŒõ\Æ>£\ßø\ÓÕ¦k\Íÿt¶\ì\ì¿M\Ótÿtxz¹kF&]	O|•@\ŞE~\0şŸ¦w…VÀŠa÷j\Ö\Ê\Ú\Ø&ö)vó°«\Ùõ\ì\ïØ—\Ù=\ìö-¬\0k\à&\Ø\î\à¼ƒ»¸‡_Ë¯\ç·ğ£x\ç\ß\ç?\á¯ğ3°<K±+e¹²QÙ¡\\ªa\rA\å€r-<{›ò˜ò’ò²ò¦ò\å¢–¥.VC\ê•\ê\İ\ê\Ã\êQõG†O\Zñ~Àp\Ò0eø‘\á\ÃFn\Ì1\æ+Ÿ1>bü¥\ÉhZij7\İhú\Ó˜ı,•Árm~µ\à\ÙØƒ‹ùc<]=\È\Î\0‘\ÏTJ\Æ\ÊˆCv\ÅPƒ2¸$‰yØ–Á³\Õ4Áitªağ\Ù	ªe/\ĞA#WP‰\Õ\Óa¿\à§\Õ\çùEôc\ÖÃ²Õ‡•!\Ãx=jt˜?\ÍO°õt”\×óKø½\n±7\Ø#ôòı\nºƒ]\Îô8;\ÃÖ°Ï³:vş…g*\ìZª>ÀU\Ç6²w\ĞUj}ú\ã« [M¿ ·¦¿ª&ªŸC}š¤»\Ño\Ğk\ìQú33D\ßFuSP\\¨27#ß¯#QõvbŸ\Ä~\ÌF0¾DGÅ‰bª3®S¯¤w\è?\é-\Ãqd\ÔzT\Ò7§½\êW\Õ_E\ë¢\å\Øa\Øeôö]?]Œó²\äŒ\Å\è2\ìôxÔ’j\ì\êv\ÚA}ôyT½Û¢\á\è½\Ñk¢û£>úGğş™-cfc\Ø“à¨§\ï\áıEú»	ûğ\âÿ\Ş)0\İGSô[fe…¬\Zû\áŒaŸ\á°\á1\ÃQÃ·\r/\Z—\Ã\Û\×\Ò=\È\è_\"›\ã±7ıˆ~Kbf\Ä&›–Q\r\ì]Û»h€w+\ÏP\Ë!?öl	\êøz}%H¹\ZŞ»ûù\ìwP\'.£o\Ó+Œ³,¬\È\rıf\ÈiƒŸwú!Dğ\Z6Lªvı\ëNb«xúœtª\Ölúı\ZŞJ»–¡.4³K \ëOô)êƒ†•\Ô\Î\Æ\'i5*k³òOğ÷Rf¡õl	û:øz°C“(ŸV~\Å8-›\Ş]Å½\Ê38c¢À\áôÊ¥‹\Ø^X‘Œuœ¥¶…j§·Á†—‰œÎ†uÕ¯]³zU]mÍŠ\ê\åU•\å\Ëe¥%\ÅE…K\íK\n4\Û\âü¼ÜœlkVfFzZjŠ%9)1aQ|œ\Ùd4¨\ng´¬\Å\ŞÚ£…‹z\Âj‘}Ã†r1¶»€p\ÍCô„5 ZÒ„µI¦-¤t‚r÷‡(1J\ç,%³hõT_¾Lk±k\á›\í\Ú$Û±µğ-\Íön-|FÂ›$|XÂ‰€\nÀ µXû›µ0\ë\ÑZÂ­ûúG[zš!n|Q|“½\É_¾Œ\Æ\ã\\(œe÷³¬uL<«e\Í8\'s\"Œ\n\çØ›[\Â\ÙöfaAX)lqõ…Û·vµ4\çt—/³&·½7Löõ\ád‡$¡&©&ll\n›¤\Z\Í+VC7i\ãË¦Fo´Po#¡\Ï\Şçº¬+¬¸º…ô6‡³®|\İ:7„ğÔ¦®\ë\ç\Ï\æ*£-V¯&†££\×ká©­]ógÄµ»2À\Ë[{F[¡úf8±­Cƒ6~]wW˜]•šX‰XUl}{‹Àô|F\Ç\Ù\×\ÛûG?Óƒ\ĞäŒ†i\Ûş‚HNóXô4\å´h£]ö‚pC®½\ÛÕœ7N£\ÛöOd;µ\ì…3\å\Ë\Æ-)1Ç\'%\ë@B\â|À3;\'!I. ¶m³e\Â\"ûF$DXsk°¤Ë5­\Ï*\Zu¯^\İ\\\á>D\Äk\êµ¬xÁ6Z\ì\Ú\è	`?óöBŒK\Ç-$Š<™M5\Ì\ÏÀa‡#\\V&R\ÄÔ„˜\Â\Æur\\[¾l\ß$_i÷[4tpµÃ·®\î5•pAğM“N\ê\Å |hkWl¬Qon„œ•\î0\ï3S33\Û\ÅÌ¡™™Yö;2ù¨|\È›‹fÿ%[2\ÓZú×„Y\æ\ÇL{bómö¶­;º´–\Ñİ·mF±ùU³s:Nk\êRr¹ñ\\E\Î\")/›%ƒ®„°ZˆF™\Ô}aI)Lk\r[z6Ä®\İñ\É3i2\ÏcšŒ¾#¸d7Ç¦[^\ãX8^»`¼Àº„QöªE¼­s\Ç\èhü‚¹V \Ñ\ÑV»\Ö:\Ú3êšŒ\êµkû\è1ş0x\Ô\ß\Ò3\Ğ\É\èñ›rÃ­7wcıl\r’•\Óúq;»aë¸“\İĞ±£\ë˜Oo7tvE8\ãM=\ë»Ç—b®\ënEœ\Ëg±b¤‰µ1$z„›\åT\î1\'\Ñ!9«J„»\'Iœy\Ç\È=\Éc8‹\Ä\áU\Û|\Ş8õM´ş(g\ÓF\Ó$op¦‘AV(Ş¤N3\Ê6\r\Ó\\yšQnv­duXŞ«?[¿\Ùònı¦³õ\Ô\0\Øò.Ë«\nR\nR\nqa¸ø@S¦>p\Z\è/¤©SĞ…\'2¸ğœe!t®(1”\Ä_œ\åQ=	†²¬\ÕY2»3û3\r«³V\æ^Ÿ{·\á®E[J!#–Z˜l1g11\Ódtj\"nQ\rL¼Ù™v¨€iU¼ %U#\ÍRe\á–I~Ó„¶¼\Ã\ê€i;…m›,;÷¾\çØ»\éŒ4²A\ÚH;÷²i\ÕY™™©\é¸\Ä\Û^ÀRVT×­\ãµ5EE\ÅEö;xşS=WMö”\×\í\ŞtM\ï\×Ï¾\ÌJ^ı\\İ†]õõ\ë0\Ï+znú\Í>qÍ˜»­Ì¦>÷AmR\ê%/<öØ“»S“Ä³÷-\Ñß¨¸¯Ë¤{YŸJÙ“r—A‰3f\ëy}JoKy“›’\'yĞ™¢.Ê¤øŒôôø8cZzQFM²RgR¦S[Zs$“E3Yf‹vf.YZs\Ø:f\å~\ë;Vş{+³\Æ/*Š3‹©dĞ™\Ù;ff\Î\Îj¨—k\ß;\ì«ßŒ\Õ;\ŞC\Ût¦\Ş\"#Uo\Z\Î/°µF£}IQQ-¢–™¹¢z\åJ*›\×<\ã½ü±O²lÛ¶†\r\Ãe,û¾í½Ÿ~\ì.>6m=\íY»%ô:›ú\Ë\Ï\Å:\à~÷\Ë\ê:*fkQ)ŒÙ™\ß`0\Z2Œ™	5J¹\ÆZco\æ-\æk³=AS*K;\âzJ•\ŞWúu\ãÃ¦‡0>‘.=Uzº4‰J+K\Û1q²ôµRc©3\'¯¦\ãCr\Ò`*PM9ù™pY$\ŞT <·X5YRRŠsóòŠŠ\ã“-E©)\Îµ=)Ì—\ÂR&y«39\'·(?8_\ë\ÉcyÀ-Dt|!*É”\× z\çJ\Ø]\Òbg#Z=\Ú\Ò\âšbçš‹j*‹_*~­XI.¶*V¨X+®*«\Å\Ù%¿ŠùZ¸8öB¶—\ßÛ¹×D{o\ïN\ÑÁ\ç\Ò\ë\â\İp¦\áKI]MhË«Ø°c\ïN„Á‘V±rEuf\ÖJy\Í\Ì@jƒKŒF	Í€˜r\Ó\Ôî»ªZ¸,ô@Işô›ù\Å[\×öWL¿¹¸aecùô›j\Ñmvn\ßŞ¹\ë²\æ/Ÿ\íæ»¾ZQ¿á¦»¦9o½gÇ²\Ök\ï>ûb–4½Uİ†\ÜLc5GSK,m2z\ÚiMH®1g&&×˜\Ä\Å(.†L\à¸p-gM\r‚ª&.J2Z8¥\Õ4®*\nƒ\Û\Óz,\Ì2É8S%\'V&•–Q•Ñ“¡¼“Á2„—ÕˆŞ™š·¸&#++G]­8­\Ù5¦L²bg—#T?1J\ÅÓ‰3oeFU¨\Ù\é\ß‹9Ø±\él6®øg=»¹\Å\Óük‡c\ïğ&Ë»¯SÃ™•\rÒµ,uuŠôk\êj\0¦$‹\Ø\è&ã²³-l\éh¯AÅ¨:}‡Xôq\Ï\ïxu\ãD9F†\èoœI‰)\ri–´l\\R­\rœ!ˆ>‚qLVwZAZZ3%)ö%\Å\Åb\Ë\Ô%1\Çôû\Ì>}cSaÓ§¶oİœ½¾¶÷\Ó\Ùj\Ñ\Ù$ş‡ø±½-IùEb [\ÔÀ;ñ,ø>j`2\î·Gœ…FÃ±ôcV\åb\Ûcø‰§¦&&%Q®¥.I&s\æ9U/Ó–_•ß“\ï\Ï?”oÈ·$k,\æ,Qøò¾Ùº\'ª^\ê\êÊ¹Ú·\"¥@Cñ\ËH7Š\Êg\Ï\ær\ã×ˆºw\'ûW–´\íÀc½_\Úü™\ï?ûÀ‘}MŸ\ŞP;f8Yğ\ê‘\ë\'½)gª>7\İS\Ñ\Û\ØŞŸlú\Ös-\ÖG\Ã\Î³A5\Z\nMš¹\Ê|\ÒüšY­46s³™U¬\'Ì¦\ã<ŠoSpòğmQ\Õ\"¾H›¿ˆøù‹@ız\0s\ËØ¹½b°\Ôc5XHFl_RÎœ]\Ëû\Î\Şk8şşôƒïŸ½MT\'+şk\ÃË¨Â“\Î\ê•*+S5‹–Ò­²\Z\Ì\êI+\Ï\ÈL\áé©™)Ii\ÉdIJcd\á\éq\æ\äEl×¢(e&\Ş\ÈR’c…XVœ\×x\Ø‰’½¢Á¼\Å\ÜnV\Ì%–Ê”])<e’©\ÎÄ¤´\"¾‹\Æ2§2y&B÷d\\BMfv\ÖÇ¸—\ä\Ò{\ë7‰\Óòƒõ\ï\î\Ì~¬X›XZ.««“ñBy\Å!mEm(Y&Q22Vd\ØQ\ì\Ö{W\ßº\"PÔ´\î¢\Úş\ç\é7\ïU‹Ú¿pm\Ç\Ò\ïXVom{õƒ§”\"\×n‡±\ß@l\Ä\Ù>rŒ\â°P\çœq\íqüP\\8n*\îT\Ü\ï\ã¶¸¸ƒqc@£	¿’L\ÌI§ğÄ¨\ĞN\Ü\"\rF“\Z\ÏMEL{9®`išmÖ\Z‡~ „%\È\Ğ\È\è`Ã4˜\Ë\Ğng\Ù\Óo²lõI¦Nğ—O¨E8@\Ø<;\Äœr–\nû\í~\È6LN~o0\Ø=†ƒ†1 07%\\)b4c	e«\çX¢\ë^\Ók8ş\çVx£gr1Îªt\Êc_;F–\èû\Î\ÖE«\ïûJ\â]–GÇŸˆ;‘8™c6§³\rübckü–Å$>i|2\ç»ñ\ßKøIü+	\ï›ş”˜˜—œ—\á\ÌÍ¯\Ép&¥\Ô$gœ\Ìx)C‘….yqƒì“²\Ğó[œ	\ÉI©\íI=I<Éš\ÊDd\çÖ°©\Â\ì‰|­FöKJc½£<\Ö[ód\ïLNJ®÷\å˜½+5™7¡.JµŠ\\º\ÈD¬2£`KKÊ©\\¼k±oñ}‹\Õ\Å\Éf\'Š¶9;\ß\ÛóÆ¦3rûl:ó.ŠÀ9gº\ÕY’\Ş`u.N\Æ%×‚K^Jƒ,j\rgeL… HÆ€Hö }d†\ç,„’0\ãL\Ìg‰.<¿N\Z$\è_w (\ï”ê“œğR’Pš$\Ô\'9\á,’BQœ£õ¸Cğvî¥†#Ç®\ÕZhE5)òş$M†&cÿ3³®|\ë\Èô\ï®ó²ô—Ï°T\ãY§rµkıb\åŠK.«¯gl[\åW\î\â¶W™\Õù»\Ó\Ï|ş¦\rl\àÊƒMMù1˜øˆ\ï\×{ùqÿ\É]\Éõ4g›\å§Cüª~\îSš\Şjü2ªCmc3Ÿ™\ÖMo¦¦¹\Ô>ôS‚(\Ãw\éõWt‹)Ÿ¨J\â«q\ç{	\İ	Ü—øcd\Åøv\Ñ0\×•ô8³±ÿ\ä“|RÑ”!\å«\rj\ÈğY]z• \rÄ‹#!*i;\î¹6[|\Ø»K½’\Äİ»4X^\É/GŠ\äÂ¡+\Ô\Å,:¬R:\ë\×aY\Ù\çt\Øø6\Ñw\Ø7t\ØLEÜ¯\Ãq4\Ê\ï\Ò\áxõ9E\Ó\áE\Ôkú¥\'\Ğns³\'\Zš\Ó\á$º,ùÓ³~;˜|\\‡\á6\Ëj\æ¤Z\Ö\é°B\Ë,\ëuX¥xË(Ár…_«\Ã&\êµ\Öa3¥Yş \ÃqÔ’b\Ğ\áx\îJù„/¢\åi\Ï~[¶\"\í:œ¨\ìHO\Ö\á$ª\Èò\Â¦\n¯\'e}I‡U\Ê\ÉzP\Â\à\ã³N\ê°J™Yß—°xc\Ök:¬Rj\Ö6‰¸dıI‡‹¬¨„\ÍÀ\'X\ÓtX%«\Õ&\á8_k#¾Ùµ:9\Ù\r:Œøf_¬Ã™}Ÿ#¾\Ù:Œøfÿ£#¾Ù¿\Òa\Ä7\çaF|s^\Ôa\Ä7÷S:Œøj\Ù:ŒøjŸ\Õa\ÄWû_:Œø\ß)\áx\á«\â\×aøª8¶\ÆEÀ§–d\ë°J‹KNk)Ù¨Ã°¿d«„“D\æ—xtX¥¼’„-R\Îm:,\ä|M\Âi\Â\ç%\Ï\ê0|^ò]	§{J~¦Ã°§\äM	g\0Ÿ^\ÊtX%­4CÂ™‚¾´V‡A_\Ú$\álI¿S‡ı^	\çŠ(½M‡‘¥÷H8_\ØS:®Ã°§ô)	\Û$ı÷uXĞ¿,\á¥\"J\ß\Òa\ä@\é%\\&üS–¨\ÃğOY\Ì\ÎrQ	\ÊJuX\Í\Òÿ³0\ì/“ùc–\ë*Ûª\Ã¿KÀ	1úı:,ğ\×KXÆ¥\ì~z¥N\ÚO~ò\Ğnr‘½F¢uR¿„7‘†Ğ‚:•†Š\é£aÀ\â\ê\Ş+)4`À_¨Y\â]ÿCI•³–iÔ™\n\Í\Ò€Ûˆ>¦o9­Æ»Š\Êu¨ZbÁ1€~xöÀ† \ä\Úy´aÚ‡k¨†1\ï\åz©£\ï;\×Ì£\Ñf©\Ö\Ğ%RJ`\Ö\ê\ĞZ…·†*¿	X7f}˜÷Á³A*=¯”’1G[>Ï®\ÎyøoI\Ï\n¿õA\Æ úaº8¡\í¿\ïs\rX¼\å…MAi›ğ‘†± 	\êR·#\ZµK~Š¤¾M¸n\î\İ\Ò÷.\Ğ>¤\noHN!­\â<6\Å\â\ìƒ^a“´û?’\Ê#óKĞH«ö\Ì\êõ\ê\Ù[.£\ì£^\İ\ê\Ír¦_z\Ñk–\Í\Ú>,g¼2S;p\rI«c‰e\Õ*\äR“´$(½<\ã·aØ¢Ê¥\çb,£¼\Ò÷}2\ÃD\Î\rI]ó\ã\î\Öe¹¤m‚sPJv÷Cÿ ”ó¾&­vI}n=\Z±au@‡K®1Æ·6ş^=\Ûız=\Ò7™±\Õ\ÍDÈ¥\Û’\Ú4©a¾U3‘¾\ã)»^6ZŸ”\Ó=ƒy;¨{Ä­gj\àº dz¤W¼\èc²\İ:&$=-2j.§}r\çKH~a©ˆ\ç \Î5£Á-ù÷\éZ½úJcûQH˜ó\ÂnP\ni1\ìœ_½ºw}úJ¼’>$GsQ\r\È,Ö?\'fjk`v-bnPÊ›“!\ê\Ååºµ.\İÿnYõ4}—\Îø¬O\ê\Ş#±1~±Ã¼zû\å¾ó\ë9\â\ÃU\ì\è}º·cæª½K\Æ*–šô¡[_¿WFm@\Òø\åŞ‹e\ãäŒ­d~v{g3K\ìü+ô\ÈJkDn\î\Ó÷V¬\î\Ì\Ú1(Gs\ÙüĞ‰ø\ĞúÜº^)!$=İ· 7=´øÏŠ\ÜvÏ®p·\ÌmM\æÀÒ·™wÁ\Ùz‹º°=¶ßƒzÕˆí¦€es\Õ36;(#\â¢+%\Ìj!\×-g\ç2-¦½Oz\Ë/w\Éş\ÙU\Ì\è’5SÌ»¤\'†ubÅ¼”ü3\ÏH÷\Ë\Z”usÆ¶\nyö1·gj%\äŠw…¤š_a+du\ZE¿\ÜK€\r\Éy\ä(@»d\Ä\"^1KùWÃˆÌ˜­g–Í¨ô8÷[Ñšy\Ş¬8Zqı¤Ä·\0Ó«\ÈÍ‹q´\à½Ib;)OS¢u\Êl\nœ\'×´Y|lŸ\Ä<\ê\×}>—£\İ)6™™Š<\ç^9»ô¡Y\î\Ù\Ú\Ë\ç¹óh~µŒU¹:\ZÛ¿^½fô=½GJñ\Ì\ÖD±[»umbw\ï\Óki\ï\ìi\Óü\Ï\Ì\ÔÎ‘\Ù\ê\ä\Ñwœg6§‡eı\êûy·\çó\×\Ì.óÌ“2·‹\Ï\Õ×§Ÿ€\"{eeŒYİ«GfH—|¾\ËU-ôT¬\"Ÿ›\çj©m¢Š¹ä½¨Ztoô\ZòQº…÷·3Wg÷Ÿ~—1ÿ+V½]\Ò\"¿ô¬W¿\Óùkb®\é¹84¯¶\Í\è•¤Oz\Ú;\ïw¯¼l–zx^\ŞÎ\İ\ï)aİ ”?“W¾òFdü/—Ñœ:S\ç(} İ¡†¤Ç…üş\Ùõ\ÄìšŸİƒzEù?¶«üz~\ÌUŞ…9ôq+šËr\í\çFn\æ\ŞKœ9ı-¶š\Øı[Fu\èC1ş¿\ç$\ä\İjH\Şõ\ÇÎ¡}ò\Şh„\æ\ß]ı\×ÑŸ‘7¬\ßÿyõgó\İÅÇ˜·\æ\îX\İR\æ¹ûx&b®ùz÷\ßdíœ—\ÏÕ°ğ¼_h‘G¿‹\r\âì™‘ O\Z)ö$P‚{ø\Zª\Ãó—†\ërŒ\Êñ|U#Ÿ²Ä§#Û©M§¬\Â\ìr\Ì\Ô\èp\Æ\ê$\×JªÅ³€hBú\ßv\Öı÷OÆ™¹\Êyoö<\ì\Ü\ï÷\ìv¹=Ú£Zg¿G\Û\äòÒš|\Ã~ß°+\èõ\rişw…\Ö\ì\nºş¢J!L\ëğ\r„& m\ßòÕ««\Êq©®\Ğ\Z´m\Ş=ıÁ€¶\Íğ\ïóô5{]\ë}}32\×HŒ&Pk.ñ„\èUUZ\É&¯{\Øğ\í–Î‘Ì§\Ør)«SÂhÃ®>Ï kørÍ·ûc-×†={¼ g\ØÓ§y‡´ H·whí® V¤unÒ¶\ì\Ş]¡¹†ú4\Ï@À3\Ò²ŠYIX³oÏ°\Ëß¿>Ê£5»F¼C{¯\î-×¶ùz!z³\×\İ\ïp–	\é\Ã^·×¥u¸BC}X\\µªº\É7ô\nÛ†÷k¼Gywk}€w\Ï\Ğ2-¶v7¨\\^Lú†=Zh\Ğ5ó5w¿k\Ø\å\Æ20ğºX‡kH\Ã\Ü~±~/\Ü\î\Ç=nO \àƒ:± \ä‡\ÜıšW%\Zòh#\Ş`¿tÃ \Ï\×\'¸³ƒ0\Ä\r§fpÁ\ÏP\Ğ\ëµ@hx…&=\í\Û\çv!\ŞÁa+8ˆ)Á\à!\æ¡L\Ä\Ñ3,M\Ø\Z\0(m…úA”x‡úB \\j ¸À3\ß\"[B‹gx\Ğ;$)†}—C¬ö»CP`Ÿ×µ\Ç\'\æGú\ás­\ß3\à‡G|\Ú\ï>$i\ï\Ò\àm\Ğ\ß\ry\İ wùı¸q\Èí’˜»½\ÂYš\ç\n,f\Ğ3°_\Ã\ÚÈ!c\Ğ; \İ\Ô7R@\×\çG¯GRÒ›½!al\È-ü¯\íöaÉˆEƒ\"O°ôa\âDj L¸L¦\'†ƒ®=®+½C\í	º—Åœö>oÀ?\à\Ú/T\î!\ÏHÀ\ïò\Ã4ôÁÄ 7 rÿ°o\Ğ\'¥Uôƒş5••###ƒz\ÂV¸}ƒ•ıÁÁ\ÊÁ øÛ’\ÊÁÀ.—Xx…@ş•#`=’eó–Î­›\Z;7nÙ¬mi\Õ>¹±©esG‹\Öxñ¶––M-›;\ã\ã;û\á\Ö¯	‹˜ÀP¬ (=z-&#Y¬¹w¿¶\ßœn‘mğ³\ÜG±´Dr\ÈE|±ı†@\î\Ú3\ìñˆL¬ĞºÁ\Ö\ïB\Zøz\Å6gp1\";GD:y8ğô°\ÇDœwÃsv‰úöx$‰ñ,Bƒ\ì\í\r!\Zfú°£\æ-¨80cy\Ö³\Ì\"Û´}®«\æ\n C\æsWhÛ‡d\Î\îŸYÖ¤W.¤·Kø=n/ŠÎ¹+\×\à\Å!™m‚\×\Õ\×\ç9¬–Uy™@K\ß\Ê\İı!£¼ƒ^± (‘t#¾\á\Ë±$•ù(‘¾\ÔP\ï€7\Ğ/ô@V\ÌİƒHTØPù÷k±\ä\Õ=´P‘ô\Ç\Æ\İs‹\Õko\ÈjP÷Ü\á!}Ãºİ’8\Ğ\ï\rôa\íózFb\å\êœ\å:DÒƒ\n\Ğ7W\âf\×³dau\çb,\æÒ­\Ş}~±\Ò\äY}\ßë‚ \Ç\\#¶w4\â(YUSWª\Õ-_U^USU·½\rÈª\å\Ëkjp­[Q§Õ­¬]]»:1ş#v\İ\ÇnF1ª\ÔÍ“û«ı&I\Ü\ê\Ìÿ˜e\áLB,·o- ™\Ãî¦…sk:¦Uÿ\ĞcşŒSnPQ¾£œ\Äu|şüü…¯\r.|mp\ákƒ_\\ø\Ú\à\Â\×¾6¸ğµÁ…¯\r.|mp\ákƒ_\\ø\Ú\à\Â\×¾6øøkƒ\Ù\Ï¼ôQŸ,\Äf>‰>–­>‰	- =wöbY5¨fp­ôÆ—\Ó{ ¸…Ÿ:,œ›á™¹¿òW\â\Ü\ì%šO\Ãl£}òó…óg\Úõ\Ó7$Ÿı|rWÎ§>\ßü|Où>Ò‡>Õ¦®S×ªM\êJu•\êT/R\Û\Ô\Õó©\Ï;\ßy\ŞOtæ°­\ç¬\'†i#¶4ó\ç\æ°mú½\é\å²x¥\Ğ/;²d\Şü,\î¯Í›¿\Ò7µ¼\Ë+ıÿ\ËS´˜~J\çy}›:•¯P2cd‹N)_°¤W;\'•»\'’Óª\åNjG\ãV6\Ñ\Z\'ŸrD\ã o‹”/¯>&€‰ø¤j\èo\"\r\íšBc¸29v¢	ú›&\Ò2…øk\"\É)’ï³‘ªš0a±V·7¦+WS<\Ê\ÙÉ¦@¿½}>ú^¥•B\Ø\éœH¶T‚¾7((C6¥QÉ¤jô\ÍJ\åJ²P$)¦\'))«nŒWš«$IVQlŠY1Eªm\Ú	EüÙ°S¹a\"n‘°ï†ˆ%£ú\å:\ÅD\é :ª,[ò3J<U¢‰•tN\Ä%VnLP:±\ÌN¸Å¦ˆÿ¬Ÿ¼:•¡A_‹’G™˜»\\É§ô­\Ê\âH†m\ê„r»$û;!ú\ÖE\Ì+D7‘˜T=\Õ§ˆ¿+·\Â\ã·Jm‡\'ŠVUSc‘RBUŠø	M9\è ø\Ï\â\Ê( Q„i¡EhFa\Å(ù1s#h*•+É¯Œ\Ğa´û\0«™I`iIõ1%[±\Â–ğ6g\".IXf¤¦I2\ëDBRu\Ã3J€¶ qœÈ²VûN(er)\Ë&¬¹‚Á‰K€\ë²b±\0c¦ˆÁ3J²Xz\"_z \ÜhÃ˜Q²b#\ÆÀO	\ïğ—ùE|\ÅOú\ÈşõşE½ÿa¬NñS\Ğ\âœ\äÿ,úÓyü\r\Û\Å_¥û\0q~‚?£\Æ\Æ\Î\'…ügü5 \ã>ô\ÇĞ¯@<Rğ=\Û$Ÿœ@\Û\ï‰$fŠ\Åò\ç#J°\ê@V®¤fV7ò\çø³”?E¿ı³|Š– ?‰ŞŠ~Š\é{\èŸàµ´ıQ½ÿZ\ä4Š?‰3\Ó\Æ\'\"IÂ„p\Ä$º#£\è¾¡Ø¨½\Òö4ÿœr@ú\ÍHQ°L-µ%Ÿ€<\Æ\äÁH¾-µ1\ßÏºØ» \Z£WDO©üHr8ò´f;\Æó\ÃNk³\ĞY\î|H©*¬*¯zH\Ñ\nµr­N{Hk´ğ[\É\0\ça\Ãò›p\ÅùÌ‘=hN´\ÃüÆˆZn<‹5‰uq:„ë˜„zpõKˆpµ\ÌÎ¾#¡~mA\ãq\0\í \Ú!´«H\ÅõJ´Ï¢}\íóD¡ |øÁ\á‡~\É\á‡~pø%‡_j¡	pô€£=’£=\à\èG\äöö€£Gr´ƒ£\í\àh—\í\àhG;8\Ú%G;8\ÚÁ\Ñ.9œ\àp‚\Ã	§\äp‚\Ã	\'8œ’\Ã	\'8œ’£\nU\à¨G•\ä¨G8ªÀQ%9ªÀQ*É¡C‡Mrh\à\ĞÀ¡C“\Z84ph’\Ã8,\à°H8,à°€\Ã\"9,2>!4Áq\Z§Áq\Z§%\Çipœ\Çipœ–§Áq\Z§ùÈ¸rªñ°œ\Ë)°œ’,§Àr\n,§ÀrJ²œ\Ë)°œÒ—”\Î\àH›h\Ñ¡	\Ş)ğNw\n¼S’wJ¦WMğ†ÁGa\ÉGap„%Gap„%\Ç8\ÆÀ11\É11pŒcLrŒ\É\Ä\r¡	¿=)ÿ\æ\Ğğ«X—‡+?\ÄJeŞ–ızEöŸ§q\Ù’ıg\éj\Ù_Iu²¡\"\ÙC\ìƒd3³ˆ­.¹1%`\Ú.4\Ú}hG\ĞN¢™$ô\ÚkhQ^\ë\\¢&›¶˜\î314˜N›x²q‹ñ>\ã\ãI£\áˆñ´‘k¹<Q\ÖQ”ú¢¼\Äõ÷h8DpmP¯\Ş\Z\Ô\ÙZ¼kx3\åŒöû2öR;YÆ”±/–±\Æ8~1Se¥Ã>‡\á¬Ë™P´\Îö\nZ]Qñ:T¦[Ÿ|;\Ë)Zi›dOÇºR§ı\Ûh\ãh¡]V‡VVVˆf“¸2\Ğw9—\è\"ŸF+F+@Ó„\n\Ê\Ì\Ä\İMjŠ\ÙyŒ\'²‡&^H¤8¡§¸|\'\"\ÅU\è&#\Å[\Ğ=)\îµ5Æ±\'©X\Ü±\'¹\Ç\Ñ‰\Ø^\Çô7c\İ7\"¶\è‰\Øj\Ğ\íŒW »4Rü¢­1‘m\'›*X;õ¾\ëı¶ˆ\ím\ØJ\Ñ9\"\ÅE‚ºŠ\n1[Êº\èuô…:\×Ò˜&{Ä¶İ’ˆmµ 6S±<3R¹4Ï€&zeış\ëR™s‘\íŒ\ív\Û\Û`ÿ‹ôø™6©¢{©p’]âŒ·=]şU7\Ú\"ñ‚\çÃ¸Ş‡Eÿ„\í¡\Âm÷@+|\Òv·­\Âvkù¤\è[`÷RE\Ävµ6\Éw¦\ÙÙªlÁò\×m\Û\'l.\Û6\Û\ÎB\à#¶\ËlO3©›uñÇŸ´µC\àF¬¢0b»¸pRš\Øj\ÛosÚŠm«µ§…iULn]ù\Ó\ÂTÓ¾ş-+œ9¾½n’¥8\ËL\ï˜›.5­7­5\ÙMKL‹Mù¦tsª\ÙbN2\'˜\ã\Íf³Ñ¬š¹™\Ì\é\â\ç\â\Ï+Ó\â¯\×É¨Š«*aWûKS\ÎÌœ>A\á4¥·u¬gm\á)7µõj\á÷:\ì“,~ë°Á¾…SÛ¨­s}x•£m\Ò\İ®s´…M\í—v3vk7°a~\Ã$£Î®I¨\ër\ÅQ3º\î–\Üc\ÄXöu·tw“5s_ƒµ!u]\Ê\ê\Ö\æó\\zô«c\îe\æ‡\ïj\ë\è\n?–\ß®@4¿»-|•ø™ªc<™\'¶4\ãI¢\ë\î:¦úyr\Ë6Wı\Í\İ {]’!›“@FÅ¢™y=i‚õd½ CŒbtE`]\è@ŸHE’®(>QÒ©LĞ¿¢µ4kš¤)$zEÒ¼RHóh1\àm/*’Tvu	*\Öe×¤a¥R\Í’r›$Á“›M\n²1©,\\9GR¨“\ÔÎ’\ÔJ]\n›£±\Åh\ÒKfh\ÒK@\ãø¾<\ëlby\èÀóâ—¿z\ì-´ğMûú­\áC½š6~ ¤ÿ$XQO¯»_ô.O8d÷4‡Ø›µñ\åÏŸgúy1½\Ü\Ş<NÏ·tv?\ïô4G–;—·\Ø]\Í\İ\rõ]t\İ8«««ş<\Âê…°.¡«¡ñ<ÓbºA\èjº\Z…®gƒ\Ô\Õ\ây\ß\Ş5n¦õ\âwAd?Á\Å#‡{rº\×gZü\ëDB[[`={\\%ö-rt‡\ì\ëÃ‰hbª¼±¼QLaŸ‰©$ñónú”õÀÚ‚\Ü\ã\ì}\ÊtŠ}=Í¸–Q[¸vk[¸ cG—H•°\Óuş˜\ÄKN[©\ÅÛŒe\Ã{>%\Îû\n\ï\n…\âr\à)¹-\\\Ö\Ñ^¹–˜LP\Õ\Ó\Ü\r\\\ÅNQ$n<.®e2:…IŒ`A¡N@&~#À§.3™¸xTN\ä\äWûÁ	~\r\Ïq|$R)Ÿ—ù\ÈÄ’Bñüœ¨¬õx>}$§ ZüAXE_\ë)\å\0.?\\7V8V>Vg?´ğ¶‡\ÄQ\Z©|H¡ #0\ã€ÁnŠıtô\İ\ÉË—Š\Ç\àpt;ò7^\èÃ®v\è¿#§\Ï:6 K\rHñÁ™€\ÄğŠ\Ç&¡¦\Î\"\'C’E*ü?X\Û6\nendstream\nendobj\n\n6 0 obj\n10825\nendobj\n\n7 0 obj\n<</Type/FontDescriptor/FontName/BAAAAA+Arial-BoldMT\n/Flags 4\n/FontBBox[-627 -376 2000 1011]/ItalicAngle 0\n/Ascent 905\n/Descent 211\n/CapHeight 1010\n/StemV 80\n/FontFile2 5 0 R>>\nendobj\n\n8 0 obj\n<</Length 272/Filter/FlateDecode>>\nstream\nxœ]‘\Ïn„ \Æ\ï<\Ç\íaZu»‰1Ùº\Ù\ÄCÿ¤¶ 0Z’Šñ\à\Û\Û&=@~\Ã\Ì7ùf`usm´r\ì\ÕÎ¢G¥¥…e^­\0\ÚÃ¨4IR*•p{„·˜:C˜×¶\Û\â`jô0—%ao>·8»\Ñ\ÃE\Î=\Üöb%X¥Gzø¨[·«1_0v”“ª¢\ß\ç©3\Ï\İU\ÇFú´r\Û\ÑKş\n\Ş74\Å8‰V\Ä,a1\0\Û\éH\ÉyE\ËÛ­\" \å¿\\²KúA|vÖ—&¾”ó,«<§È§<ğ=rq\rœ\Å÷s\à9\å\äùû¢ùµ—\Èu\à\Ç\È9š\Ü\İ»aŸ?k bµÖ¯\0—³‡©•†\ß1³	*<\ß;•„\í\nendstream\nendobj\n\n9 0 obj\n<</Type/Font/Subtype/TrueType/BaseFont/BAAAAA+Arial-BoldMT\n/FirstChar 0\n/LastChar 11\n/Widths[750 722 610 889 556 277 666 610 333 277 277 556 ]\n/FontDescriptor 7 0 R\n/ToUnicode 8 0 R\n>>\nendobj\n\n10 0 obj\n<<\n/F1 9 0 R\n>>\nendobj\n\n11 0 obj\n<</Font 10 0 R\n/ProcSet[/PDF/Text]>>\nendobj\n\n1 0 obj\n<</Type/Page/Parent 4 0 R/Resources 11 0 R/MediaBox[0 0 595 842]/Group<</S/Transparency/CS/DeviceRGB/I true>>/Contents 2 0 R>>\nendobj\n\n12 0 obj\n<</Count 1/First 13 0 R/Last 13 0 R\n>>\nendobj\n\n13 0 obj\n<</Title<FEFF00440075006D006D00790020005000440046002000660069006C0065>\n/Dest[1 0 R/XYZ 56.7 773.3 0]/Parent 12 0 R>>\nendobj\n\n4 0 obj\n<</Type/Pages\n/Resources 11 0 R\n/MediaBox[ 0 0 595 842 ]\n/Kids[ 1 0 R ]\n/Count 1>>\nendobj\n\n14 0 obj\n<</Type/Catalog/Pages 4 0 R\n/Outlines 12 0 R\n>>\nendobj\n\n15 0 obj\n<</Author<FEFF004500760061006E00670065006C006F007300200056006C006100630068006F006700690061006E006E00690073>\n/Creator<FEFF005700720069007400650072>\n/Producer<FEFF004F00700065006E004F00660066006900630065002E006F0072006700200032002E0031>\n/CreationDate(D:20070223175637+02\'00\')>>\nendobj\n\nxref\n0 16\n0000000000 65535 f \n0000011997 00000 n \n0000000019 00000 n \n0000000224 00000 n \n0000012330 00000 n \n0000000244 00000 n \n0000011154 00000 n \n0000011176 00000 n \n0000011368 00000 n \n0000011709 00000 n \n0000011910 00000 n \n0000011943 00000 n \n0000012140 00000 n \n0000012196 00000 n \n0000012429 00000 n \n0000012494 00000 n \ntrailer\n<</Size 16/Root 14 0 R\n/Info 15 0 R\n/ID [ <F7D77B3D22B9F92829D49FF5D78B8F28>\n<F7D77B3D22B9F92829D49FF5D78B8F28> ]\n>>\nstartxref\n12787\n%%EOF\n','dummy.pdf',1,1);
/*!40000 ALTER TABLE `papers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int(11) NOT NULL,
  `starttime` datetime NOT NULL,
  `duration` int(11) NOT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,'Super Securiteh Session',2,'2022-01-04 01:25:00',540);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firstname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastname` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `affiliation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `showemail` tinyint(1) NOT NULL DEFAULT '0',
  `privilege` enum('admin','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'abc@example.com','42870277bca861d8570ba90849ae82f9','Marianne','Dookienson','FoDiSCs',0,'user'),(2,'admin@example.com','5993fdd2eb713923083b498820f0084b','Jack','Russel','FORTH',0,'admin');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-04-10 18:43:33

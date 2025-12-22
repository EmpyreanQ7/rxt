-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: agricultural_market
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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '联系电话',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '详细地址',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `receiver` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '收货人姓名',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  CONSTRAINT `address_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='收货地址表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (9,4,'19977885727','广东省婚纱市洒家街道','2025-11-03 12:14:05','2025-11-03 12:14:05','韦瑞兵');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '资讯标题',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '资讯内容',
  `summary` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '资讯摘要',
  `cover_image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '封面图片URL',
  `view_count` int DEFAULT '0' COMMENT '浏览量',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态(0下架,1上架)',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article`
--

LOCK TABLES `article` WRITE;
/*!40000 ALTER TABLE `article` DISABLE KEYS */;
INSERT INTO `article` VALUES (6,'顶纯鳄龟','<p>鳄龟是一种相对容易饲养的龟类，对环境适应能力较强，但“好养”是建立在满足其基本生存需求的基础上的。</p><p><br></p><p>鳄龟的饲养</p><p><br></p><p>1. 生命力顽强：鳄龟对环境的适应性很强，对水质、温度的变化耐受力比许多观赏龟类要高，不易生病。</p><p>2. 食性杂：它们是机会主义的捕食者，食性很广，包括小鱼、小虾、瘦肉、昆虫、人工龟粮等，几乎不挑食。</p><p>3. 饲养成本较低：除了初始的设备投入（如饲养箱、加热棒、过滤器），日常的食物成本不高。</p><p>4. 需要空间：鳄龟生长速度非常快，成体体型巨大（尤其是真鳄龟），需要足够大的饲养空间，否则会限制其生长并导致健康问题。</p><p>5. 性格凶猛：鳄龟（特别是真鳄龟）性格凶猛，攻击性强，互动性差， handling（上手把玩）时需要极其小心，避免被咬伤（其咬合力极大，非常危险）。不建议有小孩的家庭饲养。</p><p><br></p><p>总结其“好养”之处：不挑食、适应力强、不易生病。</p><p>需要注意的挑战：长得快、需要大空间、性格凶猛有危险。</p><p><br></p><p>---</p><p><br></p><p>鳄龟的营养价值</p><p><br></p><p>鳄龟作为一种食材，具有较高的营养价值，主要体现在以下几个方面：</p><p><br></p><p>1. 高蛋白、低脂肪：鳄鱼肉是优质的蛋白质来源，同时脂肪含量很低，符合现代健康饮食的理念。</p><p>2. 富含多种氨基酸：其蛋白质中含有人体必需的多种氨基酸，比例均衡，易于被人体吸收利用。</p><p>3. 矿物质丰富：富含钙、磷、钾、铁、锌等多种矿物质，对骨骼健康、血液循环和增强免疫力有益。</p><p>4. 含有多种维生素：如维生素B族、维生素E等。</p><p>5. 滋补功效：在传统食疗观念中，龟类被认为具有滋阴补肾、养血补心、祛湿解毒等功效，被视为高级滋补品。</p><p><br></p><p>需要注意的是：虽然鳄龟作为食材营养丰富，但其饲养主要作为宠物或观赏用途。若考虑食用，应确保来源安全、卫生，并经过合规的检疫处理。同时，一些鳄龟物种（如真鳄龟）可能受地方性法规保护，食用前需了解相关法律规定。</p>','顶纯鳄龟，贵点但是好养','/img/1763191610417.png',0,1,'2025-11-15 07:28:31','2025-11-15 07:28:31');
/*!40000 ALTER TABLE `article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carousel_item`
--

DROP TABLE IF EXISTS `carousel_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carousel_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '轮播图片URL',
  `tag` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '标签文本',
  `title` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '标题',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '描述文本',
  `product_id` bigint DEFAULT '0' COMMENT '商品id',
  `sort_order` int DEFAULT '0' COMMENT '排序顺序',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-启用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='首页轮播图表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carousel_item`
--

LOCK TABLES `carousel_item` WRITE;
/*!40000 ALTER TABLE `carousel_item` DISABLE KEYS */;
INSERT INTO `carousel_item` VALUES (6,'/img/1763191809714.jpeg','食用菌','营养菌类','',0,0,1);
/*!40000 ALTER TABLE `carousel_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '购物车ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '商品数量',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `product_id` (`product_id`) USING BTREE,
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (43,4,28,1,'2025-11-26 13:26:30','2025-11-26 13:26:30');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '分类名称',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '分类描述',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `icon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '图标',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='商品分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'新鲜水果','各类新鲜应季水果','2025-02-03 02:46:11','2025-02-07 13:03:01','el-icon-apple'),(2,'时令蔬菜','当季新鲜蔬菜','2025-02-03 02:46:11','2025-02-03 04:05:12','el-icon-food'),(3,'粮油作物','稻谷、小麦等粮食作物','2025-02-03 02:46:11','2025-02-03 04:05:26','el-icon-dessert'),(4,'特色农产','地方特色农产品','2025-02-03 02:46:11','2025-02-03 04:05:39','el-icon-sugar'),(5,'有机农产','有机认证农产品','2025-02-03 02:46:11','2025-02-03 04:05:54','el-icon-dish');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (89,6,4,'elit dolor Ut');
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dict_item`
--

DROP TABLE IF EXISTS `dict_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dict_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '关联的字典类型code',
  `item_key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典项的键',
  `item_value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典项的值',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '字典项的描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `item_key` (`item_key`) USING BTREE,
  KEY `dict_type_code` (`dict_type_code`) USING BTREE,
  CONSTRAINT `dict_item_ibfk_1` FOREIGN KEY (`dict_type_code`) REFERENCES `sys_dict` (`dict_type_code`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=280 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='系统字典项表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dict_item`
--

LOCK TABLES `dict_item` WRITE;
/*!40000 ALTER TABLE `dict_item` DISABLE KEYS */;
INSERT INTO `dict_item` VALUES (1,'icon','user','el-icon-user1',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:25'),(2,'icon','house','el-icon-house',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(3,'icon','menu','el-icon-menu',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(4,'icon','s-custom','el-icon-s-custom',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(5,'icon','s-grid','el-icon-s-grid',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(6,'icon','document','el-icon-document',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(7,'icon','coffee','el-icon-coffee',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(8,'icon','s-marketing','el-icon-s-marketing',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(9,'icon','phone-outline','el-icon-phone-outline',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(10,'icon','platform-eleme','el-icon-platform-eleme',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(11,'icon','eleme','el-icon-eleme',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(12,'icon','delete-solid','el-icon-delete-solid',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(13,'icon','delete','el-icon-delete',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(14,'icon','s-tools','el-icon-s-tools',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(15,'icon','setting','el-icon-setting',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(16,'icon','user-solid','el-icon-user-solid',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(17,'icon','phone','el-icon-phone',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(18,'icon','more','el-icon-more',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(19,'icon','more-outline','el-icon-more-outline',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(20,'icon','star-on','el-icon-star-on',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(21,'icon','star-off','el-icon-star-off',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(22,'icon','s-goods','el-icon-s-goods',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(23,'icon','goods','el-icon-goods',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(24,'icon','warning','el-icon-warning',NULL,'2025-10-02 23:06:45','2025-10-02 16:22:30'),(25,'icon','warning-outline','el-icon-warning-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(26,'icon','question','el-icon-question',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(27,'icon','info','el-icon-info',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(28,'icon','remove','el-icon-remove',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(29,'icon','circle-plus','el-icon-circle-plus',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(30,'icon','success','el-icon-success',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(31,'icon','error','el-icon-error',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(32,'icon','zoom-in','el-icon-zoom-in',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(33,'icon','zoom-out','el-icon-zoom-out',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(34,'icon','remove-outline','el-icon-remove-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(35,'icon','circle-plus-outline','el-icon-circle-plus-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(36,'icon','circle-check','el-icon-circle-check',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(37,'icon','circle-close','el-icon-circle-close',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(38,'icon','s-help','el-icon-s-help',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(39,'icon','help','el-icon-help',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(40,'icon','minus','el-icon-minus',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(41,'icon','plus','el-icon-plus',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(42,'icon','check','el-icon-check',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(43,'icon','close','el-icon-close',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(44,'icon','picture','el-icon-picture',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(45,'icon','picture-outline','el-icon-picture-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(46,'icon','picture-outline-round','el-icon-picture-outline-round',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(47,'icon','upload','el-icon-upload',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(48,'icon','upload2','el-icon-upload2',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(49,'icon','download','el-icon-download',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(50,'icon','camera-solid','el-icon-camera-solid',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(51,'icon','camera','el-icon-camera',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(52,'icon','video-camera-solid','el-icon-video-camera-solid',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(53,'icon','video-camera','el-icon-video-camera',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(54,'icon','message-solid','el-icon-message-solid',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(55,'icon','bell','el-icon-bell',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(56,'icon','s-cooperation','el-icon-s-cooperation',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(57,'icon','s-order','el-icon-s-order',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(58,'icon','s-platform','el-icon-s-platform',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(59,'icon','s-fold','el-icon-s-fold',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(60,'icon','s-unfold','el-icon-s-unfold',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(61,'icon','s-operation','el-icon-s-operation',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(62,'icon','s-promotion','el-icon-s-promotion',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(63,'icon','s-home','el-icon-s-home',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(64,'icon','s-release','el-icon-s-release',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(65,'icon','s-ticket','el-icon-s-ticket',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(66,'icon','s-management','el-icon-s-management',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(67,'icon','s-open','el-icon-s-open',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(68,'icon','s-shop','el-icon-s-shop',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(69,'icon','s-flag','el-icon-s-flag',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(70,'icon','s-comment','el-icon-s-comment',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(71,'icon','s-finance','el-icon-s-finance',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(72,'icon','s-claim','el-icon-s-claim',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(73,'icon','s-opportunity','el-icon-s-opportunity',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(74,'icon','s-data','el-icon-s-data',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(75,'icon','s-check','el-icon-s-check',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(76,'icon','share','el-icon-share',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(77,'icon','d-caret','el-icon-d-caret',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(78,'icon','caret-left','el-icon-caret-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(79,'icon','caret-right','el-icon-caret-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(80,'icon','caret-bottom','el-icon-caret-bottom',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(81,'icon','caret-top','el-icon-caret-top',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(82,'icon','bottom-left','el-icon-bottom-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(83,'icon','bottom-right','el-icon-bottom-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(84,'icon','back','el-icon-back',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(85,'icon','right','el-icon-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(86,'icon','bottom','el-icon-bottom',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(87,'icon','top','el-icon-top',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(88,'icon','top-left','el-icon-top-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(89,'icon','top-right','el-icon-top-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(90,'icon','arrow-left','el-icon-arrow-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(91,'icon','arrow-right','el-icon-arrow-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(92,'icon','arrow-down','el-icon-arrow-down',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(93,'icon','arrow-up','el-icon-arrow-up',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(94,'icon','d-arrow-left','el-icon-d-arrow-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(95,'icon','d-arrow-right','el-icon-d-arrow-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(96,'icon','video-pause','el-icon-video-pause',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(97,'icon','video-play','el-icon-video-play',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(98,'icon','refresh','el-icon-refresh',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(99,'icon','refresh-right','el-icon-refresh-right',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(100,'icon','refresh-left','el-icon-refresh-left',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(101,'icon','finished','el-icon-finished',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(102,'icon','sort','el-icon-sort',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(103,'icon','sort-up','el-icon-sort-up',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(104,'icon','sort-down','el-icon-sort-down',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(105,'icon','rank','el-icon-rank',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(106,'icon','loading','el-icon-loading',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(107,'icon','view','el-icon-view',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(108,'icon','c-scale-to-original','el-icon-c-scale-to-original',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(109,'icon','date','el-icon-date',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(110,'icon','edit','el-icon-edit',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(111,'icon','edit-outline','el-icon-edit-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(112,'icon','folder','el-icon-folder',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(113,'icon','folder-opened','el-icon-folder-opened',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(114,'icon','folder-add','el-icon-folder-add',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(115,'icon','folder-remove','el-icon-folder-remove',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(116,'icon','folder-delete','el-icon-folder-delete',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(117,'icon','folder-checked','el-icon-folder-checked',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(118,'icon','tickets','el-icon-tickets',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(119,'icon','document-remove','el-icon-document-remove',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(120,'icon','document-delete','el-icon-document-delete',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(121,'icon','document-copy','el-icon-document-copy',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(122,'icon','document-checked','el-icon-document-checked',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(123,'icon','document-add','el-icon-document-add',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(124,'icon','printer','el-icon-printer',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(125,'icon','paperclip','el-icon-paperclip',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(126,'icon','takeaway-box','el-icon-takeaway-box',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(127,'icon','search','el-icon-search',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(128,'icon','monitor','el-icon-monitor',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(129,'icon','attract','el-icon-attract',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(130,'icon','mobile','el-icon-mobile',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(131,'icon','scissors','el-icon-scissors',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(132,'icon','umbrella','el-icon-umbrella',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(133,'icon','headset','el-icon-headset',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(134,'icon','brush','el-icon-brush',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(135,'icon','mouse','el-icon-mouse',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(136,'icon','coordinate','el-icon-coordinate',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(137,'icon','magic-stick','el-icon-magic-stick',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(138,'icon','reading','el-icon-reading',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(139,'icon','data-line','el-icon-data-line',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(140,'icon','data-board','el-icon-data-board',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(141,'icon','pie-chart','el-icon-pie-chart',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(142,'icon','data-analysis','el-icon-data-analysis',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(143,'icon','collection-tag','el-icon-collection-tag',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(144,'icon','film','el-icon-film',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(145,'icon','suitcase','el-icon-suitcase',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(146,'icon','suitcase-1','el-icon-suitcase-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(147,'icon','receiving','el-icon-receiving',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(148,'icon','collection','el-icon-collection',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(149,'icon','files','el-icon-files',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(150,'icon','notebook-1','el-icon-notebook-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(151,'icon','notebook-2','el-icon-notebook-2',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(152,'icon','toilet-paper','el-icon-toilet-paper',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(153,'icon','office-building','el-icon-office-building',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(154,'icon','school','el-icon-school',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(155,'icon','table-lamp','el-icon-table-lamp',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(156,'icon','no-smoking','el-icon-no-smoking',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(157,'icon','smoking','el-icon-smoking',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(158,'icon','shopping-cart-full','el-icon-shopping-cart-full',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(159,'icon','shopping-cart-1','el-icon-shopping-cart-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(160,'icon','shopping-cart-2','el-icon-shopping-cart-2',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(161,'icon','shopping-bag-1','el-icon-shopping-bag-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(162,'icon','shopping-bag-2','el-icon-shopping-bag-2',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(163,'icon','sold-out','el-icon-sold-out',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(164,'icon','sell','el-icon-sell',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(165,'icon','present','el-icon-present',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(166,'icon','box','el-icon-box',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(167,'icon','bank-card','el-icon-bank-card',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(168,'icon','money','el-icon-money',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(169,'icon','coin','el-icon-coin',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(170,'icon','wallet','el-icon-wallet',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(171,'icon','discount','el-icon-discount',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(172,'icon','price-tag','el-icon-price-tag',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(173,'icon','news','el-icon-news',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(174,'icon','guide','el-icon-guide',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(175,'icon','male','el-icon-male',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(176,'icon','female','el-icon-female',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(177,'icon','thumb','el-icon-thumb',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(178,'icon','cpu','el-icon-cpu',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(179,'icon','link','el-icon-link',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(180,'icon','connection','el-icon-connection',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(181,'icon','open','el-icon-open',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(182,'icon','turn-off','el-icon-turn-off',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(183,'icon','set-up','el-icon-set-up',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(184,'icon','chat-round','el-icon-chat-round',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(185,'icon','chat-line-round','el-icon-chat-line-round',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(186,'icon','chat-square','el-icon-chat-square',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(187,'icon','chat-dot-round','el-icon-chat-dot-round',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(188,'icon','chat-dot-square','el-icon-chat-dot-square',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(189,'icon','chat-line-square','el-icon-chat-line-square',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(190,'icon','message','el-icon-message',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(191,'icon','postcard','el-icon-postcard',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(192,'icon','position','el-icon-position',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(193,'icon','turn-off-microphone','el-icon-turn-off-microphone',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(194,'icon','microphone','el-icon-microphone',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(195,'icon','close-notification','el-icon-close-notification',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(196,'icon','bangzhu','el-icon-bangzhu',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(197,'icon','time','el-icon-time',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(198,'icon','odometer','el-icon-odometer',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(199,'icon','crop','el-icon-crop',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(200,'icon','aim','el-icon-aim',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(201,'icon','switch-button','el-icon-switch-button',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(202,'icon','full-screen','el-icon-full-screen',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(203,'icon','copy-document','el-icon-copy-document',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(204,'icon','mic','el-icon-mic',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(205,'icon','stopwatch','el-icon-stopwatch',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(206,'icon','medal-1','el-icon-medal-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(207,'icon','medal','el-icon-medal',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(208,'icon','trophy','el-icon-trophy',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(209,'icon','trophy-1','el-icon-trophy-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(210,'icon','first-aid-kit','el-icon-first-aid-kit',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(211,'icon','discover','el-icon-discover',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(212,'icon','place','el-icon-place',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(213,'icon','location','el-icon-location',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(214,'icon','location-outline','el-icon-location-outline',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(215,'icon','location-information','el-icon-location-information',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(216,'icon','add-location','el-icon-add-location',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(217,'icon','delete-location','el-icon-delete-location',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(218,'icon','map-location','el-icon-map-location',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(219,'icon','alarm-clock','el-icon-alarm-clock',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(220,'icon','timer','el-icon-timer',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(221,'icon','watch-1','el-icon-watch-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(222,'icon','watch','el-icon-watch',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(223,'icon','lock','el-icon-lock',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(224,'icon','unlock','el-icon-unlock',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(225,'icon','key','el-icon-key',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(226,'icon','service','el-icon-service',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(227,'icon','mobile-phone','el-icon-mobile-phone',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(228,'icon','bicycle','el-icon-bicycle',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(229,'icon','truck','el-icon-truck',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(230,'icon','ship','el-icon-ship',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(231,'icon','basketball','el-icon-basketball',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(232,'icon','football','el-icon-football',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(233,'icon','soccer','el-icon-soccer',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(234,'icon','baseball','el-icon-baseball',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(235,'icon','wind-power','el-icon-wind-power',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(236,'icon','light-rain','el-icon-light-rain',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(237,'icon','lightning','el-icon-lightning',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(238,'icon','heavy-rain','el-icon-heavy-rain',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(239,'icon','sunrise','el-icon-sunrise',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(240,'icon','sunrise-1','el-icon-sunrise-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(241,'icon','sunset','el-icon-sunset',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(242,'icon','sunny','el-icon-sunny',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(243,'icon','cloudy','el-icon-cloudy',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(244,'icon','partly-cloudy','el-icon-partly-cloudy',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(245,'icon','cloudy-and-sunny','el-icon-cloudy-and-sunny',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(246,'icon','moon','el-icon-moon',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(247,'icon','moon-night','el-icon-moon-night',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(248,'icon','dish','el-icon-dish',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(249,'icon','dish-1','el-icon-dish-1',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(250,'icon','food','el-icon-food',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(251,'icon','chicken','el-icon-chicken',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(252,'icon','fork-spoon','el-icon-fork-spoon',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(253,'icon','knife-fork','el-icon-knife-fork',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(254,'icon','burger','el-icon-burger',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(255,'icon','tableware','el-icon-tableware',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(256,'icon','sugar','el-icon-sugar',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(257,'icon','dessert','el-icon-dessert',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(258,'icon','ice-cream','el-icon-ice-cream',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(259,'icon','hot-water','el-icon-hot-water',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(260,'icon','water-cup','el-icon-water-cup',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(261,'icon','coffee-cup','el-icon-coffee-cup',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(262,'icon','cold-drink','el-icon-cold-drink',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(263,'icon','goblet','el-icon-goblet',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(264,'icon','goblet-full','el-icon-goblet-full',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(265,'icon','goblet-square','el-icon-goblet-square',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(266,'icon','goblet-square-full','el-icon-goblet-square-full',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(267,'icon','refrigerator','el-icon-refrigerator',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(268,'icon','grape','el-icon-grape',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(269,'icon','watermelon','el-icon-watermelon',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(270,'icon','cherry','el-icon-cherry',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(271,'icon','apple','el-icon-apple',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(272,'icon','pear','el-icon-pear',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(273,'icon','orange','el-icon-orange',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(274,'icon','ice-tea','el-icon-ice-tea',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(275,'icon','ice-drink','el-icon-ice-drink',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(276,'icon','milk-tea','el-icon-milk-tea',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(277,'icon','potato-strips','el-icon-potato-strips',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(278,'icon','lollipop','el-icon-lollipop',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45'),(279,'icon','ice-cream-square','el-icon-ice-cream-square',NULL,'2025-10-02 23:06:45','2025-10-02 23:06:45');
/*!40000 ALTER TABLE `dict_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorite`
--

DROP TABLE IF EXISTS `favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorite` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '收藏状态:0取消,1收藏',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `product_id` (`product_id`) USING BTREE,
  CONSTRAINT `favorite_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `favorite_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='商品收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorite`
--

LOCK TABLES `favorite` WRITE;
/*!40000 ALTER TABLE `favorite` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logistics`
--

DROP TABLE IF EXISTS `logistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '物流ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `receiver_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收货人电话',
  `receiver_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '收货地址',
  `company_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '物流公司名称',
  `tracking_number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '物流单号',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '物流状态:0待发货,1已发货,2已签收,3已取消',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `expected_arrival_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_tracking_number` (`tracking_number`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='物流信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logistics`
--

LOCK TABLES `logistics` WRITE;
/*!40000 ALTER TABLE `logistics` DISABLE KEYS */;
/*!40000 ALTER TABLE `logistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notice`
--

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tags` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '公告标签',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (37,'双十一优惠满满','双十一来临，开通会员的用户即可领取海量满额优惠卷！！！','2025-11-03 20:33:00','重点');
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `total_price` decimal(10,2) NOT NULL COMMENT '订单总价',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '订单状态:0待支付,1已支付,2已发货,3已完成,4已取消,5退款中,6已退款,7退款失败',
  `last_status` tinyint NOT NULL DEFAULT '0' COMMENT '上一个订单状态',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '订单备注',
  `refund_time` timestamp NULL DEFAULT NULL COMMENT '退款时间',
  `refund_status` tinyint DEFAULT '0' COMMENT '退款状态:0无退款,1申请退款,2退款中,3已退款,4退款失败',
  `refund_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '退款原因',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `quantity` int NOT NULL COMMENT '购买数量',
  `price` decimal(10,2) NOT NULL COMMENT '商品单价',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `recv_address` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '地址信息',
  `recv_phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '联系方式',
  `recv_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT 'NULL',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `product_id` (`product_id`) USING BTREE,
  KEY `idx_order_user` (`user_id`) USING BTREE COMMENT '订单用户索引',
  CONSTRAINT `order_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `order_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `place_of_origin` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '产地',
  `is_discount` tinyint DEFAULT NULL COMMENT '是否开启折扣',
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '商品名称',
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '商品描述',
  `price` decimal(10,2) NOT NULL COMMENT '商品价格',
  `stock` int NOT NULL DEFAULT '0' COMMENT '库存数量',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `image_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '商品图片URL',
  `sales_count` int NOT NULL DEFAULT '0' COMMENT '销量',
  `merchant_id` bigint NOT NULL COMMENT '农户ID',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '商品状态:0下架,1上架',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `discount_price` decimal(10,2) DEFAULT NULL COMMENT '折扣价格',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `farmer_id` (`merchant_id`) USING BTREE,
  KEY `idx_product_name` (`name`) USING BTREE COMMENT '商品名称索引',
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`merchant_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='商品信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES ('广西北海',0,26,'广西大鳄龟','<p>散养绿色有机大鳄龟</p>',299.90,200,4,'/img/1763192252338.png',0,2,1,'2025-11-15 07:37:51','2025-11-15 07:37:51',0.00),('山东烟台',0,27,'烟台红富士苹果','<p>5.9一斤新鲜美味红富士苹果</p>',5.90,2000,1,'/img/1763192373349.png',0,2,1,'2025-11-15 07:42:18','2025-11-15 07:42:18',0.00),('广西隆安',0,28,'特色大番茄','<p>11月上新的大番茄12月份截至售卖，福利有限速速下单</p>',5.00,20000,2,'/img/1764163464519.png',0,2,1,'2025-11-26 13:25:43','2025-11-26 13:25:43',0.00),('广西南宁',0,29,'大香蕉','<p>香甜大香蕉</p>',6.00,100,1,'/img/1766366877165.png',0,11,1,'2025-12-22 01:28:16','2025-12-22 01:28:16',0.00);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question`
--

DROP TABLE IF EXISTS `question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question` (
  `id` int NOT NULL AUTO_INCREMENT,
  `asker_id` int DEFAULT NULL,
  `answer_id` int DEFAULT NULL,
  `question` varchar(255) DEFAULT NULL,
  `answer` varchar(255) DEFAULT NULL,
  `create_time` timestamp NULL DEFAULT NULL,
  `update_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` VALUES (1,4,73,'dolor anim velit enim','reprehenderit magna est','2025-11-29 14:44:28','2025-11-29 14:44:28'),(2,4,63,'occaecat','velit ullamco','2025-11-29 14:44:54','2025-11-29 14:44:54'),(3,4,5,'consequat in','qui aliqua','2025-11-29 14:46:56','2025-11-29 14:46:56'),(4,4,92,'enim pariatur','sunt est mollit','2025-11-29 14:57:20','2025-11-29 14:57:20'),(5,4,74,'in sunt pariatur exercitation','ad incididunt aute exercitation ut','2025-11-29 14:57:26','2025-11-29 14:57:26'),(6,4,74,'in sunt pariatur exercitation','ad incididunt aute exercitation ut','2025-11-29 14:58:14','2025-11-29 14:58:14'),(7,4,24,'fugiat','deserunt consequat cillum laboris in','2025-11-29 14:58:20','2025-11-29 14:58:20'),(8,4,24,'fugiat','deserunt consequat cillum laboris in','2025-11-29 14:58:28','2025-11-29 14:58:28'),(9,4,26,'et culpa pariatur','in id','2025-11-29 14:59:05','2025-11-29 14:59:05');
/*!40000 ALTER TABLE `question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserve`
--

DROP TABLE IF EXISTS `reserve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserve` (
  `id` int NOT NULL AUTO_INCREMENT,
  `requester_id` int DEFAULT NULL,
  `responder_id` int DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `status` int DEFAULT '0',
  `create_time` timestamp NULL DEFAULT NULL,
  `update_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserve`
--

LOCK TABLES `reserve` WRITE;
/*!40000 ALTER TABLE `reserve` DISABLE KEYS */;
INSERT INTO `reserve` VALUES (5,4,74,'sint adipisicing',0,'2025-11-29 15:37:29','1970-01-21 10:07:11'),(6,4,61,'eiusmod ut id nostrud',0,'2025-11-29 15:39:44','1970-01-21 10:07:11'),(7,4,29,'velit',0,'2025-11-29 15:39:46','1970-01-21 10:07:11'),(8,4,93,'ipsum ea fugiat',1,'2025-11-29 15:39:48','1970-01-21 10:07:11'),(9,4,12,'地址:广西;作物:水稻;面积:100;电话:18845631475;咨询者:黄德',1,'2025-12-22 06:02:58',NULL);
/*!40000 ALTER TABLE `reserve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `rating` tinyint NOT NULL COMMENT '评分(1-5星)',
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '评价内容',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '评价状态:0待审核,1已通过,2已拒绝',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `idx_review_product` (`product_id`) USING BTREE COMMENT '评价商品索引',
  CONSTRAINT `review_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `review_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='商品评价表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_in`
--

DROP TABLE IF EXISTS `stock_in`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_in` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '入库ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `quantity` int NOT NULL COMMENT '入库数量',
  `unit_price` decimal(10,2) NOT NULL COMMENT '单价',
  `total_price` decimal(10,2) NOT NULL COMMENT '总价',
  `supplier` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '供应商',
  `stock_date` date NOT NULL COMMENT '入库日期',
  `operator_id` bigint NOT NULL COMMENT '操作人ID',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '备注',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态:0-作废,1-正常',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='入库记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_in`
--

LOCK TABLES `stock_in` WRITE;
/*!40000 ALTER TABLE `stock_in` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_in` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_out`
--

DROP TABLE IF EXISTS `stock_out`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_out` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '出库ID',
  `product_id` bigint NOT NULL COMMENT '商品ID',
  `quantity` int NOT NULL COMMENT '出库数量',
  `unit_price` decimal(10,2) NOT NULL COMMENT '单价',
  `total_price` decimal(10,2) NOT NULL COMMENT '总价',
  `type` tinyint NOT NULL COMMENT '出库类型:1-销售出库,2-损耗出库,3-其他出库',
  `customer_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '客户姓名',
  `order_no` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '订单号',
  `operator_id` bigint NOT NULL COMMENT '操作人ID',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '备注',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态:0-作废,1-正常',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='出库记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_out`
--

LOCK TABLES `stock_out` WRITE;
/*!40000 ALTER TABLE `stock_out` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_out` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict`
--

DROP TABLE IF EXISTS `sys_dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典编码',
  `dict_type_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典名称',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '描述',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_dict_type_code` (`dict_type_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='系统字典表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict`
--

LOCK TABLES `sys_dict` WRITE;
/*!40000 ALTER TABLE `sys_dict` DISABLE KEYS */;
INSERT INTO `sys_dict` VALUES (1,'icon','图标','系统图标字典表',0,'2024-07-30 21:53:19','2024-07-30 21:53:19');
/*!40000 ALTER TABLE `sys_dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_copy1`
--

DROP TABLE IF EXISTS `sys_dict_copy1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_copy1` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典编码',
  `dict_type_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '字典名称',
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci COMMENT '描述',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_dict_type_code` (`dict_type_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='系统字典表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_copy1`
--

LOCK TABLES `sys_dict_copy1` WRITE;
/*!40000 ALTER TABLE `sys_dict_copy1` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_dict_copy1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `role` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '菜单角色',
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '菜单名称',
  `path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '菜单路径',
  `icon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '菜单图标',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '描述',
  `pid` int DEFAULT NULL COMMENT '菜单父id',
  `page_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '页面路径',
  `sort_num` int DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES ('ADMIN,SUPER_ADMIN,MERCHANT',1,'数据概览','/showView','iconfont icon-r-home','系统数据统计',NULL,'ShowView',1),('ADMIN,SUPER_ADMIN,MERCHANT',2,'个人中心',NULL,'iconfont icon-r-user2','用户个人信息管理',NULL,NULL,2),('ADMIN,SUPER_ADMIN,MERCHANT',3,'基本信息','/personInfo','iconfont icon-r-user3',NULL,2,'PersonInfo',1),('ADMIN,SUPER_ADMIN,MERCHANT',4,'修改密码','/password','iconfont icon-r-lock',NULL,2,'Password',2),('ADMIN,SUPER_ADMIN,MERCHANT',10,'商品管理',NULL,'iconfont icon-r-mark1','农产品相关管理',NULL,NULL,3),('ADMIN,SUPER_ADMIN,MERCHANT',11,'农产品列表','/productManager','iconfont icon-r-mark3',NULL,10,'ProductManager',1),('ADMIN,SUPER_ADMIN',12,'商品分类','/categoryManager','iconfont icon-r-list',NULL,10,'CategoryManager',2),('ADMIN,SUPER_ADMIN,MERCHANT',20,'交易管理',NULL,'iconfont icon-r-refresh','订单相关管理',NULL,NULL,4),('ADMIN,SUPER_ADMIN,MERCHANT',21,'订单列表','/orderManager','iconfont icon-r-paper',NULL,20,'OrderManager',1),('ADMIN,SUPER_ADMIN',22,'购物车','/cartManager','iconfont icon-r-add',NULL,20,'CartManager',2),('ADMIN,SUPER_ADMIN,MERCHANT',23,'商品评价','/reviewManager','iconfont icon-r-team',NULL,20,'ReviewManager',3),('ADMIN,SUPER_ADMIN',30,'系统管理',NULL,'iconfont icon-r-setting','系统相关配置',NULL,NULL,5),('ADMIN,SUPER_ADMIN',31,'用户管理','/userManager','iconfont icon-r-team',NULL,30,'UserManager',1),('ADMIN,SUPER_ADMIN',32,'公告管理','/notices','iconfont icon-r-edit',NULL,30,'NoticeList',2),('FARMER,ADMIN,SUPER_ADMIN',33,'轮播图','/carouselManager','iconfont icon-r-shield',NULL,30,'CarouselManager',3),('SUPER_ADMIN,ADMIN,MERCHANT',70,'物流管理','/logisticsManager','iconfont icon-r-refresh','',20,'LogisticsManager',1),('ADMIN,SUPER_ADMIN,MERCHANT',71,'库存管理',NULL,'iconfont icon-r-building',NULL,NULL,NULL,8),('SUPER_ADMIN,ADMIN,MERCHANT',72,'入库管理','/stockInManager','iconfont icon-r-right','',71,'StockInManager',0),('SUPER_ADMIN,ADMIN,MERCHANT',73,'出库管理','/stockOutManager','iconfont icon-r-left','',71,'StockOutManager',0),('ADMIN,SUPER_ADMIN',74,'资讯管理','/articleManager','iconfont icon-r-paper',NULL,NULL,'ArticleManager',1);
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `business_license` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '营业执照',
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '真实姓名',
  `role` enum('SUPER_ADMIN','ADMIN','USER','MERCHANT','EXPERT') NOT NULL DEFAULT 'USER' COMMENT '用户角色',
  `email` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '电子邮箱',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '账号状态(0禁用,1启用)',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE,
  KEY `idx_user_username` (`username`) USING BTREE COMMENT '用户名索引'
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (NULL,1,'admin3','$2a$10$rLSOIEHVdA8OxuofPJUmNe.zEJHicLJ.0QyH00YHtWDslBNcJA4W2','美女管理员','ADMIN','admin@example.com',1,'2025-11-03 02:46:11','2025-11-03 12:46:35'),('',2,'farmer','$2a$10$rLSOIEHVdA8OxuofPJUmNe.zEJHicLJ.0QyH00YHtWDslBNcJA4W2','张农夫','MERCHANT','farmer1@example.com',1,'2025-11-03 02:46:11','2025-11-03 12:46:40'),(NULL,3,'farmer2','$2a$10$rLSOIEHVdA8OxuofPJUmNe.zEJHicLJ.0QyH00YHtWDslBNcJA4W2','李农夫','MERCHANT','farmer2@example.com',1,'2025-11-03 02:46:11','2025-11-03 12:46:47'),(NULL,4,'user','$2a$10$rLSOIEHVdA8OxuofPJUmNe.zEJHicLJ.0QyH00YHtWDslBNcJA4W2','王李舍','USER','user1@example.com',1,'2025-11-03 02:46:11','2025-11-03 12:46:50'),(NULL,7,'admin','$2a$10$rLSOIEHVdA8OxuofPJUmNe.zEJHicLJ.0QyH00YHtWDslBNcJA4W2','帅哥管理员','ADMIN','admin@qq.com',1,'2025-11-04 12:22:32','2025-11-04 12:46:57'),(NULL,9,'zhuanjia','$2a$10$rLSOIEHVdA8OxuofPJUmNe','专家','EXPERT','expert@163.com',1,'2025-11-29 14:32:07','2025-11-29 14:32:07'),(NULL,10,'hyd','$2a$10$eS2CCaYfQgK91NK9KqiKkOEmwtVAgF7Ogek1vrD3bhH6RzLz/88.q','hyd','MERCHANT','1231@qq.com',1,'2025-12-21 15:11:25','2025-12-22 05:07:17'),(NULL,11,'hhh','$2a$10$7emMTCC/3a1xJTkGJmFAOuyV.cv9dA9zhNi8n9fXkfjju6e7BOs8W','hhh','MERCHANT','1807600993@qq.com',1,'2025-12-22 01:24:36','2025-12-22 01:24:36'),(NULL,12,'ddd','$2a$10$DxP7tKfa8uK4HaFj9FX3XOHH6kfIx2bDwHFTOKmLG982030Ho025y','ddd','EXPERT','1182056191@qq.com',1,'2025-12-22 05:08:16','2025-12-22 05:08:16');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-22 14:33:38

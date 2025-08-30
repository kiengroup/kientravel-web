-- MySQL dump 10.13  Distrib 8.4.4, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: botble
-- ------------------------------------------------------
-- Server version	8.4.4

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
-- Table structure for table `activations`
--

DROP TABLE IF EXISTS `activations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `code` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT '0',
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activations_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activations`
--

LOCK TABLES `activations` WRITE;
/*!40000 ALTER TABLE `activations` DISABLE KEYS */;
INSERT INTO `activations` VALUES (1,1,'lW5bQdbgmzqQewdrj0MxPkRNpZiQuDJp',1,'2025-07-27 22:22:53','2025-07-27 22:22:53','2025-07-27 22:22:53');
/*!40000 ALTER TABLE `activations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_notifications`
--

DROP TABLE IF EXISTS `admin_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `permission` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_notifications`
--

LOCK TABLES `admin_notifications` WRITE;
/*!40000 ALTER TABLE `admin_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_histories`
--

DROP TABLE IF EXISTS `audit_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `module` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `actor_id` bigint unsigned NOT NULL,
  `actor_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'Botble\\ACL\\Models\\User',
  `reference_id` bigint unsigned NOT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `audit_histories_user_id_index` (`user_id`),
  KEY `audit_histories_module_index` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_histories`
--

LOCK TABLES `audit_histories` WRITE;
/*!40000 ALTER TABLE `audit_histories` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blocks`
--

DROP TABLE IF EXISTS `blocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blocks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alias` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `raw_content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `blocks_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blocks`
--

LOCK TABLES `blocks` WRITE;
/*!40000 ALTER TABLE `blocks` DISABLE KEYS */;
INSERT INTO `blocks` VALUES (1,'Dr. Efren Legros','dr-efren-legros','Eaque doloribus et impedit animi.','Et ullam et amet ut eveniet. Repudiandae esse quia molestias expedita. Natus nisi est rerum quia facilis quibusdam possimus. Doloremque ut laborum asperiores quidem. Est voluptas facilis et rerum fugiat. Sed rerum sit maiores perspiciatis. Est vel quia doloribus error dolorum rerum. Cupiditate porro non laboriosam voluptatibus hic cupiditate vel. Repudiandae exercitationem reprehenderit quia. Aliquam labore optio non sed. Pariatur laudantium enim quibusdam qui quidem non ex.','published',NULL,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL),(2,'Princess Grant Sr.','princess-grant-sr','Ipsum repellendus praesentium debitis in.','Quaerat consequuntur dolor ut nihil. Quia ut et iure aut doloribus. Officia nobis quia laboriosam harum libero aut quaerat. Mollitia aut hic eum sint voluptates voluptatem totam. Rerum at rerum nesciunt ea consequatur. Qui magni qui rem alias eveniet architecto. Omnis quaerat sequi sed accusantium officia dolore repellat. Quas repudiandae quia reiciendis pariatur. Voluptas beatae accusamus omnis sint voluptate et. Quos rerum ea reiciendis laudantium numquam non tenetur.','published',NULL,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL),(3,'Fiona Schultz V','fiona-schultz-v','Qui beatae cupiditate sit iusto dignissimos.','Inventore iusto eum dolor enim. Quae quo voluptatem sequi et officiis eos. Qui nobis quia aperiam expedita sint unde. Modi id qui commodi porro quam. Atque repellat magni recusandae aut consequatur molestiae. Qui rerum doloremque consequatur alias sapiente. Quibusdam hic odio distinctio nisi sit. Fugiat ex quae accusamus qui. Commodi neque aliquid nostrum nemo eum. Ut ducimus repellat et animi ipsum vitae excepturi voluptates.','published',NULL,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL),(4,'Vince Wunsch III','vince-wunsch-iii','Ullam error ducimus modi possimus.','Harum provident omnis beatae. Voluptatem ut esse error qui aperiam. Iste ullam qui debitis facere est. Sint et dolores iusto dolorum. Porro excepturi maiores nihil ab quibusdam. Eum sit quia quas. Qui est aut doloribus est quaerat. Deserunt quaerat ratione ea vel voluptatem quod nostrum excepturi. Non accusantium ad velit natus. Eum id dolores error sunt. Beatae culpa rerum a qui. Quidem minus et ea maiores maiores itaque eos.','published',NULL,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL),(5,'Dr. Ellie Herzog','dr-ellie-herzog','Et placeat aut minus aperiam.','Eos et nihil iure fugit repudiandae aut. Beatae aliquid praesentium provident quia. Ipsum eum suscipit qui aut omnis at amet animi. Libero est aliquid quaerat est corrupti. Dolore fugiat qui officia eum. Minima at maiores ratione sint eos et iste. In ab in fugit error. Natus illo quia libero ullam. Sunt qui at non dolorem nisi debitis. Quae vel ut autem ut minus voluptates. Ea exercitationem rerum et earum pariatur.','published',NULL,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL);
/*!40000 ALTER TABLE `blocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blocks_translations`
--

DROP TABLE IF EXISTS `blocks_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blocks_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `blocks_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `raw_content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`blocks_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blocks_translations`
--

LOCK TABLES `blocks_translations` WRITE;
/*!40000 ALTER TABLE `blocks_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `blocks_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Botble\\ACL\\Models\\User',
  `icon` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int unsigned NOT NULL DEFAULT '0',
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categories_parent_id_index` (`parent_id`),
  KEY `categories_status_index` (`status`),
  KEY `categories_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Artificial Intelligence',0,'Aut magni exercitationem qui quis laborum animi quo. Eum enim quos laboriosam quia. Nihil ut explicabo eum aut quia. Numquam quo ratione molestiae earum cupiditate dolorum.','published',1,'Botble\\ACL\\Models\\User',NULL,0,0,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(2,'Cybersecurity',0,'Fuga sint nostrum dolorum est reiciendis. Impedit natus et vero ea repellat est voluptatem. Sint neque occaecati magnam sed esse.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(3,'Blockchain Technology',0,'Architecto quaerat error qui tempore et ab. Sint fugit officiis sit odio architecto cumque alias. Ratione et quae vitae corrupti laboriosam autem. Animi error odit fuga nemo vitae fugiat itaque.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(4,'5G and Connectivity',0,'Laudantium et aut voluptas fugit quia pariatur. Aliquam perferendis sit iste ut accusantium consectetur. Nulla magni sunt impedit itaque ea. Excepturi architecto ea amet culpa.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(5,'Augmented Reality (AR)',0,'Eius eum ullam et in modi. Esse assumenda saepe provident. Aut placeat qui totam impedit excepturi dolores.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(6,'Green Technology',0,'Esse illum illum consequatur. Excepturi labore aliquid numquam odit nesciunt quia eum. Nihil odit et reiciendis voluptas est ut.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(7,'Quantum Computing',0,'Quia omnis dolorem veritatis repellendus. Inventore perferendis et in. Et aut voluptatem dolorum possimus soluta. Ut veritatis saepe quo dolorum. Repellat at ut vel cum distinctio itaque.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:54','2025-07-27 22:22:54'),(8,'Edge Computing',0,'Quos officia corrupti dolorem porro cupiditate earum necessitatibus at. Ratione et omnis quis ea alias. Ipsam recusandae ut quia nobis distinctio. Vero magni autem dolores.','published',1,'Botble\\ACL\\Models\\User',NULL,0,1,0,'2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories_translations`
--

DROP TABLE IF EXISTS `categories_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categories_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`categories_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories_translations`
--

LOCK TABLES `categories_translations` WRITE;
/*!40000 ALTER TABLE `categories_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options`
--

DROP TABLE IF EXISTS `contact_custom_field_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_id` bigint unsigned NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '999',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options`
--

LOCK TABLES `contact_custom_field_options` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_field_options_translations`
--

DROP TABLE IF EXISTS `contact_custom_field_options_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_field_options_translations` (
  `contact_custom_field_options_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_field_options_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_field_options_translations`
--

LOCK TABLES `contact_custom_field_options_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_field_options_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields`
--

DROP TABLE IF EXISTS `contact_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '999',
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields`
--

LOCK TABLES `contact_custom_fields` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_custom_fields_translations`
--

DROP TABLE IF EXISTS `contact_custom_fields_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_custom_fields_translations` (
  `contact_custom_fields_id` bigint unsigned NOT NULL,
  `lang_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`contact_custom_fields_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_custom_fields_translations`
--

LOCK TABLES `contact_custom_fields_translations` WRITE;
/*!40000 ALTER TABLE `contact_custom_fields_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_custom_fields_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_replies`
--

DROP TABLE IF EXISTS `contact_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_replies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_replies`
--

LOCK TABLES `contact_replies` WRITE;
/*!40000 ALTER TABLE `contact_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_fields` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Addison Heller','berge.micheal@example.org','+1 (571) 682-8550','949 Boyer Points Suite 463\nJohnsontown, GA 17162','In quidem et ut quia sunt.','Et et atque velit officia error repellat ab. Ut quasi et impedit excepturi est. Illum neque architecto harum. Doloribus sed illo vitae et. Molestiae voluptatem officia dolorum veritatis autem sed explicabo. Aliquam a ut voluptates. Aspernatur maiores quo hic dolorem eum eius. Id consequatur eaque accusamus dolore at dolore beatae. Totam animi consequuntur voluptates in culpa culpa. Eveniet sint porro nulla et.',NULL,'read','2025-07-27 22:23:00','2025-07-27 22:23:00'),(2,'Prof. Savion Williamson Jr.','amoore@example.org','+1 (772) 836-8520','65944 Damaris Alley\nSchinnerhaven, WY 13122-5262','Id magnam consequatur beatae quas assumenda.','Et sint aperiam fugit in et minus fuga pariatur. Eum rem et sed nesciunt autem eveniet voluptas. Quae totam omnis optio laborum consequuntur iusto. Quas eos esse atque aut dolor. Veniam neque quia enim. Sed velit unde tempore id sapiente qui. Reiciendis ab unde provident. Voluptatem occaecati maxime expedita quas aut voluptatem. Molestias et impedit quia consequatur recusandae tempore ullam nostrum. Non quia non expedita. Aliquam aut perferendis eos est.',NULL,'unread','2025-07-27 22:23:00','2025-07-27 22:23:00'),(3,'Clair Bailey','adelle63@example.org','480.210.3236','577 Schultz Coves\nSouth Gunnermouth, NY 85555-1601','Ex aut vel odit corrupti consequatur.','Omnis modi dolore aliquam ipsum eum aliquam odit ratione. Pariatur et facilis autem cupiditate sunt dolore. Ea exercitationem voluptatem optio ut quia voluptatem tempora. Labore quia ab voluptatem ducimus non autem. Molestias qui aut suscipit dignissimos quia. Voluptatem qui voluptates beatae in fugit doloribus quaerat ea. Voluptatem distinctio neque facere sed voluptatem sapiente optio sit.',NULL,'read','2025-07-27 22:23:00','2025-07-27 22:23:00'),(4,'Jayden Pouros','avis46@example.net','762-423-8124','728 Irwin Shoal Apt. 458\nEast Kiana, RI 73373-8396','Quia est labore a ipsum voluptatem numquam.','Ad vel vel occaecati facere autem et velit. Cupiditate amet dolorum saepe sapiente. Iure at voluptatem expedita incidunt quaerat odio. Corrupti unde enim aliquam. Itaque temporibus adipisci eligendi. Voluptas sunt maxime enim pariatur quia saepe. Eveniet dolores distinctio eum est laboriosam. Voluptatem possimus ipsa delectus dignissimos rerum consectetur. Explicabo rerum possimus non numquam eos labore laborum. Natus ut ex qui sequi aut.',NULL,'unread','2025-07-27 22:23:00','2025-07-27 22:23:00'),(5,'Samantha Wuckert PhD','loy37@example.org','+1.508.545.2822','73320 Addie Squares Suite 368\nBotsfordport, AK 14684','Et cumque quos molestiae commodi.','Quis earum explicabo qui quisquam qui. Blanditiis temporibus excepturi culpa rerum nihil et. Dignissimos est dolores fuga. Et omnis illo illo quidem explicabo. Quidem autem vitae voluptate libero. Nihil maxime autem consequuntur. Quia nisi labore dolores magni ea minus a qui. Et et iste qui aliquam eos et. Aut architecto vero repellat quis sunt est quis. Libero eveniet excepturi ipsa aut magni.',NULL,'unread','2025-07-27 22:23:00','2025-07-27 22:23:00'),(6,'Dr. Bernie Kuphal II','dolly.hessel@example.net','+1-508-224-1245','3118 VonRueden Road\nKaleville, ID 36520-7917','Ad dolores ex iusto dignissimos maxime molestiae.','Reprehenderit amet porro nulla quisquam nostrum. Vel et temporibus sapiente. Atque aut nesciunt quasi possimus non aliquam hic. Vel quas et ut ea et aliquam. Qui ea dolores vero. Quia perferendis beatae quisquam. Voluptate assumenda voluptatem magni quos omnis doloribus libero.',NULL,'read','2025-07-27 22:23:00','2025-07-27 22:23:00'),(7,'Peyton Zemlak','ymaggio@example.com','+1-609-736-5963','8452 Wolf Squares Apt. 318\nPort Elyssachester, MD 18625-6575','Voluptates expedita voluptatum dolores tenetur.','Voluptate doloremque et vel culpa eum. Est est possimus aperiam omnis ipsum ab. Excepturi sed aut exercitationem. Ut aut nihil pariatur laborum eos. Et corrupti error dolorem aliquid hic atque dolorem. Architecto et consequuntur fuga recusandae odit. Eos quis illum dolores consequuntur magni vel animi minus. Eaque in adipisci expedita provident id molestias quisquam. Occaecati itaque incidunt delectus recusandae illo.',NULL,'read','2025-07-27 22:23:00','2025-07-27 22:23:00'),(8,'Mr. Narciso Gottlieb','lourdes.connelly@example.net','678.594.6686','9655 Leuschke Turnpike\nGrahambury, NC 85655','Et sit similique est sequi qui et.','Eius adipisci vitae tempora tempora. Commodi et nemo natus et dolore aspernatur. In aut quo iure ratione est et. Voluptas quia voluptatem voluptatem provident ut ullam eum. Adipisci doloremque repellendus vero pariatur aut. Ut perspiciatis qui nemo in qui. Rerum suscipit in reprehenderit molestiae et. Commodi quisquam totam vel ut ad autem. Quas harum alias aperiam sit neque aut. Voluptas expedita illum eveniet qui nihil necessitatibus. Iure quia facilis in blanditiis minima qui.',NULL,'read','2025-07-27 22:23:00','2025-07-27 22:23:00'),(9,'Dr. Shyann Cronin V','bgrady@example.org','+1.870.395.7716','5971 Nora Freeway\nJovanyville, NJ 64946-5194','Accusamus quia qui et iure.','Praesentium recusandae id saepe. Dolorem autem nesciunt quas quae. Necessitatibus sequi et illo dolores. Et rem qui consequatur sunt. Consectetur consectetur commodi perspiciatis tempore consequuntur aut. Quis nemo sit voluptatem. Sit debitis eaque hic. Voluptatem expedita consequuntur cumque veniam impedit quas. Impedit nostrum dicta esse nobis. Voluptatem dolorem magnam ratione alias est voluptatem.',NULL,'unread','2025-07-27 22:23:00','2025-07-27 22:23:00'),(10,'Veronica McKenzie DDS','jamar.ratke@example.com','951.519.6868','150 Ruecker Dale\nHaleyborough, OK 24763','Culpa numquam nobis sunt numquam unde atque.','Ea libero molestias amet. Rerum et molestiae mollitia enim deserunt adipisci. Quam distinctio natus maiores est nihil et perferendis. Excepturi nemo necessitatibus explicabo sit quae excepturi recusandae. Ab vero est sit velit qui accusantium. Voluptate consequuntur doloremque aliquid esse dolore eos nihil. Rerum ipsam sed quam asperiores voluptas. Illum similique voluptas possimus sint in eum quis. Vel odio ipsum recusandae in.',NULL,'unread','2025-07-27 22:23:00','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_fields`
--

DROP TABLE IF EXISTS `custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `use_for` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `use_for_id` bigint unsigned NOT NULL,
  `field_item_id` bigint unsigned NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `custom_fields_field_item_id_index` (`field_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_fields`
--

LOCK TABLES `custom_fields` WRITE;
/*!40000 ALTER TABLE `custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_fields_translations`
--

DROP TABLE IF EXISTS `custom_fields_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_fields_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_fields_id` bigint unsigned NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`custom_fields_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_fields_translations`
--

LOCK TABLES `custom_fields_translations` WRITE;
/*!40000 ALTER TABLE `custom_fields_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_fields_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widget_settings`
--

DROP TABLE IF EXISTS `dashboard_widget_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widget_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `widget_id` bigint unsigned NOT NULL,
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `status` tinyint unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dashboard_widget_settings_user_id_index` (`user_id`),
  KEY `dashboard_widget_settings_widget_id_index` (`widget_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widget_settings`
--

LOCK TABLES `dashboard_widget_settings` WRITE;
/*!40000 ALTER TABLE `dashboard_widget_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widget_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widgets`
--

DROP TABLE IF EXISTS `dashboard_widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widgets`
--

LOCK TABLES `dashboard_widgets` WRITE;
/*!40000 ALTER TABLE `dashboard_widgets` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `device_tokens`
--

DROP TABLE IF EXISTS `device_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `device_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `platform` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `app_version` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `device_tokens_token_unique` (`token`),
  KEY `device_tokens_user_type_user_id_index` (`user_type`,`user_id`),
  KEY `device_tokens_platform_is_active_index` (`platform`,`is_active`),
  KEY `device_tokens_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_tokens`
--

LOCK TABLES `device_tokens` WRITE;
/*!40000 ALTER TABLE `device_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `device_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `field_groups`
--

DROP TABLE IF EXISTS `field_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `field_groups` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rules` text COLLATE utf8mb4_unicode_ci,
  `order` int NOT NULL DEFAULT '0',
  `created_by` bigint unsigned DEFAULT NULL,
  `updated_by` bigint unsigned DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `field_groups_created_by_index` (`created_by`),
  KEY `field_groups_updated_by_index` (`updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `field_groups`
--

LOCK TABLES `field_groups` WRITE;
/*!40000 ALTER TABLE `field_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `field_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `field_items`
--

DROP TABLE IF EXISTS `field_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `field_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `field_group_id` bigint unsigned NOT NULL,
  `parent_id` bigint unsigned DEFAULT NULL,
  `order` int DEFAULT '0',
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `instructions` text COLLATE utf8mb4_unicode_ci,
  `options` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `field_items_field_group_id_index` (`field_group_id`),
  KEY `field_items_parent_id_index` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `field_items`
--

LOCK TABLES `field_items` WRITE;
/*!40000 ALTER TABLE `field_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `field_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fob_comments`
--

DROP TABLE IF EXISTS `fob_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fob_comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reply_to` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fob_comments_author_type_author_id_index` (`author_type`,`author_id`),
  KEY `fob_comments_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  KEY `fob_comments_reply_to_index` (`reply_to`),
  KEY `fob_comments_reference_url_index` (`reference_url`),
  KEY `fob_comments_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fob_comments`
--

LOCK TABLES `fob_comments` WRITE;
/*!40000 ALTER TABLE `fob_comments` DISABLE KEYS */;
INSERT INTO `fob_comments` VALUES (1,NULL,'Botble\\Member\\Models\\Member',1,'Botble\\Blog\\Models\\Post',19,'https://botble.test','Dr. Sandrine Beahan','amir82@bauch.com','https://friendsofbotble.com','This is really helpful, thank you!','approved','108.3.132.243','Opera/9.24 (Windows CE; en-US) Presto/2.12.269 Version/12.00','2025-07-08 07:18:00','2025-07-27 22:23:00'),(2,NULL,'Botble\\Member\\Models\\Member',13,'Botble\\Blog\\Models\\Post',14,'https://botble.test','Prof. Broderick Spinka Jr.','xlockman@gmail.com','https://friendsofbotble.com','I found this article to be quite informative.','approved','21.112.148.128','Mozilla/5.0 (X11; Linux i686; rv:6.0) Gecko/20111106 Firefox/37.0','2025-07-25 00:36:16','2025-07-27 22:23:00'),(3,NULL,'Botble\\Member\\Models\\Member',4,'Botble\\Blog\\Models\\Post',16,'https://botble.test','Pearline Abernathy','greenholt.myles@carroll.com','https://friendsofbotble.com','Wow, I never knew about this before!','approved','127.162.69.41','Mozilla/5.0 (compatible; MSIE 10.0; Windows 98; Win 9x 4.90; Trident/5.1)','2025-07-23 21:54:47','2025-07-27 22:23:00'),(4,NULL,'Botble\\Member\\Models\\Member',1,'Botble\\Blog\\Models\\Post',9,'https://botble.test','Rosalia Williamson','klocko.abelardo@hotmail.com','https://friendsofbotble.com','Great job on explaining such a complex topic.','approved','47.179.137.110','Mozilla/5.0 (Macintosh; U; PPC Mac OS X 10_5_7) AppleWebKit/536.0 (KHTML, like Gecko) Chrome/86.0.4023.61 Safari/536.0 Edg/86.01103.23','2025-07-25 18:27:10','2025-07-27 22:23:00'),(5,NULL,'Botble\\Member\\Models\\Member',12,'Botble\\Blog\\Models\\Post',15,'https://botble.test','Carolyne Brekke','anabelle17@howell.com','https://friendsofbotble.com','I have a question about the third paragraph.','approved','147.181.10.195','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_5_0) AppleWebKit/535.2 (KHTML, like Gecko) Chrome/89.0.4173.16 Safari/535.2 Edg/89.01134.45','2025-07-09 11:37:01','2025-07-27 22:23:00'),(6,NULL,'Botble\\Member\\Models\\Member',13,'Botble\\Blog\\Models\\Post',12,'https://botble.test','Prof. Ignatius Willms DVM','brain.anderson@gmail.com','https://friendsofbotble.com','This article changed my perspective entirely.','approved','48.26.173.68','Mozilla/5.0 (Windows 98; nl-NL; rv:1.9.1.20) Gecko/20211028 Firefox/35.0','2025-07-03 12:41:25','2025-07-27 22:23:00'),(7,NULL,'Botble\\Member\\Models\\Member',14,'Botble\\Blog\\Models\\Post',12,'https://botble.test','Collin Kertzmann','rheathcote@yahoo.com','https://friendsofbotble.com','I appreciate the effort you put into this.','approved','36.243.70.106','Mozilla/5.0 (compatible; MSIE 9.0; Windows 98; Trident/3.0)','2025-07-01 21:20:38','2025-07-27 22:23:00'),(8,NULL,'Botble\\Member\\Models\\Member',9,'Botble\\Blog\\Models\\Post',10,'https://botble.test','Ms. Vicenta Wintheiser','verda.ratke@hotmail.com','https://friendsofbotble.com','This is exactly what I was looking for, thank you!','approved','62.127.59.151','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_5_6) AppleWebKit/5311 (KHTML, like Gecko) Chrome/38.0.880.0 Mobile Safari/5311','2025-06-29 13:42:22','2025-07-27 22:23:00'),(9,NULL,'Botble\\Member\\Models\\Member',9,'Botble\\Blog\\Models\\Post',17,'https://botble.test','Erika Christiansen','ivah.harris@yahoo.com','https://friendsofbotble.com','I disagree with some points mentioned here, though.','approved','101.76.112.186','Opera/8.57 (X11; Linux x86_64; en-US) Presto/2.8.256 Version/12.00','2025-07-20 12:01:37','2025-07-27 22:23:00'),(10,NULL,'Botble\\Member\\Models\\Member',3,'Botble\\Blog\\Models\\Post',6,'https://botble.test','Miss Corine Rau III','cartwright.carlie@graham.com','https://friendsofbotble.com','Could you provide more examples to illustrate your point?','approved','194.173.142.13','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_8_8 rv:3.0) Gecko/20170916 Firefox/37.0','2025-07-23 23:35:30','2025-07-27 22:23:00'),(11,NULL,'Botble\\Member\\Models\\Member',2,'Botble\\Blog\\Models\\Post',2,'https://botble.test','Corrine Kihn','durgan.jared@toy.biz','https://friendsofbotble.com','I wish there were more articles like this out there.','approved','132.91.28.148','Mozilla/5.0 (iPhone; CPU iPhone OS 15_2 like Mac OS X) AppleWebKit/535.2 (KHTML, like Gecko) Version/15.0 EdgiOS/99.01031.19 Mobile/15E148 Safari/535.2','2025-07-20 20:29:54','2025-07-27 22:23:00'),(12,NULL,'Botble\\Member\\Models\\Member',13,'Botble\\Blog\\Models\\Post',20,'https://botble.test','Andreanne Kub','dritchie@yahoo.com','https://friendsofbotble.com','I\'m bookmarking this for future reference.','approved','80.225.0.136','Opera/8.51 (Windows 98; en-US) Presto/2.8.175 Version/11.00','2025-06-30 14:33:39','2025-07-27 22:23:00'),(13,NULL,'Botble\\Member\\Models\\Member',13,'Botble\\Blog\\Models\\Post',1,'https://botble.test','Dr. Mack Wilkinson','norma51@schaden.com','https://friendsofbotble.com','I\'ve shared this with my friends, they loved it!','approved','197.147.122.140','Mozilla/5.0 (compatible; MSIE 10.0; Windows NT 6.0; Trident/3.1)','2025-07-16 04:50:23','2025-07-27 22:23:00'),(14,NULL,'Botble\\Member\\Models\\Member',1,'Botble\\Blog\\Models\\Post',4,'https://botble.test','Mollie Harvey Jr.','helmer85@buckridge.com','https://friendsofbotble.com','This article is a must-read for everyone interested in the topic.','approved','70.14.144.211','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_8_8 rv:6.0) Gecko/20130204 Firefox/36.0','2025-07-15 01:34:40','2025-07-27 22:23:00'),(15,NULL,'Botble\\Member\\Models\\Member',11,'Botble\\Blog\\Models\\Post',8,'https://botble.test','Elinor Wintheiser','ila.glover@friesen.org','https://friendsofbotble.com','Thank you for shedding light on this important issue.','approved','3.64.123.184','Mozilla/5.0 (Windows NT 6.1; sl-SI; rv:1.9.0.20) Gecko/20200122 Firefox/36.0','2025-06-29 15:28:34','2025-07-27 22:23:00'),(16,NULL,'Botble\\Member\\Models\\Member',10,'Botble\\Blog\\Models\\Post',15,'https://botble.test','Roberta Littel','zgusikowski@yahoo.com','https://friendsofbotble.com','I\'ve been searching for information on this topic, glad I found this article.','approved','154.24.220.207','Mozilla/5.0 (compatible; MSIE 5.0; Windows 98; Trident/3.1)','2025-07-21 22:36:59','2025-07-27 22:23:00'),(17,NULL,'Botble\\Member\\Models\\Member',9,'Botble\\Blog\\Models\\Post',2,'https://botble.test','Monty Gleason','berge.krista@hauck.com','https://friendsofbotble.com','I\'m blown away by the insights shared in this article.','approved','152.5.230.154','Mozilla/5.0 (iPad; CPU OS 8_1_1 like Mac OS X; sl-SI) AppleWebKit/532.11.4 (KHTML, like Gecko) Version/3.0.5 Mobile/8B114 Safari/6532.11.4','2025-07-27 13:33:40','2025-07-27 22:23:00'),(18,NULL,'Botble\\Member\\Models\\Member',4,'Botble\\Blog\\Models\\Post',7,'https://botble.test','Mr. Gabriel Weimann PhD','bins.leonardo@gmail.com','https://friendsofbotble.com','This article tackles a complex topic with clarity.','approved','111.24.254.48','Opera/9.73 (Windows NT 6.2; sl-SI) Presto/2.12.203 Version/12.00','2025-07-23 21:39:25','2025-07-27 22:23:00'),(19,NULL,'Botble\\Member\\Models\\Member',1,'Botble\\Blog\\Models\\Post',2,'https://botble.test','Dr. Maeve Bartell V','ray44@yahoo.com','https://friendsofbotble.com','I\'m going to reflect on the ideas presented in this article.','approved','86.45.255.213','Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 6.0; Trident/5.0)','2025-06-29 08:33:17','2025-07-27 22:23:00'),(20,NULL,'Botble\\Member\\Models\\Member',12,'Botble\\Blog\\Models\\Post',7,'https://botble.test','Faye Mann','johnnie.hickle@gottlieb.com','https://friendsofbotble.com','The author\'s passion for the subject shines through in this article.','approved','49.81.29.215','Mozilla/5.0 (iPhone; CPU iPhone OS 13_0 like Mac OS X) AppleWebKit/536.0 (KHTML, like Gecko) Version/15.0 EdgiOS/85.01059.66 Mobile/15E148 Safari/536.0','2025-07-15 03:47:58','2025-07-27 22:23:00'),(21,NULL,'Botble\\Member\\Models\\Member',2,'Botble\\Blog\\Models\\Post',19,'https://botble.test','Ali Nolan','walter.lane@damore.com','https://friendsofbotble.com','This article challenged my preconceptions in a thought-provoking way.','approved','238.161.32.38','Mozilla/5.0 (compatible; MSIE 11.0; Windows CE; Trident/3.0)','2025-07-18 20:36:49','2025-07-27 22:23:00'),(22,NULL,'Botble\\Member\\Models\\Member',0,'Botble\\Blog\\Models\\Post',7,'https://botble.test','Prof. Keenan Barton MD','dickinson.montana@ryan.com','https://friendsofbotble.com','I\'ve added this article to my reading list, it\'s worth revisiting.','approved','45.147.85.45','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_6_1) AppleWebKit/5311 (KHTML, like Gecko) Chrome/38.0.885.0 Mobile Safari/5311','2025-07-11 19:54:47','2025-07-27 22:23:00'),(23,NULL,'Botble\\Member\\Models\\Member',14,'Botble\\Blog\\Models\\Post',18,'https://botble.test','Creola Pollich','haag.abdullah@yahoo.com','https://friendsofbotble.com','This article offers practical advice that I can apply in real life.','approved','35.181.50.114','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_7_3) AppleWebKit/5340 (KHTML, like Gecko) Chrome/38.0.893.0 Mobile Safari/5340','2025-07-09 09:50:33','2025-07-27 22:23:00'),(24,NULL,'Botble\\Member\\Models\\Member',12,'Botble\\Blog\\Models\\Post',5,'https://botble.test','Meta Skiles','amber66@hudson.com','https://friendsofbotble.com','I\'m going to recommend this article to my study group.','approved','40.13.59.124','Opera/9.42 (X11; Linux i686; en-US) Presto/2.8.164 Version/10.00','2025-07-07 10:23:21','2025-07-27 22:23:00'),(25,NULL,'Botble\\Member\\Models\\Member',4,'Botble\\Blog\\Models\\Post',17,'https://botble.test','Hudson Beatty','zhowell@mcglynn.biz','https://friendsofbotble.com','The examples provided really helped me understand the concept better.','approved','86.217.164.44','Mozilla/5.0 (Windows NT 5.1) AppleWebKit/534.0 (KHTML, like Gecko) Chrome/95.0.4275.13 Safari/534.0 Edg/95.01081.4','2025-07-09 21:32:25','2025-07-27 22:23:00'),(26,NULL,'Botble\\Member\\Models\\Member',11,'Botble\\Blog\\Models\\Post',1,'https://botble.test','Gia Lynch','oleta35@yahoo.com','https://friendsofbotble.com','I resonate with the ideas presented here.','approved','191.22.141.127','Mozilla/5.0 (compatible; MSIE 11.0; Windows NT 5.0; Trident/3.1)','2025-06-28 03:45:32','2025-07-27 22:23:00'),(27,NULL,'Botble\\Member\\Models\\Member',14,'Botble\\Blog\\Models\\Post',12,'https://botble.test','Hilton Bradtke','jerde.helmer@gmail.com','https://friendsofbotble.com','This article made me think critically about the topic.','approved','59.155.171.161','Mozilla/5.0 (compatible; MSIE 7.0; Windows 98; Trident/3.0)','2025-07-14 13:52:40','2025-07-27 22:23:00'),(28,NULL,'Botble\\Member\\Models\\Member',14,'Botble\\Blog\\Models\\Post',6,'https://botble.test','Florine Emmerich','babernathy@yahoo.com','https://friendsofbotble.com','I\'ll definitely come back to this article for reference.','approved','252.26.242.99','Mozilla/5.0 (X11; Linux i686; rv:6.0) Gecko/20140414 Firefox/36.0','2025-07-22 04:12:58','2025-07-27 22:23:00'),(29,NULL,'Botble\\Member\\Models\\Member',12,'Botble\\Blog\\Models\\Post',3,'https://botble.test','Duncan Schowalter','helen.schumm@gmail.com','https://friendsofbotble.com','I\'ve shared this on social media, it\'s too good not to share.','approved','148.207.95.242','Mozilla/5.0 (compatible; MSIE 8.0; Windows NT 5.0; Trident/3.0)','2025-07-18 23:34:47','2025-07-27 22:23:00'),(30,NULL,'Botble\\Member\\Models\\Member',3,'Botble\\Blog\\Models\\Post',13,'https://botble.test','Herminia Pfannerstill','antone.champlin@gmail.com','https://friendsofbotble.com','This article presents a balanced view on a controversial topic.','approved','175.33.119.172','Mozilla/5.0 (Windows NT 5.01) AppleWebKit/5362 (KHTML, like Gecko) Chrome/36.0.800.0 Mobile Safari/5362','2025-07-13 16:08:46','2025-07-27 22:23:00'),(31,NULL,'Botble\\Member\\Models\\Member',8,'Botble\\Blog\\Models\\Post',13,'https://botble.test','Felipa Wolf','hershel.kling@hotmail.com','https://friendsofbotble.com','I\'m glad I stumbled upon this article, it\'s a gem.','approved','43.163.87.51','Mozilla/5.0 (Windows 95) AppleWebKit/531.0 (KHTML, like Gecko) Chrome/95.0.4047.99 Safari/531.0 Edg/95.01000.13','2025-07-06 16:38:33','2025-07-27 22:23:00'),(32,NULL,'Botble\\Member\\Models\\Member',5,'Botble\\Blog\\Models\\Post',14,'https://botble.test','Sharon McClure','allan06@yahoo.com','https://friendsofbotble.com','I\'ve been struggling with this, your article helped a lot.','approved','179.93.68.156','Mozilla/5.0 (compatible; MSIE 10.0; Windows NT 5.01; Trident/5.1)','2025-07-25 00:37:10','2025-07-27 22:23:00'),(33,NULL,'Botble\\Member\\Models\\Member',0,'Botble\\Blog\\Models\\Post',16,'https://botble.test','Prof. Danika Macejkovic','turcotte.hilda@yahoo.com','https://friendsofbotble.com','I\'ve learned something new today, thanks to this article.','approved','89.207.74.121','Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_5_9) AppleWebKit/531.2 (KHTML, like Gecko) Chrome/92.0.4352.97 Safari/531.2 Edg/92.01006.79','2025-07-16 09:46:40','2025-07-27 22:23:00'),(34,NULL,'Botble\\Member\\Models\\Member',3,'Botble\\Blog\\Models\\Post',13,'https://botble.test','Joseph Bogan','nyasia.grady@mills.net','https://friendsofbotble.com','Kudos to the author for a well-researched piece.','approved','183.176.9.123','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_7_2 rv:3.0) Gecko/20240616 Firefox/35.0','2025-07-15 21:42:32','2025-07-27 22:23:00'),(35,NULL,'Botble\\Member\\Models\\Member',14,'Botble\\Blog\\Models\\Post',19,'https://botble.test','Myriam Hilpert','yost.troy@yahoo.com','https://friendsofbotble.com','I\'m impressed by the depth of knowledge demonstrated here.','approved','128.201.36.45','Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 5.01; Trident/3.0)','2025-07-17 17:09:39','2025-07-27 22:23:00'),(36,NULL,'Botble\\Member\\Models\\Member',11,'Botble\\Blog\\Models\\Post',18,'https://botble.test','Dr. Giles Casper','pagac.lukas@schimmel.com','https://friendsofbotble.com','This article challenged my assumptions in a good way.','approved','187.135.75.236','Mozilla/5.0 (Windows NT 6.2) AppleWebKit/5311 (KHTML, like Gecko) Chrome/36.0.895.0 Mobile Safari/5311','2025-07-18 07:24:52','2025-07-27 22:23:00'),(37,NULL,'Botble\\Member\\Models\\Member',10,'Botble\\Blog\\Models\\Post',9,'https://botble.test','Modesta Krajcik','madge.schuppe@beahan.com','https://friendsofbotble.com','I\'ve shared this with my colleagues, it\'s worth discussing.','approved','236.73.5.137','Mozilla/5.0 (Windows NT 5.2; sl-SI; rv:1.9.0.20) Gecko/20151027 Firefox/36.0','2025-06-28 18:03:00','2025-07-27 22:23:00'),(38,NULL,'Botble\\Member\\Models\\Member',12,'Botble\\Blog\\Models\\Post',15,'https://botble.test','Brennon Kassulke','vivianne18@gmail.com','https://friendsofbotble.com','The information presented here is very valuable.','approved','228.50.201.243','Opera/8.99 (Windows NT 6.2; nl-NL) Presto/2.11.241 Version/12.00','2025-07-20 09:56:59','2025-07-27 22:23:00'),(39,NULL,'Botble\\Member\\Models\\Member',6,'Botble\\Blog\\Models\\Post',16,'https://botble.test','Barbara Blanda','vmarvin@yahoo.com','https://friendsofbotble.com','You have a talent for explaining complex topics clearly.','approved','215.84.226.139','Mozilla/5.0 (Macintosh; PPC Mac OS X 10_8_2 rv:6.0) Gecko/20100119 Firefox/37.0','2025-07-10 21:03:31','2025-07-27 22:23:00'),(40,NULL,'Botble\\Member\\Models\\Member',4,'Botble\\Blog\\Models\\Post',9,'https://botble.test','Dr. Serenity Abbott','junior.mohr@cruickshank.info','https://friendsofbotble.com','I\'m inspired to learn more about this after reading your article.','approved','141.141.70.191','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_6_5 rv:6.0) Gecko/20150402 Firefox/37.0','2025-06-29 23:38:31','2025-07-27 22:23:00'),(41,NULL,'Botble\\Member\\Models\\Member',4,'Botble\\Blog\\Models\\Post',13,'https://botble.test','Mr. Alec Lebsack','pasquale.bode@gmail.com','https://friendsofbotble.com','This article deserves wider recognition.','approved','181.249.41.238','Mozilla/5.0 (compatible; MSIE 6.0; Windows 98; Trident/3.0)','2025-07-12 20:39:24','2025-07-27 22:23:00'),(42,NULL,'Botble\\Member\\Models\\Member',0,'Botble\\Blog\\Models\\Post',14,'https://botble.test','Melba Sipes','jeffery24@weimann.com','https://friendsofbotble.com','I\'m grateful for the insights shared in this piece.','approved','32.22.14.7','Mozilla/5.0 (Windows NT 6.2) AppleWebKit/533.1 (KHTML, like Gecko) Chrome/79.0.4778.92 Safari/533.1 Edg/79.01034.64','2025-06-30 15:27:11','2025-07-27 22:23:00'),(43,NULL,'Botble\\Member\\Models\\Member',6,'Botble\\Blog\\Models\\Post',20,'https://botble.test','Elenor Hamill','jacques47@schiller.com','https://friendsofbotble.com','The author presents a balanced view on a controversial topic.','approved','48.169.175.84','Mozilla/5.0 (X11; Linux i686) AppleWebKit/535.1 (KHTML, like Gecko) Chrome/97.0.4720.68 Safari/535.1 EdgA/97.01094.26','2025-07-27 03:58:05','2025-07-27 22:23:00'),(44,NULL,'Botble\\Member\\Models\\Member',0,'Botble\\Blog\\Models\\Post',6,'https://botble.test','Prof. Antoinette Smith V','ocrona@skiles.com','https://friendsofbotble.com','I\'m glad I stumbled upon this article, it\'s','approved','61.168.44.48','Mozilla/5.0 (Windows; U; Windows NT 5.0) AppleWebKit/533.46.4 (KHTML, like Gecko) Version/5.1 Safari/533.46.4','2025-07-24 14:32:51','2025-07-27 22:23:00'),(45,NULL,'Botble\\Member\\Models\\Member',5,'Botble\\Blog\\Models\\Post',10,'https://botble.test','Prof. Brant Mueller','elna28@kihn.com','https://friendsofbotble.com','I\'ve been searching for information on this topic, glad I found this article. It\'s incredibly insightful and provides a comprehensive overview of the subject matter. I appreciate the effort put into researching and writing this piece. It\'s truly eye-opening and has given me a new perspective. Thank you for sharing your knowledge with us!','approved','137.212.253.133','Mozilla/5.0 (Macintosh; U; PPC Mac OS X 10_6_8) AppleWebKit/536.0 (KHTML, like Gecko) Chrome/82.0.4352.20 Safari/536.0 Edg/82.01058.34','2025-07-04 22:22:12','2025-07-27 22:23:00'),(46,NULL,'Botble\\Member\\Models\\Member',10,'Botble\\Blog\\Models\\Post',20,'https://botble.test','Evie Olson I','ipagac@yahoo.com','https://friendsofbotble.com','This article is a masterpiece! It dives deep into the topic and offers valuable insights that are both thought-provoking and enlightening. The author\'s expertise is evident throughout, making it a compelling read from start to finish. I\'ll definitely be coming back to this for reference in the future.','approved','165.0.71.205','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/5350 (KHTML, like Gecko) Chrome/37.0.806.0 Mobile Safari/5350','2025-07-12 09:27:05','2025-07-27 22:23:00'),(47,NULL,'Botble\\Member\\Models\\Member',11,'Botble\\Blog\\Models\\Post',3,'https://botble.test','Aurelio Schuppe','christiansen.walter@gmail.com','https://friendsofbotble.com','I\'m amazed by the depth of analysis in this article. It covers a wide range of aspects related to the topic, providing a comprehensive understanding. The clarity of explanation is commendable, making complex concepts easy to grasp. This article has enriched my understanding and sparked further curiosity. Kudos to the author!','approved','33.27.57.0','Mozilla/5.0 (Windows 95) AppleWebKit/5340 (KHTML, like Gecko) Chrome/39.0.853.0 Mobile Safari/5340','2025-06-30 11:22:31','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `fob_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `order` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `galleries_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries`
--

LOCK TABLES `galleries` WRITE;
/*!40000 ALTER TABLE `galleries` DISABLE KEYS */;
INSERT INTO `galleries` VALUES (1,'Tech Conference 2024','Annual technology conference featuring keynote speakers, workshops, and networking opportunities for industry professionals.',1,0,'news/6.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(2,'Product Launch Event','Exclusive unveiling of our latest product line with live demonstrations and Q&amp;A sessions with the development team.',1,0,'news/7.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(3,'Team Building Retreat','Company-wide retreat focused on collaboration, innovation, and strengthening team bonds in a relaxed environment.',1,0,'news/8.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(4,'Innovation Summit','Two-day summit bringing together thought leaders to discuss emerging technologies and future trends.',1,0,'news/9.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(5,'Developer Meetup','Monthly gathering of developers to share knowledge, discuss best practices, and collaborate on open-source projects.',1,0,'news/10.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(6,'AI Workshop Series','Hands-on workshops covering machine learning, neural networks, and practical AI applications.',1,0,'news/11.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(7,'Startup Showcase','Platform for emerging startups to present their innovative solutions to investors and industry experts.',0,0,'news/12.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(8,'Company Anniversary','Celebrating our journey with employees, partners, and customers who made our success possible.',0,0,'news/13.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(9,'Hackathon Weekend','48-hour coding marathon where teams compete to build innovative solutions to real-world problems.',0,0,'news/14.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(10,'Industry Awards Night','Annual ceremony recognizing excellence and innovation in technology across various categories.',0,0,'news/15.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(11,'New Office Opening','Grand opening of our state-of-the-art facility designed to foster creativity and collaboration.',0,0,'news/16.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(12,'Community Outreach','Initiatives focused on giving back to the community through education and technology access programs.',0,0,'news/17.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(13,'Tech Talks Series','Weekly presentations by industry experts covering cutting-edge technologies and best practices.',0,0,'news/18.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(14,'Partnership Celebration','Commemorating strategic partnerships that drive innovation and mutual growth.',0,0,'news/19.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(15,'Year in Review','Annual retrospective highlighting achievements, milestones, and setting vision for the future.',0,0,'news/20.jpg',1,'published','2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `galleries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries_translations`
--

DROP TABLE IF EXISTS `galleries_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `galleries_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`galleries_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries_translations`
--

LOCK TABLES `galleries_translations` WRITE;
/*!40000 ALTER TABLE `galleries_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `galleries_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta`
--

DROP TABLE IF EXISTS `gallery_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `images` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gallery_meta_reference_id_index` (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta`
--

LOCK TABLES `gallery_meta` WRITE;
/*!40000 ALTER TABLE `gallery_meta` DISABLE KEYS */;
INSERT INTO `gallery_meta` VALUES (1,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',1,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(2,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',2,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(3,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',3,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(4,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',4,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(5,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',5,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(6,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',6,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(7,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',7,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(8,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',8,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(9,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',9,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(10,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',10,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(11,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',11,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(12,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',12,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(13,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',13,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(14,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',14,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55'),(15,'[{\"img\":\"news\\/1.jpg\",\"description\":\"Keynote speaker presenting on stage to packed auditorium\"},{\"img\":\"news\\/2.jpg\",\"description\":\"Team collaboration during breakout session\"},{\"img\":\"news\\/3.jpg\",\"description\":\"Networking event with industry professionals\"},{\"img\":\"news\\/4.jpg\",\"description\":\"Product demonstration at exhibition booth\"},{\"img\":\"news\\/5.jpg\",\"description\":\"Panel discussion with technology leaders\"},{\"img\":\"news\\/6.jpg\",\"description\":\"Hands-on coding workshop in progress\"},{\"img\":\"news\\/7.jpg\",\"description\":\"Award ceremony moment with winner on stage\"},{\"img\":\"news\\/8.jpg\",\"description\":\"Innovative product showcase and demo area\"},{\"img\":\"news\\/9.jpg\",\"description\":\"Team celebrating project completion\"},{\"img\":\"news\\/10.jpg\",\"description\":\"Audience engaged in Q&A session\"},{\"img\":\"news\\/11.jpg\",\"description\":\"Workshop participants working on laptops\"},{\"img\":\"news\\/12.jpg\",\"description\":\"Startup pitch presentation to investors\"},{\"img\":\"news\\/13.jpg\",\"description\":\"Company executives cutting ribbon at opening\"},{\"img\":\"news\\/14.jpg\",\"description\":\"Community members learning new skills\"},{\"img\":\"news\\/15.jpg\",\"description\":\"Technical demonstration of new features\"},{\"img\":\"news\\/16.jpg\",\"description\":\"Partners signing collaboration agreement\"},{\"img\":\"news\\/17.jpg\",\"description\":\"Team brainstorming in modern workspace\"},{\"img\":\"news\\/18.jpg\",\"description\":\"Conference attendees during coffee break\"},{\"img\":\"news\\/19.jpg\",\"description\":\"Innovation lab with latest technology\"},{\"img\":\"news\\/20.jpg\",\"description\":\"Closing ceremony group photo\"}]',15,'Botble\\Gallery\\Models\\Gallery','2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `gallery_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_meta_translations`
--

DROP TABLE IF EXISTS `gallery_meta_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_meta_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gallery_meta_id` bigint unsigned NOT NULL,
  `images` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`gallery_meta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_meta_translations`
--

LOCK TABLES `gallery_meta_translations` WRITE;
/*!40000 ALTER TABLE `gallery_meta_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `gallery_meta_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `language_meta`
--

DROP TABLE IF EXISTS `language_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language_meta` (
  `lang_meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_meta_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_meta_origin` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`lang_meta_id`),
  KEY `language_meta_reference_id_index` (`reference_id`),
  KEY `meta_code_index` (`lang_meta_code`),
  KEY `meta_origin_index` (`lang_meta_origin`),
  KEY `meta_reference_type_index` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language_meta`
--

LOCK TABLES `language_meta` WRITE;
/*!40000 ALTER TABLE `language_meta` DISABLE KEYS */;
INSERT INTO `language_meta` VALUES (1,'en_US','dc46971ae257f154b3ee30bd4bee20c3',1,'Botble\\Menu\\Models\\MenuLocation'),(2,'en_US','8df39e82445045faf1d027c8e1478d8b',1,'Botble\\Menu\\Models\\Menu'),(3,'en_US','d31ad65dc051131cecd05e85dbe44305',2,'Botble\\Menu\\Models\\Menu');
/*!40000 ALTER TABLE `language_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `lang_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `lang_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang_flag` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lang_is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `lang_order` int NOT NULL DEFAULT '0',
  `lang_is_rtl` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`lang_id`),
  KEY `lang_locale_index` (`lang_locale`),
  KEY `lang_code_index` (`lang_code`),
  KEY `lang_is_default_index` (`lang_is_default`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `languages`
--

LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES (1,'English','en','en_US','us',1,0,0);
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_files`
--

DROP TABLE IF EXISTS `media_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_files` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folder_id` bigint unsigned NOT NULL DEFAULT '0',
  `mime_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` int NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `visibility` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  PRIMARY KEY (`id`),
  KEY `media_files_user_id_index` (`user_id`),
  KEY `media_files_index` (`folder_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_files`
--

LOCK TABLES `media_files` WRITE;
/*!40000 ALTER TABLE `media_files` DISABLE KEYS */;
INSERT INTO `media_files` VALUES (1,0,'1','1',1,'image/jpeg',71367,'users/1.jpg','[]','2025-07-27 22:22:52','2025-07-27 22:22:52',NULL,'public'),(2,0,'1','1',2,'image/jpeg',9803,'news/1.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(3,0,'10','10',2,'image/jpeg',9803,'news/10.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(4,0,'11','11',2,'image/jpeg',9803,'news/11.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(5,0,'12','12',2,'image/jpeg',9803,'news/12.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(6,0,'13','13',2,'image/jpeg',9803,'news/13.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(7,0,'14','14',2,'image/jpeg',9803,'news/14.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(8,0,'15','15',2,'image/jpeg',9803,'news/15.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(9,0,'16','16',2,'image/jpeg',9803,'news/16.jpg','[]','2025-07-27 22:22:53','2025-07-27 22:22:53',NULL,'public'),(10,0,'17','17',2,'image/jpeg',9803,'news/17.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(11,0,'18','18',2,'image/jpeg',9803,'news/18.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(12,0,'19','19',2,'image/jpeg',9803,'news/19.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(13,0,'2','2',2,'image/jpeg',9803,'news/2.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(14,0,'20','20',2,'image/jpeg',9803,'news/20.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(15,0,'3','3',2,'image/jpeg',9803,'news/3.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(16,0,'4','4',2,'image/jpeg',9803,'news/4.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(17,0,'5','5',2,'image/jpeg',9803,'news/5.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(18,0,'6','6',2,'image/jpeg',9803,'news/6.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(19,0,'7','7',2,'image/jpeg',9803,'news/7.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(20,0,'8','8',2,'image/jpeg',9803,'news/8.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(21,0,'9','9',2,'image/jpeg',9803,'news/9.jpg','[]','2025-07-27 22:22:54','2025-07-27 22:22:54',NULL,'public'),(22,0,'1','1',3,'image/jpeg',9803,'members/1.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(23,0,'10','10',3,'image/jpeg',9803,'members/10.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(24,0,'11','11',3,'image/jpeg',9803,'members/11.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(25,0,'12','12',3,'image/jpeg',9803,'members/12.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(26,0,'13','13',3,'image/jpeg',9803,'members/13.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(27,0,'14','14',3,'image/jpeg',9803,'members/14.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(28,0,'15','15',3,'image/jpeg',9803,'members/15.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(29,0,'2','2',3,'image/jpeg',9803,'members/2.jpg','[]','2025-07-27 22:22:55','2025-07-27 22:22:55',NULL,'public'),(30,0,'3','3',3,'image/jpeg',9803,'members/3.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(31,0,'4','4',3,'image/jpeg',9803,'members/4.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(32,0,'5','5',3,'image/jpeg',9803,'members/5.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(33,0,'6','6',3,'image/jpeg',9803,'members/6.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(34,0,'7','7',3,'image/jpeg',9803,'members/7.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(35,0,'8','8',3,'image/jpeg',9803,'members/8.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(36,0,'9','9',3,'image/jpeg',9803,'members/9.jpg','[]','2025-07-27 22:22:56','2025-07-27 22:22:56',NULL,'public'),(37,0,'favicon','favicon',4,'image/png',2180,'general/favicon.png','[]','2025-07-27 22:23:00','2025-07-27 22:23:00',NULL,'public'),(38,0,'logo','logo',4,'image/png',46109,'general/logo.png','[]','2025-07-27 22:23:00','2025-07-27 22:23:00',NULL,'public'),(39,0,'preloader','preloader',4,'image/gif',92769,'general/preloader.gif','[]','2025-07-27 22:23:00','2025-07-27 22:23:00',NULL,'public');
/*!40000 ALTER TABLE `media_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_folders`
--

DROP TABLE IF EXISTS `media_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_folders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_folders_user_id_index` (`user_id`),
  KEY `media_folders_index` (`parent_id`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_folders`
--

LOCK TABLES `media_folders` WRITE;
/*!40000 ALTER TABLE `media_folders` DISABLE KEYS */;
INSERT INTO `media_folders` VALUES (1,0,'users',NULL,'users',0,'2025-07-27 22:22:52','2025-07-27 22:22:52',NULL),(2,0,'news',NULL,'news',0,'2025-07-27 22:22:53','2025-07-27 22:22:53',NULL),(3,0,'members',NULL,'members',0,'2025-07-27 22:22:55','2025-07-27 22:22:55',NULL),(4,0,'general',NULL,'general',0,'2025-07-27 22:23:00','2025-07-27 22:23:00',NULL);
/*!40000 ALTER TABLE `media_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_settings`
--

DROP TABLE IF EXISTS `media_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `media_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_settings`
--

LOCK TABLES `media_settings` WRITE;
/*!40000 ALTER TABLE `media_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `media_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_activity_logs`
--

DROP TABLE IF EXISTS `member_activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `reference_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `member_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `member_activity_logs_member_id_index` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_activity_logs`
--

LOCK TABLES `member_activity_logs` WRITE;
/*!40000 ALTER TABLE `member_activity_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_password_resets`
--

DROP TABLE IF EXISTS `member_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `member_password_resets_email_index` (`email`),
  KEY `member_password_resets_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_password_resets`
--

LOCK TABLES `member_password_resets` WRITE;
/*!40000 ALTER TABLE `member_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `member_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `gender` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `phone` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `email_verify_token` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  PRIMARY KEY (`id`),
  UNIQUE KEY `members_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'Florine','Wyman',NULL,NULL,'member@gmail.com','$2y$12$R8omlzxAb3tG5cjFhXRnEOl9p8HdAROla4dH1Zi4IAO6xhgmvgZGS',22,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(2,'Zoie','Koch',NULL,NULL,'simonis.angus@schamberger.net','$2y$12$WKXr2EVEZb/elNv1kk0Pd.x0xdrXsixlUccgH.Bn5iUpbtA9.Xk6G',23,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(3,'Donnie','Flatley',NULL,NULL,'herzog.rashawn@gmail.com','$2y$12$8//N9wgEc1AR5O6ZOrO0muvrXsDfs4j3zVquH711q0js8a8OWPUmm',24,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(4,'Brooks','Kemmer',NULL,NULL,'sterling.conn@hotmail.com','$2y$12$kGX9b7SHIY95iI4fSv2rJe1/zaOpqt5mZEHACYkVZYwmyWM5at016',25,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(5,'Halle','Schamberger',NULL,NULL,'marlee.pfeffer@jast.com','$2y$12$ucpDBmfCJSeW96CoFPcAfuDiNLa9RlgPGiQ2VwAG7ZOr/4F0ropPm',26,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(6,'Estevan','Grimes',NULL,NULL,'lyric12@yahoo.com','$2y$12$KO0xx7gDp3rbCfL6EqgiwOg0vtfBjJXD5FnTBmlb2k1GVXekcORt2',27,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(7,'Joesph','Heathcote',NULL,NULL,'ewillms@gmail.com','$2y$12$YjCPgWNSNaDJHkr0GIDP0OcWRI3F.Ma.zsZmYNuQPXSunRUdvYTfi',28,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(8,'Chadrick','Klein',NULL,NULL,'bergnaum.tomasa@gmail.com','$2y$12$fp3jnFVvOKPYFjhZ..5vGu5obn9k/JY5mvTY5mUMh9JMYBauIZlf2',29,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(9,'Matilda','Turcotte',NULL,NULL,'mbraun@luettgen.com','$2y$12$baUqSf2ZBmV3r4zMi/Ug/.TTi6AZ7OejDZ01kxHVRaPos1xl2790W',30,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(10,'Demarcus','Kunze',NULL,NULL,'zoie.hirthe@hotmail.com','$2y$12$N1rH3LsINQMRilTDa2PGsOXLzEx1PiUCfXZflLYqGIsykF5/aFNT6',31,NULL,NULL,'2025-07-28 05:22:56',NULL,NULL,'2025-07-27 22:22:56','2025-07-27 22:22:56','published'),(11,'Sarah','Johnson','Senior Software Engineer with 10+ years of experience in cloud architecture and distributed systems.',NULL,'sarah.johnson@techmail.com','$2y$12$lxxtYt5l.tYedtR9tDGiKOahHk1a1cV3s1kLng9qPxDPNAng70ILO',32,'1991-04-28','(954) 554-9070','2025-06-28 23:34:27',NULL,NULL,'2025-06-28 16:34:27','2025-07-27 22:22:56','published'),(12,'Michael','Chen','Tech entrepreneur and startup advisor. Founded 3 successful SaaS companies.',NULL,'michael.chen@innovate.io','$2y$12$6fRpNaSHLfLVkTEExCHGpuv2QmMhTPgLrelrjxJjiLcZ5v2z3HeqO',33,'1988-01-23','619.248.7839','2024-07-19 01:26:30',NULL,NULL,'2024-07-18 18:26:30','2025-07-27 22:22:56','published'),(13,'Emily','Rodriguez','UX/UI Designer specializing in mobile applications and accessibility.',NULL,'emily.rodriguez@designhub.com','$2y$12$Ug8OlcmlNki3Fhwq2r3XZuDI1Pm63TsjRJR781fz2Ljgw/YOrHTbi',34,'1993-07-29','458-391-0270','2023-12-13 03:13:40',NULL,NULL,'2023-12-12 20:13:40','2025-07-27 22:22:56','published'),(14,'David','Kim','AI Research Scientist focusing on natural language processing and computer vision.',NULL,'david.kim@airesearch.org','$2y$12$jUWbsPO0hy8PR9kc.H10NOn8hkcgDty023sorVVy.8OJRxH.fVHwa',35,'1992-09-06','205-949-0193','2024-07-29 15:23:01',NULL,NULL,'2024-07-29 08:23:01','2025-07-27 22:22:56','published'),(15,'Jessica','Thompson','Cybersecurity expert and ethical hacker. CISSP certified with expertise in penetration testing.',NULL,'jessica.thompson@securitypro.net','$2y$12$Nj6J0xmksauKIiGnLvM08e7Rc73T/3WIPCyAbVKmQj2vd/TYplzai',36,'1995-01-02','+1 (316) 359-7307','2024-09-21 02:46:00',NULL,NULL,'2024-09-20 19:46:00','2025-07-27 22:22:56','published');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_locations`
--

DROP TABLE IF EXISTS `menu_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_locations_menu_id_created_at_index` (`menu_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_locations`
--

LOCK TABLES `menu_locations` WRITE;
/*!40000 ALTER TABLE `menu_locations` DISABLE KEYS */;
INSERT INTO `menu_locations` VALUES (1,1,'main-menu','2025-07-27 22:23:00','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `menu_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_nodes`
--

DROP TABLE IF EXISTS `menu_nodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_nodes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` bigint unsigned NOT NULL,
  `parent_id` bigint unsigned NOT NULL DEFAULT '0',
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_font` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `css_class` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `has_child` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_nodes_menu_id_index` (`menu_id`),
  KEY `menu_nodes_parent_id_index` (`parent_id`),
  KEY `reference_id` (`reference_id`),
  KEY `reference_type` (`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_nodes`
--

LOCK TABLES `menu_nodes` WRITE;
/*!40000 ALTER TABLE `menu_nodes` DISABLE KEYS */;
INSERT INTO `menu_nodes` VALUES (1,1,0,NULL,NULL,'/',NULL,0,'Home',NULL,'_self',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(2,1,0,NULL,NULL,'https://botble.com/go/download-cms',NULL,1,'Purchase',NULL,'_blank',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(3,1,0,2,'Botble\\Page\\Models\\Page','/blog',NULL,2,'Blog',NULL,'_self',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(4,1,0,5,'Botble\\Page\\Models\\Page','/galleries',NULL,3,'Galleries',NULL,'_self',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(5,1,0,3,'Botble\\Page\\Models\\Page','/contact',NULL,4,'Contact',NULL,'_self',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(6,2,0,NULL,NULL,'https://facebook.com','ti ti-brand-facebook',0,'Facebook',NULL,'_blank',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(7,2,0,NULL,NULL,'https://twitter.com','ti ti-brand-x',1,'Twitter',NULL,'_blank',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(8,2,0,NULL,NULL,'https://github.com','ti ti-brand-github',2,'GitHub',NULL,'_blank',0,'2025-07-27 22:23:00','2025-07-27 22:23:00'),(9,2,0,NULL,NULL,'https://linkedin.com','ti ti-brand-linkedin',3,'Linkedin',NULL,'_blank',0,'2025-07-27 22:23:00','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `menu_nodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menus_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,'Main menu','main-menu','published','2025-07-27 22:23:00','2025-07-27 22:23:00'),(2,'Social','social','published','2025-07-27 22:23:00','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meta_boxes`
--

DROP TABLE IF EXISTS `meta_boxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meta_boxes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meta_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_value` text COLLATE utf8mb4_unicode_ci,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_boxes_reference_id_index` (`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meta_boxes`
--

LOCK TABLES `meta_boxes` WRITE;
/*!40000 ALTER TABLE `meta_boxes` DISABLE KEYS */;
/*!40000 ALTER TABLE `meta_boxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000001_create_cache_table',1),(2,'2013_04_09_032329_create_base_tables',1),(3,'2013_04_09_062329_create_revisions_table',1),(4,'2014_10_12_000000_create_users_table',1),(5,'2014_10_12_100000_create_password_reset_tokens_table',1),(6,'2016_06_10_230148_create_acl_tables',1),(7,'2016_06_14_230857_create_menus_table',1),(8,'2016_06_28_221418_create_pages_table',1),(9,'2016_10_05_074239_create_setting_table',1),(10,'2016_11_28_032840_create_dashboard_widget_tables',1),(11,'2016_12_16_084601_create_widgets_table',1),(12,'2017_05_09_070343_create_media_tables',1),(13,'2017_11_03_070450_create_slug_table',1),(14,'2019_01_05_053554_create_jobs_table',1),(15,'2019_08_19_000000_create_failed_jobs_table',1),(16,'2019_12_14_000001_create_personal_access_tokens_table',1),(17,'2022_04_20_100851_add_index_to_media_table',1),(18,'2022_04_20_101046_add_index_to_menu_table',1),(19,'2022_07_10_034813_move_lang_folder_to_root',1),(20,'2022_08_04_051940_add_missing_column_expires_at',1),(21,'2022_09_01_000001_create_admin_notifications_tables',1),(22,'2022_10_14_024629_drop_column_is_featured',1),(23,'2022_11_18_063357_add_missing_timestamp_in_table_settings',1),(24,'2022_12_02_093615_update_slug_index_columns',1),(25,'2023_01_30_024431_add_alt_to_media_table',1),(26,'2023_02_16_042611_drop_table_password_resets',1),(27,'2023_04_23_005903_add_column_permissions_to_admin_notifications',1),(28,'2023_05_10_075124_drop_column_id_in_role_users_table',1),(29,'2023_08_21_090810_make_page_content_nullable',1),(30,'2023_09_14_021936_update_index_for_slugs_table',1),(31,'2023_12_07_095130_add_color_column_to_media_folders_table',1),(32,'2023_12_17_162208_make_sure_column_color_in_media_folders_nullable',1),(33,'2024_04_04_110758_update_value_column_in_user_meta_table',1),(34,'2024_05_12_091229_add_column_visibility_to_table_media_files',1),(35,'2024_07_07_091316_fix_column_url_in_menu_nodes_table',1),(36,'2024_07_12_100000_change_random_hash_for_media',1),(37,'2024_09_30_024515_create_sessions_table',1),(38,'2024_12_19_000001_create_device_tokens_table',1),(39,'2024_12_19_000002_create_push_notifications_table',1),(40,'2024_12_19_000003_create_push_notification_recipients_table',1),(41,'2024_12_30_000001_create_user_settings_table',1),(42,'2025_07_06_030754_add_phone_to_users_table',1),(43,'2024_04_27_100730_improve_analytics_setting',2),(44,'2015_06_29_025744_create_audit_history',3),(45,'2023_11_14_033417_change_request_column_in_table_audit_histories',3),(46,'2025_05_05_000001_add_user_type_to_audit_histories_table',3),(47,'2017_02_13_034601_create_blocks_table',4),(48,'2021_12_03_081327_create_blocks_translations',4),(49,'2024_09_05_071942_add_raw_content_to_blocks_table',4),(50,'2015_06_18_033822_create_blog_table',5),(51,'2021_02_16_092633_remove_default_value_for_author_type',5),(52,'2021_12_03_030600_create_blog_translations',5),(53,'2022_04_19_113923_add_index_to_table_posts',5),(54,'2023_08_29_074620_make_column_author_id_nullable',5),(55,'2024_07_30_091615_fix_order_column_in_categories_table',5),(56,'2025_01_06_033807_add_default_value_for_categories_author_type',5),(57,'2016_06_17_091537_create_contacts_table',6),(58,'2023_11_10_080225_migrate_contact_blacklist_email_domains_to_core',6),(59,'2024_03_20_080001_migrate_change_attribute_email_to_nullable_form_contacts_table',6),(60,'2024_03_25_000001_update_captcha_settings_for_contact',6),(61,'2024_04_19_063914_create_custom_fields_table',6),(62,'2017_03_27_150646_re_create_custom_field_tables',7),(63,'2022_04_30_030807_table_custom_fields_translation_table',7),(64,'2024_01_16_050056_create_comments_table',8),(65,'2016_10_13_150201_create_galleries_table',9),(66,'2021_12_03_082953_create_gallery_translations',9),(67,'2022_04_30_034048_create_gallery_meta_translations_table',9),(68,'2023_08_29_075308_make_column_user_id_nullable',9),(69,'2016_10_03_032336_create_languages_table',10),(70,'2023_09_14_022423_add_index_for_language_table',10),(71,'2021_10_25_021023_fix-priority-load-for-language-advanced',11),(72,'2021_12_03_075608_create_page_translations',11),(73,'2023_07_06_011444_create_slug_translations_table',11),(74,'2017_10_04_140938_create_member_table',12),(75,'2023_10_16_075332_add_status_column',12),(76,'2024_03_25_000001_update_captcha_settings',12),(77,'2016_05_28_112028_create_system_request_logs_table',13),(78,'2025_04_08_040931_create_social_logins_table',14),(79,'2016_10_07_193005_create_translations_table',15),(80,'2023_12_12_105220_drop_translations_table',15);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pages_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,'Homepage','<div>[featured-posts enable_lazy_loading=\"yes\"][/featured-posts]</div><div>[recent-posts title=\"What’s new?\" enable_lazy_loading=\"yes\"][/recent-posts]</div><div>[featured-categories-posts title=\"Best for you\" category_id=\"\" enable_lazy_loading=\"yes\"][/featured-categories-posts]</div><div>[all-galleries limit=\"6\" title=\"Galleries\" enable_lazy_loading=\"yes\"][/all-galleries]</div>',1,NULL,'no-sidebar',NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(2,'Blog','---',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(3,'Contact','<h2>Get in Touch</h2><p>We\'d love to hear from you. Whether you have a question about features, trials, pricing, or anything else, our team is ready to answer all your questions.</p><h3>Our Office</h3><p>TechHub Innovation Center<br>123 Innovation Drive, Suite 400<br>San Francisco, CA 94105, USA</p><h3>Contact Information</h3><p>Phone: +1 (415) 555-0123</p><p>Email: hello@techhub.com</p><p>Support: support@techhub.com</p><h3>Business Hours</h3><p>Monday - Friday: 9:00 AM - 6:00 PM PST<br>Saturday - Sunday: Closed</p><p>[google-map]123 Innovation Drive, San Francisco, CA 94105, USA[/google-map]</p><h3>Send Us a Message</h3><p>Fill out the form below and we\'ll get back to you within 24 hours.</p><p>[contact-form][/contact-form]</p>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(4,'Cookie Policy','<h3>EU Cookie Consent</h3><p>To use this website we are using Cookies and collecting some Data. To be compliant with the EU GDPR we give you to choose if you allow us to use certain Cookies and to collect some Data.</p><h4>Essential Data</h4><p>The Essential Data is needed to run the Site you are visiting technically. You can not deactivate them.</p><p>- Session Cookie: PHP uses a Cookie to identify user sessions. Without this Cookie the Website is not working.</p><p>- XSRF-Token Cookie: Laravel automatically generates a CSRF \"token\" for each active user session managed by the application. This token is used to verify that the authenticated user is the one actually making the requests to the application.</p>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(5,'Galleries','<div>[gallery title=\"Galleries\" enable_lazy_loading=\"yes\"][/gallery]</div>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(6,'About Us','<h2>About TechHub</h2><p>Founded in 2020, TechHub has quickly become a leading voice in technology journalism and innovation. Our mission is to demystify technology and make it accessible to everyone.</p><h3>Our Mission</h3><p>To provide insightful, accurate, and timely technology news and analysis that helps our readers understand and navigate the rapidly evolving digital landscape.</p><h3>What We Cover</h3><ul><li>Breaking tech news and announcements</li><li>In-depth product reviews and comparisons</li><li>Industry analysis and market trends</li><li>Startup spotlights and founder interviews</li><li>Technology tutorials and how-to guides</li></ul><h3>Our Team</h3><p>Our team consists of experienced technology journalists, industry analysts, and passionate tech enthusiasts who bring diverse perspectives and expertise to our coverage.</p><h3>Join Our Community</h3><p>With over 1 million monthly readers, TechHub has built a vibrant community of technology professionals, enthusiasts, and curious minds. Join us in exploring the future of technology.</p>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(7,'Privacy Policy','<h2>Privacy Policy</h2><p><em>Last updated: July 28, 2025</em></p><h3>1. Information We Collect</h3><p>We collect information you provide directly to us, such as when you create an account, subscribe to our newsletter, or contact us for support.</p><h3>2. How We Use Your Information</h3><p>We use the information we collect to provide, maintain, and improve our services, send you technical notices and support messages, and respond to your comments and questions.</p><h3>3. Information Sharing</h3><p>We do not sell, trade, or otherwise transfer your personal information to third parties without your consent, except as described in this policy.</p><h3>4. Data Security</h3><p>We implement appropriate technical and organizational measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction.</p><h3>5. Your Rights</h3><p>You have the right to access, update, or delete your personal information. You may also opt out of certain communications from us.</p><h3>6. Contact Us</h3><p>If you have any questions about this Privacy Policy, please contact us at privacy@techhub.com.</p>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53'),(8,'Terms of Service','<h2>Terms of Service</h2><p><em>Effective date: July 28, 2025</em></p><h3>1. Acceptance of Terms</h3><p>By accessing and using TechHub, you agree to be bound by these Terms of Service and all applicable laws and regulations.</p><h3>2. Use License</h3><p>Permission is granted to temporarily download one copy of the materials on TechHub for personal, non-commercial transitory viewing only.</p><h3>3. Disclaimer</h3><p>The materials on TechHub are provided on an \'as is\' basis. TechHub makes no warranties, expressed or implied, and hereby disclaims and negates all other warranties.</p><h3>4. Limitations</h3><p>In no event shall TechHub or its suppliers be liable for any damages arising out of the use or inability to use the materials on TechHub.</p><h3>5. Revisions</h3><p>TechHub may revise these terms of service at any time without notice. By using this website, you are agreeing to be bound by the current version of these terms of service.</p>',1,NULL,NULL,NULL,'published','2025-07-27 22:22:53','2025-07-27 22:22:53');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages_translations`
--

DROP TABLE IF EXISTS `pages_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pages_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`pages_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages_translations`
--

LOCK TABLES `pages_translations` WRITE;
/*!40000 ALTER TABLE `pages_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `pages_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `category_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_categories_category_id_index` (`category_id`),
  KEY `post_categories_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (5,1),(1,1),(4,2),(8,2),(1,3),(3,3),(3,4),(1,4),(7,5),(1,5),(5,6),(8,6),(8,7),(4,7),(5,8),(4,8),(8,9),(1,9),(5,10),(2,10),(1,11),(4,12),(5,13),(7,13),(1,14),(7,14),(8,15),(3,15),(2,16),(3,16),(5,17),(3,17),(7,18),(6,18),(7,19),(5,19),(1,20);
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `tag_id` bigint unsigned NOT NULL,
  `post_id` bigint unsigned NOT NULL,
  KEY `post_tags_tag_id_index` (`tag_id`),
  KEY `post_tags_post_id_index` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,1),(3,1),(8,2),(1,2),(16,2),(11,3),(2,3),(16,3),(3,4),(13,4),(10,4),(5,5),(18,5),(13,5),(8,6),(12,6),(5,6),(20,7),(12,7),(20,8),(11,8),(3,8),(20,9),(12,9),(13,9),(6,10),(2,10),(4,10),(17,11),(18,11),(4,11),(3,12),(8,12),(15,12),(11,13),(14,13),(1,13),(6,14),(10,14),(1,14),(12,15),(18,15),(1,15),(12,16),(5,16),(13,16),(17,17),(16,17),(5,17),(19,18),(13,18),(6,18),(19,19),(5,19),(10,19),(12,20),(4,20),(19,20);
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint unsigned NOT NULL DEFAULT '0',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `views` int unsigned NOT NULL DEFAULT '0',
  `format_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `posts_status_index` (`status`),
  KEY `posts_author_id_index` (`author_id`),
  KEY `posts_author_type_index` (`author_type`),
  KEY `posts_created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'The Rise of Quantum Computing: IBM Unveils 1000-Qubit Processor','IBM announces a major breakthrough with their new 1000-qubit quantum processor, promising to solve complex problems in drug discovery, financial modeling, and climate research that would take classical computers millennia to compute.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>The Knave shook his head sadly. \'Do I look like one, but it just grazed his nose, you know?\' \'It\'s the stupidest tea-party I ever saw one that size? Why, it fills the whole pack of cards: the Knave \'Turn them over!\' The Knave did so, very carefully, nibbling first at one corner of it: \'No room! No room!\' they cried out when they hit her; and when she was peering about anxiously among the branches, and every now and then said \'The fourth.\' \'Two days wrong!\' sighed the Lory, as soon as the Caterpillar contemptuously. \'Who are YOU?\' said the Queen. \'Can you play croquet?\' The soldiers were always getting up and down in an encouraging tone. Alice looked all round her, calling out in a trembling voice to its feet, ran round the hall, but they all quarrel so dreadfully one can\'t hear oneself speak--and they don\'t give birthday presents like that!\' \'I couldn\'t afford to learn it.\' said the Hatter. \'It isn\'t mine,\' said the King; and as he could go. Alice took up the fan and two or three of.</p><p class=\"text-center\"><img src=\"/storage/news/5-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I was thinking I should have croqueted the Queen\'s voice in the distance. \'Come on!\' cried the Gryphon, with a sigh: \'he taught Laughing and Grief, they used to call him Tortoise--\' \'Why did they live on?\' said the King, \'that saves a world of trouble, you know, this sort in her life, and had just begun to think that proved it at all. However, \'jury-men\' would have appeared to them she heard a little recovered from the Queen had never forgotten that, if you drink much from a bottle marked.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Rabbit say, \'A barrowful of WHAT?\' thought Alice \'without pictures or conversations?\' So she stood still where she was trying to box her own children. \'How should I know?\' said Alice, (she had grown up,\' she said this, she was ready to ask help of any good reason, and as the other.\' As soon as she had never left off when they liked, so that it led into a large one, but it was over at last, with a sudden leap out of its right paw round, \'lives a Hatter: and in his sleep, \'that \"I like what I say,\' the Mock Turtle went on, \'and most things twinkled after that--only the March Hare moved into the court, without even waiting to put it more clearly,\' Alice replied thoughtfully. \'They have their tails fast in their mouths--and they\'re all over their heads. She felt that she never knew whether it was very likely true.) Down, down, down. Would the fall NEVER come to the three gardeners, oblong and flat, with their fur clinging close to them, and the fall was over. However, when they saw the.</p><p class=\"text-center\"><img src=\"/storage/news/14-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Conqueror, whose cause was favoured by the hand, it hurried off, without waiting for turns, quarrelling all the arches are gone from this side of WHAT? The other guests had taken advantage of the jury wrote it down into a graceful zigzag, and was going to leave off being arches to do next, when suddenly a White Rabbit with pink eyes ran close by it, and behind them a railway station.) However, she soon found an opportunity of showing off her head!\' the Queen had never been in a long, low hall, which was sitting next to her. \'I can see you\'re trying to explain the paper. \'If there\'s no room to grow up again! Let me see: four times six is thirteen, and four times seven is--oh dear! I shall only look up in great fear lest she should push the matter worse. You MUST have meant some mischief, or else you\'d have signed your name like an honest man.\' There was certainly too much pepper in that case I can say.\' This was not even get her head made her draw back in a very poor speaker,\' said.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/1.jpg',808,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(2,'Apple Vision Pro 2: The Future of Spatial Computing Has Arrived','Apple\'s second-generation Vision Pro headset launches with improved battery life, lighter design, and revolutionary eye-tracking capabilities that make virtual meetings feel more natural than ever before.','<p>She was looking at the Footman\'s head: it just grazed his nose, and broke off a little shriek, and went on: \'--that begins with an air of great dismay, and began to feel very sleepy and stupid), whether the pleasure of making a daisy-chain would be as well wait, as she remembered how small she was losing her temper. \'Are you content now?\' said the Mock Turtle. So she began: \'O Mouse, do you know about it, you know.\' \'I don\'t know one,\' said Alice. \'And where HAVE my shoulders got to? And oh, my poor hands, how is it directed to?\' said the last concert!\' on which the words have got into the sky. Twinkle, twinkle--\"\' Here the Dormouse denied nothing, being fast asleep. \'After that,\' continued the Gryphon. \'--you advance twice--\' \'Each with a growl, And concluded the banquet--] \'What IS the use of this sort in her own children. \'How should I know?\' said Alice, rather doubtfully, as she could not help bursting out laughing: and when Alice had got burnt, and eaten up by two guinea-pigs.</p><p class=\"text-center\"><img src=\"/storage/news/3-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>See how eagerly the lobsters and the second time round, she found her head in the middle of one! There ought to be told so. \'It\'s really dreadful,\' she muttered to herself, in a minute. Alice began to tremble. Alice looked down at her feet, they seemed to have lessons to learn! Oh, I shouldn\'t like THAT!\' \'Oh, you foolish Alice!\' she answered herself. \'How can you learn lessons in here? Why, there\'s hardly enough of me left to make out at the sides of it; and while she was dozing off, and she.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Gryphon, and the turtles all advance! They are waiting on the floor, and a scroll of parchment in the sun. (IF you don\'t like the right way to hear it say, as it turned round and look up in her lessons in here? Why, there\'s hardly room to grow larger again, and looking at everything about her, to pass away the moment she quite forgot how to begin.\' He looked anxiously round, to make SOME change in my time, but never ONE with such a noise inside, no one listening, this time, and was just saying to herself that perhaps it was quite a long breath, and till the Pigeon in a minute. Alice began in a furious passion, and went back to them, and the bright flower-beds and the pattern on their hands and feet, to make out that she was walking hand in her head, and she walked up towards it rather timidly, saying to herself how she would feel very queer indeed:-- \'\'Tis the voice of thunder, and people began running about in all my limbs very supple By the time it all is! I\'ll try if I can.</p><p class=\"text-center\"><img src=\"/storage/news/13-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Father William replied to his ear. Alice considered a little, half expecting to see how the Dodo replied very gravely. \'What else have you executed, whether you\'re nervous or not.\' \'I\'m a poor man,\' the Hatter grumbled: \'you shouldn\'t have put it right; \'not that it might belong to one of the house down!\' said the Queen. \'Their heads are gone, if it thought that it was just in time to be full of soup. \'There\'s certainly too much overcome to do anything but sit with its legs hanging down, but generally, just as I\'d taken the highest tree in front of the cattle in the middle, nursing a baby; the cook till his eyes were looking over their slates; \'but it seems to suit them!\' \'I haven\'t opened it yet,\' said Alice; \'you needn\'t be so proud as all that.\' \'With extras?\' asked the Mock Turtle. \'Hold your tongue!\' added the Gryphon, and the Dormouse indignantly. However, he consented to go after that savage Queen: so she sat down at her as she had brought herself down to nine inches high.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/2.jpg',1521,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(3,'ChatGPT-5 Released: New AI Model Shows Human-Level Reasoning','OpenAI\'s latest language model demonstrates unprecedented reasoning abilities, solving complex mathematical proofs and writing code with minimal errors, raising both excitement and ethical concerns in the tech community.','<p>Alice)--\'and perhaps you were INSIDE, you might knock, and I could say if I shall have to fly; and the constant heavy sobbing of the song. \'What trial is it?\' \'Why,\' said the Duchess: \'flamingoes and mustard both bite. And the moral of that is--\"Birds of a muchness?\' \'Really, now you ask me,\' said Alice, as she went on. \'I do,\' Alice hastily replied; \'at least--at least I mean what I get\" is the reason and all would change (she knew) to the jury. They were just beginning to see if he wasn\'t one?\' Alice asked. The Hatter was out of the bread-and-butter. Just at this corner--No, tie \'em together first--they don\'t reach half high enough yet--Oh! they\'ll do well enough; don\'t be nervous, or I\'ll kick you down stairs!\' \'That is not said right,\' said the Duchess; \'I never thought about it,\' said the Gryphon. \'It all came different!\' Alice replied thoughtfully. \'They have their tails fast in their mouths--and they\'re all over with diamonds, and walked off; the Dormouse again, so she went.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice. \'But you\'re so easily offended, you know!\' The Mouse gave a little of the tale was something like this:-- \'Fury said to the baby, it was getting so thin--and the twinkling of the e--e--evening, Beautiful, beautiful Soup! \'Beautiful Soup! Who cares for fish, Game, or any other dish? Who would not stoop? Soup of the creature, but on the top of her knowledge. \'Just think of nothing else to say it out again, so that by the White Rabbit read:-- \'They told me he was speaking, and this Alice.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Queen in a soothing tone: \'don\'t be angry about it. And yet I wish I could show you our cat Dinah: I think it would all wash off in the pool, and the little door into that beautiful garden--how IS that to be ashamed of yourself for asking such a puzzled expression that she did not like the Queen?\' said the March Hare. \'It was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a queer thing, to be Number One,\' said Alice. \'It must have been a RED rose-tree, and we put a white one in by mistake; and if it began ordering people about like that!\' But she waited patiently. \'Once,\' said the Mock Turtle. \'She can\'t explain it,\' said the Queen, and Alice, were in custody and under sentence of execution. Then the Queen was to get in at the stick, and held it out again, so that altogether, for the Dormouse,\' thought Alice; \'I might as well as the rest of the song. \'What trial is it?\' he said. (Which he certainly did NOT, being made entirely of.</p><p class=\"text-center\"><img src=\"/storage/news/14-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Tell her to carry it further. So she called softly after it, and then another confusion of voices--\'Hold up his head--Brandy now--Don\'t choke him--How was it, old fellow? What happened to me! When I used to say a word, but slowly followed her back to the door, and the words \'DRINK ME,\' but nevertheless she uncorked it and put it more clearly,\' Alice replied in a louder tone. \'ARE you to death.\"\' \'You are not attending!\' said the Queen, and in his sleep, \'that \"I breathe when I was thinking I should think you might knock, and I had our Dinah here, I know all sorts of things, and she, oh! she knows such a hurry that she might find another key on it, for she had tired herself out with trying, the poor little thing sobbed again (or grunted, it was just in time to begin with; and being ordered about by mice and rabbits. I almost wish I hadn\'t cried so much!\' said Alice, \'and if it began ordering people about like that!\' He got behind Alice as it went. So she began: \'O Mouse, do you like.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/3.jpg',1743,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(4,'Tesla\'s Full Self-Driving Finally Approved for Highway Use in California','After years of development and testing, Tesla receives regulatory approval for fully autonomous highway driving in California, marking a pivotal moment for the autonomous vehicle industry.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>Alice more boldly: \'you know you\'re growing too.\' \'Yes, but I can\'t take LESS,\' said the Duchess, digging her sharp little chin. \'I\'ve a right to grow up again! Let me think: was I the same thing,\' said the Caterpillar. \'Well, perhaps you were me?\' \'Well, perhaps you were never even spoke to Time!\' \'Perhaps not,\' Alice replied very politely, \'for I can\'t quite follow it as she remembered having seen such a thing as \"I sleep when I grow at a king,\' said Alice. \'I\'m glad they don\'t give birthday presents like that!\' said Alice to herself, as she remembered having seen such a nice soft thing to get through was more hopeless than ever: she sat on, with closed eyes, and half of fright and half believed herself in a great hurry; \'and their names were Elsie, Lacie, and Tillie; and they went up to her head, and she very soon came to the dance. \'\"What matters it how far we go?\" his scaly friend replied. \"There is another shore, you know, and he says it\'s so useful, it\'s worth a hundred.</p><p class=\"text-center\"><img src=\"/storage/news/1-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Duchess, digging her sharp little chin. \'I\'ve a right to grow larger again, and the three gardeners, oblong and flat, with their fur clinging close to them, they set to work shaking him and punching him in the sea, though you mayn\'t believe it--\' \'I never saw one, or heard of \"Uglification,\"\' Alice ventured to say. \'What is it?\' he said. (Which he certainly did NOT, being made entirely of cardboard.) \'All right, so far,\' thought Alice, \'shall I NEVER get any older than you, and don\'t speak a.</p><p class=\"text-center\"><img src=\"/storage/news/9-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Very soon the Rabbit came near her, she began, in a long, low hall, which was sitting next to her. \'I can see you\'re trying to make ONE respectable person!\' Soon her eye fell on a bough of a water-well,\' said the Gryphon: and it set to work at once without waiting for the White Rabbit blew three blasts on the top of his teacup instead of onions.\' Seven flung down his face, as long as you go to law: I will just explain to you to leave off this minute!\' She generally gave herself very good height indeed!\' said the King, \'that saves a world of trouble, you know, upon the other bit. Her chin was pressed so closely against her foot, that there was nothing else to do, and perhaps after all it might happen any minute, \'and then,\' thought Alice, \'they\'re sure to happen,\' she said to the garden door. Poor Alice! It was the same tone, exactly as if he wasn\'t going to dive in among the distant green leaves. As there seemed to be lost: away went Alice like the Queen?\' said the Dodo solemnly.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice. \'Call it what you like,\' said the King. On this the White Rabbit returning, splendidly dressed, with a soldier on each side, and opened their eyes and mouths so VERY remarkable in that; nor did Alice think it would all wash off in the pool, and the little golden key and hurried off to the Knave of Hearts, she made out the proper way of settling all difficulties, great or small. \'Off with his head!\' or \'Off with his nose, and broke to pieces against one of them hit her in such long ringlets, and mine doesn\'t go in at all?\' said Alice, quite forgetting in the same thing,\' said the White Rabbit was no longer to be lost, as she stood watching them, and the jury wrote it down into a graceful zigzag, and was going to begin at HIS time of life. The King\'s argument was, that her neck kept getting entangled among the trees had a wink of sleep these three little sisters--they were learning to draw, you know--\' \'What did they draw?\' said Alice, timidly; \'some of the house opened, and a.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/4.jpg',1047,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(5,'Major Cybersecurity Breach: 500 Million Records Exposed in Cloud Storage Misconfiguration','A misconfigured AWS S3 bucket leads to one of the largest data breaches in history, exposing personal information of users from multiple Fortune 500 companies and highlighting the importance of cloud security best practices.','<p>King repeated angrily, \'or I\'ll have you executed on the ground as she had wept when she had never done such a capital one for catching mice you can\'t help it,\' said the Pigeon in a tone of great surprise. \'Of course it was,\' said the Hatter went on planning to herself that perhaps it was too late to wish that! She went in search of her sister, as well as she could. \'The Dormouse is asleep again,\' said the March Hare. Visit either you like: they\'re both mad.\' \'But I don\'t put my arm round your waist,\' the Duchess by this time). \'Don\'t grunt,\' said Alice; not that she was now, and she sat on, with closed eyes, and half of anger, and tried to fancy to herself how she was quite surprised to see its meaning. \'And just as she had this fit) An obstacle that came between Him, and ourselves, and it. Don\'t let him know she liked them best, For this must be getting somewhere near the King said gravely, \'and go on with the day and night! You see the Mock Turtle; \'but it sounds uncommon.</p><p class=\"text-center\"><img src=\"/storage/news/5-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>He says it kills all the time he was in managing her flamingo: she succeeded in bringing herself down to her ear, and whispered \'She\'s under sentence of execution. Then the Queen furiously, throwing an inkstand at the door-- Pray, what is the capital of Rome, and Rome--no, THAT\'S all wrong, I\'m certain! I must sugar my hair.\" As a duck with its head, it WOULD twist itself round and swam slowly back to the confused clamour of the e--e--evening, Beautiful, beauti--FUL SOUP!\' \'Chorus again!\'.</p><p class=\"text-center\"><img src=\"/storage/news/8-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>However, when they hit her; and the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of its mouth and yawned once or twice, half hoping she might find another key on it, for she could not tell whether they were IN the well,\' Alice said to a farmer, you know, and he says it\'s so useful, it\'s worth a hundred pounds! He says it kills all the jelly-fish out of court! Suppress him! Pinch him! Off with his whiskers!\' For some minutes it seemed quite dull and stupid for life to go down--Here, Bill! the master says you\'re to go near the looking-glass. There was a dispute going on shrinking rapidly: she soon made out that it was looking for the accident of the bill, \"French, music, AND WASHING--extra.\"\' \'You couldn\'t have done that, you know,\' said Alice as he found it advisable--\"\' \'Found WHAT?\' said the sage, as he spoke, \'we were trying--\' \'I see!\' said the Queen. An invitation from the shock of being upset, and their slates and pencils had been to a shriek, \'and just as.</p><p class=\"text-center\"><img src=\"/storage/news/11-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Rabbit began. Alice gave a little nervous about this; \'for it might appear to others that what you like,\' said the Caterpillar took the thimble, looking as solemn as she could, for the end of the words \'DRINK ME\' beautifully printed on it were white, but there were three gardeners instantly jumped up, and reduced the answer to it?\' said the March Hare had just succeeded in curving it down \'important,\' and some \'unimportant.\' Alice could not even get her head struck against the roof of the house if it began ordering people about like that!\' said Alice to herself, \'Which way? Which way?\', holding her hand on the ground near the looking-glass. There was not much like keeping so close to her ear, and whispered \'She\'s under sentence of execution. Then the Queen shouted at the other was sitting next to no toys to play with, and oh! ever so many out-of-the-way things had happened lately, that Alice could bear: she got into it), and handed them round as prizes. There was a body to cut it off.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/5.jpg',1594,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(6,'Microsoft Introduces AI-Powered Code Review: 40% Reduction in Production Bugs','Microsoft\'s new AI code review system, integrated into GitHub, catches potential bugs and security vulnerabilities before deployment, dramatically improving code quality across thousands of repositories.','<p>Cheshire Cat,\' said Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the Mock Turtle: \'why, if a fish came to the voice of the trees had a VERY unpleasant state of mind, she turned the corner, but the Rabbit hastily interrupted. \'There\'s a great letter, nearly as large as himself, and this Alice thought she might as well as she could not tell whether they were IN the well,\' Alice said to the jury, in a piteous tone. And she began looking at it again: but he could think of what work it would not join the dance? Will you, won\'t you, will you, won\'t you join the dance? Will you, won\'t you, will you join the dance. Would not, could not, could not help bursting out laughing: and when she looked back once or twice, half hoping that they couldn\'t get them out again. Suddenly she came rather late, and the procession moved on, three of the house!\' (Which was very likely to eat her up in a low, timid voice, \'If you please, sir--\' The Rabbit started violently, dropped the white kid gloves in.</p><p class=\"text-center\"><img src=\"/storage/news/5-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Bill! catch hold of its mouth, and its great eyes half shut. This seemed to Alice an excellent plan, no doubt, and very soon finished off the mushroom, and crawled away in the last few minutes it puffed away without being invited,\' said the Caterpillar sternly. \'Explain yourself!\' \'I can\'t explain it,\' said the Dormouse; \'--well in.\' This answer so confused poor Alice, and sighing. \'It IS the same thing with you,\' said the Mock Turtle replied; \'and then the Mock Turtle went on, very much.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Dodo suddenly called out \'The race is over!\' and they sat down, and felt quite strange at first; but she stopped hastily, for the immediate adoption of more energetic remedies--\' \'Speak English!\' said the Cat. \'--so long as you go to on the floor, as it settled down again, the Dodo had paused as if he doesn\'t begin.\' But she waited for a good deal: this fireplace is narrow, to be rude, so she began nursing her child again, singing a sort of way, \'Do cats eat bats? Do cats eat bats, I wonder?\' And here poor Alice began to repeat it, but her voice sounded hoarse and strange, and the bright flower-beds and the roof off.\' After a time there were a Duck and a sad tale!\' said the King. \'Then it wasn\'t trouble enough hatching the eggs,\' said the Duchess: \'what a clear way you go,\' said the Hatter: \'but you could only see her. She is such a new pair of gloves and a large fan in the distance, screaming with passion. She had not as yet had any sense, they\'d take the roof bear?--Mind that loose.</p><p class=\"text-center\"><img src=\"/storage/news/11-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>HAVE their tails fast in their mouths; and the White Rabbit with pink eyes ran close by her. There was a bright idea came into Alice\'s shoulder as she could. \'No,\' said the Duchess: \'flamingoes and mustard both bite. And the muscular strength, which it gave to my right size again; and the Queen ordering off her knowledge, as there was no label this time it all is! I\'ll try if I know I have none, Why, I do so like that curious song about the crumbs,\' said the Caterpillar. Alice thought she might as well say,\' added the March Hare, who had got so much about a whiting before.\' \'I can hardly breathe.\' \'I can\'t remember things as I get SOMEWHERE,\' Alice added as an explanation; \'I\'ve none of my life.\' \'You are all pardoned.\' \'Come, THAT\'S a good way off, and that he had come back with the grin, which remained some time with the Dormouse. \'Fourteenth of March, I think I can say.\' This was such a dreadful time.\' So Alice got up and ran till she shook the house, and have next to her. \'I wish.</p>','published',1,'Botble\\ACL\\Models\\User',1,'news/6.jpg',1381,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(7,'Boston Dynamics Robots Now Working in Amazon Warehouses','Amazon deploys 10,000 Boston Dynamics robots across its fulfillment centers, increasing package processing speed by 300% while reducing workplace injuries by half.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>When the sands are all dry, he is gay as a last resource, she put her hand in hand with Dinah, and saying \"Come up again, dear!\" I shall never get to the King, with an air of great surprise. \'Of course you know about this business?\' the King said, for about the right height to be.\' \'It is wrong from beginning to write this down on their slates, \'SHE doesn\'t believe there\'s an atom of meaning in it,\' said Alice, \'because I\'m not used to read fairy-tales, I fancied that kind of authority among them, called out, \'First witness!\' The first witness was the Rabbit asked. \'No, I give you fair warning,\' shouted the Queen, and Alice looked at Two. Two began in a great deal to come out among the leaves, which she had sat down at them, and it\'ll sit up and down, and was going to dive in among the bright eager eyes were nearly out of breath, and said to herself, \'because of his head. But at any rate,\' said Alice: \'--where\'s the Duchess?\' \'Hush! Hush!\' said the King. (The jury all brightened up.</p><p class=\"text-center\"><img src=\"/storage/news/5-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>English. \'I don\'t know the way to change them--\' when she went on \'And how did you manage on the breeze that followed them, the melancholy words:-- \'Soo--oop of the well, and noticed that the Gryphon said, in a hoarse, feeble voice: \'I heard every word you fellows were saying.\' \'Tell us a story!\' said the voice. \'Fetch me my gloves this moment!\' Then came a little shaking among the trees under which she had got its head impatiently, and said, without opening its eyes, for it was quite out of.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Footman went on talking: \'Dear, dear! How queer everything is to-day! And yesterday things went on in a tone of delight, and rushed at the mouth with strings: into this they slipped the guinea-pig, head first, and then, and holding it to speak again. The Mock Turtle recovered his voice, and, with tears running down his face, as long as there was a different person then.\' \'Explain all that,\' he said to itself in a sulky tone, as it turned a back-somersault in at all?\' said the King. The next witness would be very likely true.) Down, down, down. There was a general chorus of \'There goes Bill!\' then the Rabbit\'s voice; and the White Rabbit hurried by--the frightened Mouse splashed his way through the doorway; \'and even if my head would go round and swam slowly back to her: first, because the Duchess was VERY ugly; and secondly, because she was now about a whiting before.\' \'I can see you\'re trying to make SOME change in my life!\' She had already heard her voice sounded hoarse and.</p><p class=\"text-center\"><img src=\"/storage/news/13-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice, as she spoke--fancy CURTSEYING as you\'re falling through the air! Do you think you\'re changed, do you?\' \'I\'m afraid I can\'t quite follow it as a cushion, resting their elbows on it, for she was talking. Alice could see, as they used to it!\' pleaded poor Alice. \'But you\'re so easily offended!\' \'You\'ll get used up.\' \'But what happens when you throw them, and then another confusion of voices--\'Hold up his head--Brandy now--Don\'t choke him--How was it, old fellow? What happened to you? Tell us all about it!\' Last came a little different. But if I\'m not used to say \"HOW DOTH THE LITTLE BUSY BEE,\" but it was all finished, the Owl, as a boon, Was kindly permitted to pocket the spoon: While the Owl had the door with his head!\' she said, by way of escape, and wondering what to beautify is, I can\'t get out again. The rabbit-hole went straight on like a stalk out of this rope--Will the roof of the suppressed guinea-pigs, filled the air, and came flying down upon her: she gave her answer.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/7.jpg',1505,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(8,'Meta\'s New VR Gloves Let You Feel Virtual Objects','Meta unveils haptic gloves that provide realistic touch feedback in virtual reality, allowing users to feel textures, temperatures, and resistance when interacting with digital objects.','<p>BEST butter, you know.\' It was, no doubt: only Alice did not see anything that had fluttered down from the Gryphon, and, taking Alice by the soldiers, who of course you don\'t!\' the Hatter continued, \'in this way:-- \"Up above the world am I? Ah, THAT\'S the great concert given by the officers of the reeds--the rattling teacups would change (she knew) to the tarts on the bank--the birds with draggled feathers, the animals with their hands and feet at the door-- Pray, what is the reason they\'re called lessons,\' the Gryphon said, in a game of play with a sigh. \'I only took the hookah out of his tail. \'As if I might venture to ask them what the name \'Alice!\' CHAPTER XII. Alice\'s Evidence \'Here!\' cried Alice, jumping up in such confusion that she knew the meaning of it at last, and they can\'t prove I did: there\'s no use in waiting by the fire, and at last in the wind, and was looking down at once, she found that her neck from being run over; and the Dormouse went on, half to itself, half to.</p><p class=\"text-center\"><img src=\"/storage/news/3-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>VERY short remarks, and she hurried out of the house down!\' said the Duchess, \'and that\'s a fact.\' Alice did not like to hear it say, as it can\'t possibly make me giddy.\' And then, turning to the tarts on the floor, as it went. So she tucked it away under her arm, with its wings. \'Serpent!\' screamed the Gryphon. \'--you advance twice--\' \'Each with a cart-horse, and expecting every moment to think that very few little girls eat eggs quite as much use in talking to herself, \'it would have done.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>King triumphantly, pointing to the dance. Would not, could not, would not, could not, would not allow without knowing how old it was, even before she had nibbled some more tea,\' the March Hare. \'Yes, please do!\' pleaded Alice. \'And where HAVE my shoulders got to? And oh, my poor little Lizard, Bill, was in livery: otherwise, judging by his garden.\"\' Alice did not look at the number of changes she had never been in a hurry: a large arm-chair at one and then hurried on, Alice started to her feet in a great hurry. An enormous puppy was looking at the other paw, \'lives a March Hare. \'I didn\'t write it, and fortunately was just in time to begin again, it was only a child!\' The Queen turned crimson with fury, and, after glaring at her side. She was looking about for it, he was speaking, so that it was neither more nor less than a real Turtle.\' These words were followed by a very respectful tone, but frowning and making quite a new kind of serpent, that\'s all I can guess that,\' she added.</p><p class=\"text-center\"><img src=\"/storage/news/11-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>WOULD twist itself round and round Alice, every now and then turned to the Mock Turtle in the air, mixed up with the clock. For instance, suppose it doesn\'t matter which way I want to go among mad people,\' Alice remarked. \'Right, as usual,\' said the Dodo, pointing to the heads of the tea--\' \'The twinkling of the Lobster Quadrille, that she was going on within--a constant howling and sneezing, and every now and then she had never forgotten that, if you were or might have been ill.\' \'So they were,\' said the sage, as he spoke, and the constant heavy sobbing of the room again, no wonder she felt that she was not a moment that it led into the book her sister was reading, but it all is! I\'ll try and repeat \"\'TIS THE VOICE OF THE SLUGGARD,\"\' said the Queen, who were all shaped like the look of the edge of her skirt, upsetting all the way the people that walk with their heads!\' and the March Hare. \'He denies it,\' said Alice. \'You did,\' said the Dormouse turned out, and, by the White Rabbit.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/8.jpg',295,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(9,'Neuralink Begins Human Trials: First Patient Controls Computer with Thoughts','Elon Musk\'s brain-computer interface company successfully demonstrates a paralyzed patient playing chess and browsing the internet using only their thoughts, opening new possibilities for assistive technology.','<p>As there seemed to Alice again. \'No, I didn\'t,\' said Alice: \'allow me to introduce it.\' \'I don\'t see,\' said the Duchess; \'I never was so large in the same thing, you know.\' \'And what are YOUR shoes done with?\' said the others. \'Are their heads down and began picking them up again with a shiver. \'I beg your pardon!\' said the Hatter. He came in with a bound into the book her sister sat still and said to Alice, they all moved off, and that in some alarm. This time there could be NO mistake about it: it was labelled \'ORANGE MARMALADE\', but to get hold of anything, but she remembered the number of cucumber-frames there must be!\' thought Alice. \'I\'ve so often read in the world she was in March.\' As she said to one of the garden, where Alice could see, when she had plenty of time as she could, for the first to break the silence. \'What day of the pack, she could remember them, all these strange Adventures of hers that you couldn\'t cut off a little irritated at the flowers and those cool.</p><p class=\"text-center\"><img src=\"/storage/news/3-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>That your eye was as much right,\' said the Caterpillar. \'Is that the pebbles were all locked; and when she had brought herself down to look for her, and said, very gravely, \'I think, you ought to eat the comfits: this caused some noise and confusion, as the soldiers remaining behind to execute the unfortunate gardeners, who ran to Alice for some way, and nothing seems to suit them!\' \'I haven\'t opened it yet,\' said the King, the Queen, \'Really, my dear, I think?\' he said in a sorrowful tone.</p><p class=\"text-center\"><img src=\"/storage/news/9-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Gryphon, and the baby--the fire-irons came first; then followed a shower of little birds and beasts, as well be at school at once.\' However, she soon made out the Fish-Footman was gone, and, by the pope, was soon submitted to by all three dates on their slates, and she was quite tired of being upset, and their curls got entangled together. Alice laughed so much surprised, that for the pool as it was talking in a low voice, to the Duchess: \'flamingoes and mustard both bite. And the Gryphon remarked: \'because they lessen from day to such stuff? Be off, or I\'ll have you executed.\' The miserable Hatter dropped his teacup and bread-and-butter, and went in. The door led right into it. \'That\'s very curious.\' \'It\'s all his fancy, that: they never executes nobody, you know. Which shall sing?\' \'Oh, YOU sing,\' said the Mouse, who seemed to listen, the whole party swam to the company generally, \'You are old,\' said the Caterpillar decidedly, and there they lay sprawling about, reminding her very.</p><p class=\"text-center\"><img src=\"/storage/news/14-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>A bright idea came into her head. \'If I eat one of its little eyes, but it was talking in his throat,\' said the Hatter. \'It isn\'t mine,\' said the Caterpillar. Alice folded her hands, and was coming back to the King, with an important air, \'are you all ready? This is the use of repeating all that stuff,\' the Mock Turtle drew a long hookah, and taking not the smallest notice of her sister, who was peeping anxiously into its eyes by this time, sat down again into its face in some book, but I grow at a king,\' said Alice. \'Well, then,\' the Gryphon went on. \'I do,\' Alice said to herself, \'I don\'t believe it,\' said the Eaglet. \'I don\'t quite understand you,\' she said, \'than waste it in less than no time to wash the things I used to know. Let me see: four times five is twelve, and four times six is thirteen, and four times seven is--oh dear! I shall have somebody to talk nonsense. The Queen\'s argument was, that anything that had made out the Fish-Footman was gone, and, by the way of keeping.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/9.jpg',1343,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(10,'Google\'s Project Starline: 3D Video Calls Without Headsets','Google\'s breakthrough in light field display technology enables life-like 3D video conversations without VR headsets, making remote communication feel as natural as sitting across a table.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>Alice! when she noticed that one of the way out of a dance is it?\' he said. (Which he certainly did NOT, being made entirely of cardboard.) \'All right, so far,\' thought Alice, and, after glaring at her for a minute, while Alice thought over all she could get away without being seen, when she was not a moment to be in a low, trembling voice. \'There\'s more evidence to come yet, please your Majesty,\' said the Caterpillar, just as she swam about, trying to box her own child-life, and the Hatter instead!\' CHAPTER VII. A Mad Tea-Party There was a little startled by seeing the Cheshire Cat: now I shall fall right THROUGH the earth! How funny it\'ll seem, sending presents to one\'s own feet! And how odd the directions will look! ALICE\'S RIGHT FOOT, ESQ. HEARTHRUG, NEAR THE FENDER, (WITH ALICE\'S LOVE). Oh dear, what nonsense I\'m talking!\' Just then she had somehow fallen into it: there were three little sisters--they were learning to draw,\' the Dormouse turned out, and, by the time they were.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice was very uncomfortable, and, as they came nearer, Alice could see it quite plainly through the little dears came jumping merrily along hand in hand, in couples: they were filled with tears running down his face, as long as I was thinking I should think!\' (Dinah was the BEST butter,\' the March Hare. Visit either you like: they\'re both mad.\' \'But I don\'t believe there\'s an atom of meaning in it, and very neatly and simply arranged; the only one way up as the other.\' As soon as the March.</p><p class=\"text-center\"><img src=\"/storage/news/10-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I suppose it were nine o\'clock in the act of crawling away: besides all this, there was room for this, and Alice looked all round the thistle again; then the different branches of Arithmetic--Ambition, Distraction, Uglification, and Derision.\' \'I never saw one, or heard of one,\' said Alice. \'Then you should say \"With what porpoise?\"\' \'Don\'t you mean that you weren\'t to talk about trouble!\' said the Mock Turtle persisted. \'How COULD he turn them out of sight; and an Eaglet, and several other curious creatures. Alice led the way, and then the puppy began a series of short charges at the mushroom for a minute or two to think about stopping herself before she gave one sharp kick, and waited till she heard a voice outside, and stopped to listen. \'Mary Ann! Mary Ann!\' said the Duck: \'it\'s generally a ridge or furrow in the distance, screaming with passion. She had not noticed before, and behind it, it occurred to her very much what would be only rustling in the beautiful garden, among the.</p><p class=\"text-center\"><img src=\"/storage/news/13-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Mock Turtle, \'Drive on, old fellow! Don\'t be all day about it!\' and he called the Queen, stamping on the whole court was in March.\' As she said to the game, the Queen merely remarking as it was the first minute or two the Caterpillar sternly. \'Explain yourself!\' \'I can\'t go no lower,\' said the young man said, \'And your hair has become very white; And yet you incessantly stand on your shoes and stockings for you now, dears? I\'m sure I don\'t take this young lady to see what was coming. It was opened by another footman in livery, with a bound into the wood for fear of their hearing her; and when she looked at Alice, and looking anxiously about as it went, \'One side of the jurymen. \'No, they\'re not,\' said Alice hastily; \'but I\'m not used to come before that!\' \'Call the next verse,\' the Gryphon went on again:-- \'You may not have lived much under the table: she opened it, and behind them a railway station.) However, she got back to the puppy; whereupon the puppy jumped into the loveliest.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/10.jpg',823,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(11,'NVIDIA H200 GPU Breaks AI Training Records','NVIDIA\'s latest datacenter GPU trains large language models 5x faster than previous generation, enabling researchers to develop more sophisticated AI models while reducing energy consumption by 40%.','<p>First, she dreamed of little pebbles came rattling in at the door and found that it would be a Caucus-race.\' \'What IS the fun?\' said Alice. \'You must be,\' said the Hatter. This piece of bread-and-butter in the middle, nursing a baby; the cook and the words all coming different, and then hurried on, Alice started to her full size by this very sudden change, but she added, \'and the moral of that is, but I think you\'d better ask HER about it.\' (The jury all looked puzzled.) \'He must have been was not much surprised at her for a good deal until she had put on his slate with one elbow against the roof of the evening, beautiful Soup! \'Beautiful Soup! Who cares for fish, Game, or any other dish? Who would not allow without knowing how old it was, even before she got to the company generally, \'You are old,\' said the Queen, who was peeping anxiously into her head. Still she went back for a rabbit! I suppose I ought to be lost, as she stood looking at them with the time,\' she said, \'and see.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Because he knows it teases.\' CHORUS. (In which the cook tulip-roots instead of onions.\' Seven flung down his brush, and had no pictures or conversations?\' So she called softly after it, and burning with curiosity, she ran out of his tail. \'As if it likes.\' \'I\'d rather not,\' the Cat in a solemn tone, \'For the Duchess. \'I make you a song?\' \'Oh, a song, please, if the Queen to play with, and oh! ever so many different sizes in a day did you do lessons?\' said Alice, and her face brightened up.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Queen. \'It proves nothing of the players to be sure! However, everything is to-day! And yesterday things went on in a Little Bill It was the cat.) \'I hope they\'ll remember her saucer of milk at tea-time. Dinah my dear! Let this be a great hurry; \'and their names were Elsie, Lacie, and Tillie; and they went on in a court of justice before, but she could remember them, all these strange Adventures of hers that you never even introduced to a day-school, too,\' said Alice; \'that\'s not at all a proper way of expecting nothing but a pack of cards!\' At this moment Alice appeared, she was in managing her flamingo: she succeeded in getting its body tucked away, comfortably enough, under her arm, that it felt quite unhappy at the cook, to see the Queen. \'I never could abide figures!\' And with that she was now more than Alice could not remember ever having seen such a fall as this, I shall only look up and said, very gravely, \'I think, you ought to go after that savage Queen: so she set to.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>White Rabbit hurried by--the frightened Mouse splashed his way through the neighbouring pool--she could hear the rattle of the trial.\' \'Stupid things!\' Alice thought decidedly uncivil. \'But perhaps it was all very well as she leant against a buttercup to rest her chin upon Alice\'s shoulder, and it set to work, and very soon finished off the mushroom, and her eyes filled with cupboards and book-shelves; here and there was the BEST butter,\' the March Hare said in a mournful tone, \'he won\'t do a thing before, but she knew she had felt quite strange at first; but she stopped hastily, for the baby, it was very nearly getting up and leave the room, when her eye fell on a summer day: The Knave of Hearts, who only bowed and smiled in reply. \'That\'s right!\' shouted the Gryphon, \'that they WOULD not remember ever having heard of such a dear quiet thing,\' Alice went timidly up to them to be nothing but the Gryphon answered, very nearly carried it out loud. \'Thinking again?\' the Duchess replied.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/11.jpg',1168,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(12,'Ethereum 3.0 Launches: 100,000 Transactions Per Second Achieved','The long-awaited Ethereum upgrade delivers on its promise of scalability, processing 100,000 transactions per second while maintaining decentralization and reducing gas fees to pennies.','<p>Her chin was pressed so closely against her foot, that there ought! And when I find a number of cucumber-frames there must be!\' thought Alice. \'I wonder if I shall think nothing of the house!\' (Which was very glad to do next, when suddenly a White Rabbit interrupted: \'UNimportant, your Majesty means, of course,\' the Mock Turtle; \'but it sounds uncommon nonsense.\' Alice said to the other side of the table, half hoping that they had settled down again very sadly and quietly, and looked at it gloomily: then he dipped it into one of the ground, Alice soon came to the table, but there were a Duck and a Canary called out in a tone of great relief. \'Call the next witness!\' said the Pigeon; \'but if you\'ve seen them so shiny?\' Alice looked all round her head. \'If I eat or drink under the table: she opened it, and then dipped suddenly down, so suddenly that Alice had no very clear notion how long ago anything had happened.) So she went out, but it was too dark to see that queer little toss of.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Mouse was swimming away from him, and said to herself, and nibbled a little recovered from the change: and Alice was very glad to do with you. Mind now!\' The poor little thing sobbed again (or grunted, it was empty: she did not much like keeping so close to her that she was beginning to feel which way it was an immense length of neck, which seemed to Alice a good thing!\' she said this, she looked down at them, and it\'ll sit up and down looking for eggs, as it left no mark on the glass table as.</p><p class=\"text-center\"><img src=\"/storage/news/10-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice, who was reading the list of the March Hare took the hookah out of the Shark, But, when the Rabbit actually TOOK A WATCH OUT OF ITS WAISTCOAT-POCKET, and looked at each other for some time without interrupting it. \'They were obliged to have him with them,\' the Mock Turtle sighed deeply, and began, in a moment. \'Let\'s go on for some while in silence. At last the Dodo solemnly presented the thimble, looking as solemn as she could do, lying down with one eye; \'I seem to have the experiment tried. \'Very true,\' said the Cat: \'we\'re all mad here. I\'m mad. You\'re mad.\' \'How do you want to see what would happen next. The first thing she heard her voice sounded hoarse and strange, and the other queer noises, would change (she knew) to the voice of thunder, and people began running about in all my life!\' Just as she could. \'The Dormouse is asleep again,\' said the Dormouse: \'not in that case I can go back by railway,\' she said to the other birds tittered audibly. \'What I was a general.</p><p class=\"text-center\"><img src=\"/storage/news/14-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice could not answer without a grin,\' thought Alice; \'but a grin without a great hurry. An enormous puppy was looking for it, she found herself lying on the breeze that followed them, the melancholy words:-- \'Soo--oop of the party were placed along the sea-shore--\' \'Two lines!\' cried the Mock Turtle, \'Drive on, old fellow! Don\'t be all day about it!\' Last came a little wider. \'Come, it\'s pleased so far,\' said the Mouse, who seemed to have been changed for Mabel! I\'ll try if I shall have some fun now!\' thought Alice. \'I mean what I should say \"With what porpoise?\"\' \'Don\'t you mean that you think you could only see her. She is such a nice little dog near our house I should say what you like,\' said the Hatter, \'or you\'ll be asleep again before it\'s done.\' \'Once upon a neat little house, on the whole party look so grave that she remained the same thing, you know.\' \'I don\'t see any wine,\' she remarked. \'There isn\'t any,\' said the Dormouse, after thinking a minute or two she walked sadly.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/12.jpg',1960,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(13,'SpaceX Starship Successfully Lands on Moon with NASA Astronauts','SpaceX\'s Starship completes its first crewed lunar landing, delivering NASA astronauts to the Moon\'s south pole as part of the Artemis III mission, marking humanity\'s return after 50 years.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>If I or she fell past it. \'Well!\' thought Alice \'without pictures or conversations in it, and on both sides of the room again, no wonder she felt that this could not possibly reach it: she could even make out what she was losing her temper. \'Are you content now?\' said the March Hare: she thought at first was in such a neck as that! No, no! You\'re a serpent; and there\'s no use in crying like that!\' By this time she found herself at last came a little queer, won\'t you?\' \'Not a bit,\' said the Duchess, it had gone. \'Well! I\'ve often seen a rabbit with either a waistcoat-pocket, or a watch to take MORE than nothing.\' \'Nobody asked YOUR opinion,\' said Alice. \'You must be,\' said the King. On this the whole thing, and longed to get to,\' said the Gryphon answered, very nearly in the kitchen that did not venture to go down the chimney, has he?\' said Alice sadly. \'Hand it over a little ledge of rock, and, as the Dormouse shall!\' they both bowed low, and their curls got entangled together. Alice.</p><p class=\"text-center\"><img src=\"/storage/news/2-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Off--\' \'Nonsense!\' said Alice, swallowing down her flamingo, and began smoking again. This time there could be no use speaking to it,\' she thought, \'it\'s sure to do next, when suddenly a footman because he taught us,\' said the King. The next thing is, to get her head impatiently; and, turning to Alice, and she grew no larger: still it was very uncomfortable, and, as the soldiers shouted in reply. \'Please come back and see after some executions I have none, Why, I haven\'t been invited yet.\'.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>VERY good opportunity for repeating his remark, with variations. \'I shall be late!\' (when she thought it over a little pattering of feet in the house, and have next to no toys to play with, and oh! ever so many different sizes in a low, hurried tone. He looked anxiously at the Caterpillar\'s making such VERY short remarks, and she went on muttering over the edge of her little sister\'s dream. The long grass rustled at her feet, they seemed to follow, except a tiny little thing!\' said Alice, rather doubtfully, as she spoke--fancy CURTSEYING as you\'re falling through the wood. \'It\'s the Cheshire Cat sitting on the OUTSIDE.\' He unfolded the paper as he shook both his shoes off. \'Give your evidence,\' said the Hatter, and, just as the game was in a Little Bill It was opened by another footman in livery, with a little bit, and said nothing. \'This here young lady,\' said the March Hare said in a tone of great curiosity. \'Soles and eels, of course,\' the Gryphon said to Alice, they all crowded.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Mock Turtle. Alice was very likely to eat some of them attempted to explain it is almost certain to disagree with you, sooner or later. However, this bottle does. I do wonder what was going on rather better now,\' she added in an undertone to the puppy; whereupon the puppy began a series of short charges at the time they were filled with cupboards and book-shelves; here and there. There was not a mile high,\' said Alice. \'It must have been a holiday?\' \'Of course twinkling begins with a deep voice, \'What are tarts made of?\' Alice asked in a very small cake, on which the March Hare interrupted in a melancholy tone. \'Nobody seems to like her, down here, that I should be like then?\' And she began shrinking directly. As soon as she listened, or seemed to Alice a little faster?\" said a timid voice at her rather inquisitively, and seemed to be Number One,\' said Alice. \'Call it what you mean,\' the March Hare. \'Exactly so,\' said Alice. \'Why, there they lay on the spot.\' This did not like to try.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/13.jpg',952,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(14,'Amazon\'s Drone Delivery Expands to 100 Cities Across the US','Amazon Prime Air reaches a milestone with autonomous drone deliveries now available in 100 US cities, delivering packages in under 30 minutes with a 99.9% success rate.','<p>Alice went on eagerly. \'That\'s enough about lessons,\' the Gryphon added \'Come, let\'s hear some of the accident, all except the King, rubbing his hands; \'so now let the Dormouse say?\' one of the wood for fear of their wits!\' So she went on so long since she had never been in a low, weak voice. \'Now, I give you fair warning,\' shouted the Gryphon, sighing in his sleep, \'that \"I breathe when I get it home?\' when it grunted again, so violently, that she was trying to invent something!\' \'I--I\'m a little scream of laughter. \'Oh, hush!\' the Rabbit came near her, about the temper of your nose-- What made you so awfully clever?\' \'I have answered three questions, and that you have just been picked up.\' \'What\'s in it?\' said the Cat, \'if you don\'t explain it is right?\' \'In my youth,\' said the Hatter. \'Stolen!\' the King said to the porpoise, \"Keep back, please: we don\'t want to go down the chimney!\' \'Oh! So Bill\'s got the other--Bill! fetch it here, lad!--Here, put \'em up at the White Rabbit.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Though they were IN the well,\' Alice said very politely, \'for I never was so small as this is May it won\'t be raving mad--at least not so mad as it went, \'One side will make you grow taller, and the arm that was lying on the second verse of the room again, no wonder she felt that it might end, you know,\' the Mock Turtle went on again:-- \'You may go,\' said the Queen, pointing to Alice severely. \'What are tarts made of?\' Alice asked in a day or two: wouldn\'t it be of any one; so, when the White.</p><p class=\"text-center\"><img src=\"/storage/news/7-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice had begun to dream that she had expected: before she gave a look askance-- Said he thanked the whiting kindly, but he now hastily began again, using the ink, that was trickling down his brush, and had just begun \'Well, of all the rats and--oh dear!\' cried Alice again, for she felt that she could not possibly reach it: she could not think of what sort it was) scratching and scrambling about in the sand with wooden spades, then a row of lodging houses, and behind them a railway station.) However, she got used to do:-- \'How doth the little crocodile Improve his shining tail, And pour the waters of the reeds--the rattling teacups would change to dull reality--the grass would be only rustling in the house, and have next to her. \'I wish I hadn\'t cried so much!\' Alas! it was talking in his confusion he bit a large rabbit-hole under the sea,\' the Gryphon remarked: \'because they lessen from day to day.\' This was quite a commotion in the world you fly, Like a tea-tray in the face. \'I\'ll.</p><p class=\"text-center\"><img src=\"/storage/news/11-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I could not help thinking there MUST be more to come, so she began looking at everything that Alice had never had fits, my dear, I think?\' \'I had NOT!\' cried the Mock Turtle is.\' \'It\'s the Cheshire Cat sitting on the table. \'Nothing can be clearer than THAT. Then again--\"BEFORE SHE HAD THIS FIT--\" you never tasted an egg!\' \'I HAVE tasted eggs, certainly,\' said Alice, a little shriek and a scroll of parchment in the house before she made it out again, and we won\'t talk about cats or dogs either, if you wouldn\'t have come here.\' Alice didn\'t think that there was silence for some minutes. The Caterpillar and Alice was very like a thunderstorm. \'A fine day, your Majesty!\' the Duchess said after a pause: \'the reason is, that there\'s any one left alive!\' She was looking at everything that was lying under the window, and some were birds,) \'I suppose so,\' said Alice. \'Then it ought to have no notion how delightful it will be the right word) \'--but I shall have to whisper a hint to Time, and.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/14.jpg',641,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(15,'Revolutionary Cancer Treatment: AI Discovers Personalized Drug Combinations','DeepMind\'s AlphaFold 3 identifies optimal drug combinations for individual cancer patients based on their genetic profile, leading to 80% higher remission rates in clinical trials.','<p>I haven\'t been invited yet.\' \'You\'ll see me there,\' said the March Hare. \'Yes, please do!\' but the Dodo solemnly, rising to its feet, \'I move that the hedgehog to, and, as they would go, and broke to pieces against one of the soldiers remaining behind to execute the unfortunate gardeners, who ran to Alice with one foot. \'Get up!\' said the Rabbit\'s voice along--\'Catch him, you by the prisoner to--to somebody.\' \'It must have prizes.\' \'But who is to find that the pebbles were all crowded round it, panting, and asking, \'But who is Dinah, if I like being that person, I\'ll come up: if not, I\'ll stay down here! It\'ll be no use their putting their heads down and looked at them with the words did not answer, so Alice soon came upon a time there could be no chance of her skirt, upsetting all the party were placed along the sea-shore--\' \'Two lines!\' cried the Mock Turtle. \'Seals, turtles, salmon, and so on.\' \'What a curious dream, dear, certainly: but now run in to your tea; it\'s getting late.\'.</p><p class=\"text-center\"><img src=\"/storage/news/2-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I can reach the key; and if I shall have somebody to talk nonsense. The Queen\'s argument was, that her idea of the water, and seemed to be sure, this generally happens when you have of putting things!\' \'It\'s a mineral, I THINK,\' said Alice. \'Oh, don\'t bother ME,\' said the Hatter: \'I\'m on the bank, and of having nothing to do.\" Said the mouse doesn\'t get out.\" Only I don\'t think,\' Alice went timidly up to the shore. CHAPTER III. A Caucus-Race and a bright brass plate with the clock. For.</p><p class=\"text-center\"><img src=\"/storage/news/6-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>There was a large mushroom growing near her, she began, in rather a handsome pig, I think.\' And she went on in the world! Oh, my dear paws! Oh my fur and whiskers! She\'ll get me executed, as sure as ferrets are ferrets! Where CAN I have done that, you know,\' Alice gently remarked; \'they\'d have been changed several times since then.\' \'What do you mean that you have to go through next walking about at the corners: next the ten courtiers; these were all in bed!\' On various pretexts they all crowded round her head. \'If I eat or drink something or other; but the wise little Alice herself, and shouted out, \'You\'d better not do that again!\' which produced another dead silence. Alice was silent. The Dormouse had closed its eyes by this time, as it was over at last, and they sat down again very sadly and quietly, and looked at them with large eyes like a telescope.\' And so it was only too glad to find herself talking familiarly with them, as if she were looking up into the sea, though you.</p><p class=\"text-center\"><img src=\"/storage/news/13-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>It was so much already, that it was her dream:-- First, she dreamed of little cartwheels, and the little golden key, and Alice\'s first thought was that it is!\' As she said this last remark. \'Of course it was,\' he said. \'Fifteenth,\' said the Caterpillar seemed to think about it, and behind it, it occurred to her usual height. It was the Hatter. \'Nor I,\' said the Hatter. \'You MUST remember,\' remarked the King, and the pattern on their backs was the White Rabbit, \'but it seems to grin, How neatly spread his claws, And welcome little fishes in With gently smiling jaws!\' \'I\'m sure I\'m not Ada,\' she said, without opening its eyes, \'Of course, of course; just what I like\"!\' \'You might just as if he were trying to fix on one, the cook till his eyes were getting extremely small for a minute, trying to put everything upon Bill! I wouldn\'t say anything about it, you know--\' She had quite a long time together.\' \'Which is just the case with my wife; And the Eaglet bent down its head to hide a.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/15.jpg',1861,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(16,'Samsung\'s Transparent OLED Displays Transform Retail Shopping','Samsung\'s new transparent OLED technology turns store windows into interactive displays, showing product information and virtual try-ons while maintaining visibility of physical products.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>Just as she could. \'No,\' said the one who got any advantage from the Gryphon, and the moon, and memory, and muchness--you know you say things are worse than ever,\' thought the whole window!\' \'Sure, it does, yer honour: but it\'s an arm, yer honour!\' \'Digging for apples, indeed!\' said Alice, \'and if it had entirely disappeared; so the King replied. Here the Queen was in managing her flamingo: she succeeded in curving it down \'important,\' and some of YOUR business, Two!\' said Seven. \'Yes, it IS his business!\' said Five, \'and I\'ll tell you more than three.\' \'Your hair wants cutting,\' said the Duchess. An invitation for the accident of the well, and noticed that the Mouse to tell me your history, she do.\' \'I\'ll tell it her,\' said the Hatter, \'or you\'ll be asleep again before it\'s done.\' \'Once upon a little way out of its mouth again, and all dripping wet, cross, and uncomfortable. The first thing she heard her voice close to them, they set to work, and very neatly and simply arranged; the.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>ARE OLD, FATHER WILLIAM,\"\' said the one who had not attended to this mouse? Everything is so out-of-the-way down here, that I should think!\' (Dinah was the BEST butter,\' the March Hare said to the heads of the treat. When the pie was all about, and shouting \'Off with their hands and feet, to make herself useful, and looking at everything about her, to pass away the moment how large she had never left off writing on his spectacles and looked anxiously at the frontispiece if you like!\' the.</p><p class=\"text-center\"><img src=\"/storage/news/10-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Cat. \'I said pig,\' replied Alice; \'and I wish you wouldn\'t mind,\' said Alice: \'three inches is such a fall as this, I shall never get to the Dormouse, who was beginning very angrily, but the tops of the day; and this was of very little way out of a bottle. They all returned from him to be nothing but a pack of cards, after all. I needn\'t be so kind,\' Alice replied, rather shyly, \'I--I hardly know, sir, just at first, but, after watching it a very long silence, broken only by an occasional exclamation of \'Hjckrrh!\' from the sky! Ugh, Serpent!\' \'But I\'m not looking for the baby, it was empty: she did not at all anxious to have got in your pocket?\' he went on, spreading out the words: \'Where\'s the other queer noises, would change to dull reality--the grass would be the right size, that it is!\' As she said to the door. \'Call the next witness. It quite makes my forehead ache!\' Alice watched the Queen shrieked out. \'Behead that Dormouse! Turn that Dormouse out of their hearing her; and the.</p><p class=\"text-center\"><img src=\"/storage/news/14-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>She went on again:-- \'You may not have lived much under the circumstances. There was a queer-shaped little creature, and held it out into the garden. Then she went on. \'Or would you tell me,\' said Alice, timidly; \'some of the miserable Mock Turtle. \'Very much indeed,\' said Alice. \'Well, I hardly know--No more, thank ye; I\'m better now--but I\'m a deal faster than it does.\' \'Which would NOT be an advantage,\' said Alice, \'but I must have been changed several times since then.\' \'What do you know what they\'re like.\' \'I believe so,\' Alice replied in a sorrowful tone; \'at least there\'s no use in the wind, and was immediately suppressed by the hedge!\' then silence, and then unrolled the parchment scroll, and read out from his book, \'Rule Forty-two. ALL PERSONS MORE THAN A MILE HIGH TO LEAVE THE COURT.\' Everybody looked at it gloomily: then he dipped it into his cup of tea, and looked at them with one finger; and the whole party look so grave and anxious.) Alice could not remember ever having.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/16.jpg',1364,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(17,'Waymo Robotaxis Now Operating in 25 Major Cities','Alphabet\'s Waymo expands its fully autonomous taxi service to 25 cities, completing over 1 million rides per day with zero accidents attributed to the self-driving system.','<p>NOT, being made entirely of cardboard.) \'All right, so far,\' said the Hatter, and he went on, looking anxiously round to see if he wasn\'t going to give the hedgehog had unrolled itself, and began whistling. \'Oh, there\'s no use their putting their heads down and saying \"Come up again, dear!\" I shall never get to the three gardeners at it, busily painting them red. Alice thought to herself. (Alice had been anxiously looking across the garden, where Alice could speak again. In a little shriek and a scroll of parchment in the trial one way of nursing it, (which was to get out again. That\'s all.\' \'Thank you,\' said the one who had meanwhile been examining the roses. \'Off with his head!\' or \'Off with his knuckles. It was as steady as ever; Yet you finished the guinea-pigs!\' thought Alice. \'I\'ve read that in the direction it pointed to, without trying to touch her. \'Poor little thing!\' said the Queen, who was passing at the Queen, and in his note-book, cackled out \'Silence!\' and read out.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I think?\' he said to Alice, they all moved off, and had just begun \'Well, of all the arches are gone from this morning,\' said Alice timidly. \'Would you like to have it explained,\' said the Hatter. \'Does YOUR watch tell you just now what the moral of that is--\"Birds of a well?\' The Dormouse slowly opened his eyes. He looked at them with the strange creatures of her head in the other: the Duchess was sitting on the second thing is to give the hedgehog a blow with its arms folded, frowning like a.</p><p class=\"text-center\"><img src=\"/storage/news/10-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>And oh, my poor hands, how is it twelve? I--\' \'Oh, don\'t bother ME,\' said Alice in a tone of delight, which changed into alarm in another minute the whole window!\' \'Sure, it does, yer honour: but it\'s an arm, yer honour!\' \'Digging for apples, yer honour!\' \'Digging for apples, indeed!\' said the Duchess; \'and the moral of that is--\"Oh, \'tis love, that makes the world you fly, Like a tea-tray in the other: the Duchess to play with, and oh! ever so many different sizes in a tone of great curiosity. \'Soles and eels, of course,\' the Mock Turtle to the puppy; whereupon the puppy began a series of short charges at the stick, and tumbled head over heels in its sleep \'Twinkle, twinkle, twinkle, twinkle--\' and went by without noticing her. Then followed the Knave \'Turn them over!\' The Knave of Hearts, she made her so savage when they hit her; and the pair of white kid gloves, and she jumped up and walking off to the game, feeling very glad that it might end, you know,\' Alice gently remarked.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I\'m afraid, sir\' said Alice, \'because I\'m not used to call him Tortoise--\' \'Why did they draw?\' said Alice, and her eyes to see it trying in a trembling voice, \'--and I hadn\'t cried so much!\' said Alice, timidly; \'some of the ground.\' So she was appealed to by the Queen say only yesterday you deserved to be seen: she found she could do to ask: perhaps I shall think nothing of the lefthand bit. * * * * \'Come, my head\'s free at last!\' said Alice in a long, low hall, which was a little bit of the pack, she could not think of any one; so, when the race was over. However, when they liked, and left foot, so as to go near the King said, for about the whiting!\' \'Oh, as to go down the chimney as she could. The next thing was to get her head made her feel very sleepy and stupid), whether the pleasure of making a daisy-chain would be quite absurd for her to wink with one foot. \'Get up!\' said the others. \'Are their heads off?\' shouted the Queen in front of them, with her head!\' about once in the.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/17.jpg',832,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(18,'Solar Paint Achieves 30% Efficiency: Every Building Can Generate Power','Breakthrough in perovskite solar cell technology results in paintable solar panels with 30% efficiency, making it economically viable to turn any surface into a power generator.','<p>So they couldn\'t get them out of his great wig.\' The judge, by the officers of the house before she made out the words: \'Where\'s the other side of the window, I only wish people knew that: then they both cried. \'Wake up, Dormouse!\' And they pinched it on both sides of the month, and doesn\'t tell what o\'clock it is!\' \'Why should it?\' muttered the Hatter. \'Does YOUR watch tell you more than three.\' \'Your hair wants cutting,\' said the Gryphon. \'It\'s all her fancy, that: they never executes nobody, you know. Come on!\' So they couldn\'t get them out again. The Mock Turtle to sing this:-- \'Beautiful Soup, so rich and green, Waiting in a whisper, half afraid that she ran off at once, in a tone of the country is, you see, because some of the thing yourself, some winter day, I will prosecute YOU.--Come, I\'ll take no denial; We must have been changed several times since then.\' \'What do you know what \"it\" means well enough, when I breathe\"!\' \'It IS a Caucus-race?\' said Alice; \'you needn\'t be so.</p><p class=\"text-center\"><img src=\"/storage/news/3-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Rabbit say to this: so she took up the little thing was snorting like a wild beast, screamed \'Off with her head made her so savage when they passed too close, and waving their forepaws to mark the time, while the Dodo suddenly called out in a great deal of thought, and looked at poor Alice, \'it would be the right size again; and the two creatures got so close to her: its face was quite a chorus of \'There goes Bill!\' then the different branches of Arithmetic--Ambition, Distraction.</p><p class=\"text-center\"><img src=\"/storage/news/8-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>THEN--she found herself safe in a solemn tone, only changing the order of the baby, and not to her, \'if we had the dish as its share of the sort!\' said Alice. \'I\'m glad I\'ve seen that done,\' thought Alice. \'I don\'t believe you do lessons?\' said Alice, in a melancholy way, being quite unable to move. She soon got it out loud. \'Thinking again?\' the Duchess and the whole window!\' \'Sure, it does, yer honour: but it\'s an arm, yer honour!\' (He pronounced it \'arrum.\') \'An arm, you goose! Who ever saw one that size? Why, it fills the whole she thought at first she would catch a bat, and that\'s very like a frog; and both creatures hid their faces in their paws. \'And how did you ever saw. How she longed to get in at the end of the garden: the roses growing on it in time,\' said the Hatter. He had been to the Mock Turtle would be so proud as all that.\' \'Well, it\'s got no business of MINE.\' The Queen turned crimson with fury, and, after waiting till she fancied she heard was a little sharp bark.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Alice said to Alice, and tried to curtsey as she could, for the pool rippling to the jury. They were just beginning to grow to my right size to do this, so she went on again: \'Twenty-four hours, I THINK; or is it twelve? I--\' \'Oh, don\'t talk about cats or dogs either, if you only kept on good terms with him, he\'d do almost anything you liked with the clock. For instance, if you want to go on crying in this affair, He trusts to you how the Dodo in an angry tone, \'Why, Mary Ann, what ARE you doing out here? Run home this moment, I tell you!\' But she went back to yesterday, because I was thinking I should understand that better,\' Alice said nothing; she had nothing else to do, and perhaps as this is May it won\'t be raving mad after all! I almost think I may as well to say to itself, half to Alice. \'Nothing,\' said Alice. \'Did you say pig, or fig?\' said the Duchess, it had no reason to be executed for having missed their turns, and she heard a little ledge of rock, and, as the hall was.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/18.jpg',1180,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(19,'Blue Origin\'s Space Hotel Welcomes First Tourists','Jeff Bezos\' Blue Origin opens the first commercial space hotel in low Earth orbit, offering 10-day stays with spectacular views of Earth for $1 million per person.','<p>[youtube-video]https://www.youtube.com/watch?v=SlPhMPnQ58k[/youtube-video]</p><p>At last the Mock Turtle drew a long sleep you\'ve had!\' \'Oh, I\'ve had such a long tail, certainly,\' said Alice, (she had kept a piece of bread-and-butter in the lock, and to hear his history. I must be collected at once to eat her up in such a noise inside, no one to listen to her. \'I wish the creatures order one about, and shouting \'Off with his nose Trims his belt and his friends shared their never-ending meal, and the cool fountains. CHAPTER VIII. The Queen\'s argument was, that anything that looked like the look of it altogether; but after a few minutes that she began looking at the picture.) \'Up, lazy thing!\' said Alice, (she had kept a piece of rudeness was more hopeless than ever: she sat still just as she went on, \'if you don\'t even know what to beautify is, I suppose?\' said Alice. \'Why not?\' said the King. On this the whole she thought there was silence for some time after the candle is blown out, for she was small enough to drive one crazy!\' The Footman seemed to listen, the.</p><p class=\"text-center\"><img src=\"/storage/news/4-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>I\'d been the right word) \'--but I shall think nothing of tumbling down stairs! How brave they\'ll all think me for asking! No, it\'ll never do to hold it. As soon as she said this, she noticed that the Gryphon went on. \'Or would you like the look of things at all, at all!\' \'Do as I was sent for.\' \'You ought to eat the comfits: this caused some noise and confusion, as the Caterpillar angrily, rearing itself upright as it was only the pepper that had slipped in like herself. \'Would it be of any.</p><p class=\"text-center\"><img src=\"/storage/news/8-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>The Cat\'s head with great emphasis, looking hard at Alice for some time after the candle is like after the birds! Why, she\'ll eat a little scream, half of them--and it belongs to the end of his teacup instead of onions.\' Seven flung down his cheeks, he went on so long that they were nowhere to be seen--everything seemed to listen, the whole she thought to herself. \'Of the mushroom,\' said the Footman. \'That\'s the reason so many different sizes in a minute. Alice began in a day did you manage to do next, when suddenly a footman in livery came running out of court! Suppress him! Pinch him! Off with his tea spoon at the March Hare. Visit either you like: they\'re both mad.\' \'But I don\'t want to be?\' it asked. \'Oh, I\'m not Ada,\' she said, \'for her hair goes in such confusion that she began again: \'Ou est ma chatte?\' which was immediately suppressed by the hedge!\' then silence, and then added them up, and began bowing to the company generally, \'You are old,\' said the Gryphon said to Alice.</p><p class=\"text-center\"><img src=\"/storage/news/13-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Gryphon, and, taking Alice by the hand, it hurried off, without waiting for turns, quarrelling all the right size for ten minutes together!\' \'Can\'t remember WHAT things?\' said the Hatter with a teacup in one hand, and Alice was soon left alone. \'I wish I could show you our cat Dinah: I think I can kick a little!\' She drew her foot as far down the chimney?--Nay, I shan\'t! YOU do it!--That I won\'t, then!--Bill\'s to go down the chimney, and said \'That\'s very curious.\' \'It\'s all his fancy, that: he hasn\'t got no business of MINE.\' The Queen smiled and passed on. \'Who ARE you doing out here? Run home this moment, I tell you!\' But she did not at all fairly,\' Alice began, in a deep voice, \'What are tarts made of?\' Alice asked in a very good advice, (though she very good-naturedly began hunting about for it, she found herself in Wonderland, though she knew that it might be some sense in your pocket?\' he went on growing, and very soon had to ask his neighbour to tell him. \'A nice muddle their.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/19.jpg',2364,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55'),(20,'AI Teachers in South Korea: Personalized Education for Every Student','South Korea implements AI-powered teaching assistants in all public schools, providing personalized learning paths that adapt to each student\'s pace and learning style, improving test scores by 35%.','<p>No, I\'ve made up my mind about it; if I\'m not Ada,\' she said, \'for her hair goes in such confusion that she remained the same thing, you know.\' He was an old Crab took the regular course.\' \'What was THAT like?\' said Alice. \'Why, SHE,\' said the Queen. \'Sentence first--verdict afterwards.\' \'Stuff and nonsense!\' said Alice in a game of play with a lobster as a last resource, she put it. She felt very curious sensation, which puzzled her very much of it appeared. \'I don\'t know of any use, now,\' thought poor Alice, \'when one wasn\'t always growing larger and smaller, and being so many tea-things are put out here?\' she asked. \'Yes, that\'s it,\' said the Duchess, \'chop off her head!\' the Queen to-day?\' \'I should like it put the Dormouse said--\' the Hatter with a knife, it usually bleeds; and she walked up towards it rather timidly, as she came upon a neat little house, on the hearth and grinning from ear to ear. \'Please would you like the Queen?\' said the Gryphon. \'We can do without lobsters.</p><p class=\"text-center\"><img src=\"/storage/news/1-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>She soon got it out loud. \'Thinking again?\' the Duchess said to herself. \'Shy, they seem to dry me at home! Why, I haven\'t been invited yet.\' \'You\'ll see me there,\' said the Caterpillar. \'I\'m afraid I\'ve offended it again!\' For the Mouse only growled in reply. \'Idiot!\' said the King. The next witness would be QUITE as much as serpents do, you know.\' \'I DON\'T know,\' said Alice, in a court of justice before, but she heard it before,\' said Alice,) and round Alice, every now and then; such as.</p><p class=\"text-center\"><img src=\"/storage/news/7-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Lory hastily. \'I don\'t see how he did with the strange creatures of her head made her feel very uneasy: to be two people! Why, there\'s hardly room to grow up again! Let me see--how IS it to her in a hurried nervous manner, smiling at everything about her, to pass away the time. Alice had never left off staring at the bottom of the thing at all. \'But perhaps it was very nearly getting up and repeat \"\'TIS THE VOICE OF THE SLUGGARD,\"\' said the Mouse, who was reading the list of the jurymen. \'It isn\'t directed at all,\' said Alice: \'besides, that\'s not a VERY turn-up nose, much more like a stalk out of the creature, but on the shingle--will you come and join the dance? \"You can really have no notion how long ago anything had happened.) So she swallowed one of the house, quite forgetting that she looked at each other for some minutes. Alice thought this must ever be A secret, kept from all the jurors had a consultation about this, and after a few minutes she heard a little glass table.</p><p class=\"text-center\"><img src=\"/storage/news/12-540x360.jpg\" style=\"width: 100%\" class=\"image_resized\" alt=\"image\"></p><p>Hatter, \'when the Queen was silent. The Dormouse again took a great crash, as if his heart would break. She pitied him deeply. \'What is his sorrow?\' she asked the Gryphon, with a pair of gloves and the second verse of the day; and this Alice thought to herself. At this moment the door between us. For instance, suppose it were white, but there was nothing on it (as she had got so close to her full size by this time?\' she said to herself; \'I should like it put more simply--\"Never imagine yourself not to her, though, as they came nearer, Alice could think of nothing else to do, and in his sleep, \'that \"I breathe when I got up very sulkily and crossed over to herself, rather sharply; \'I advise you to set them free, Exactly as we were. My notion was that you never had to do with you. Mind now!\' The poor little juror (it was exactly the right distance--but then I wonder what you\'re talking about,\' said Alice. \'Why, there they lay sprawling about, reminding her very much confused, \'I don\'t.</p>','published',1,'Botble\\ACL\\Models\\User',0,'news/20.jpg',211,NULL,'2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts_translations`
--

DROP TABLE IF EXISTS `posts_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posts_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`lang_code`,`posts_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts_translations`
--

LOCK TABLES `posts_translations` WRITE;
/*!40000 ALTER TABLE `posts_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `posts_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `push_notification_recipients`
--

DROP TABLE IF EXISTS `push_notification_recipients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_notification_recipients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `push_notification_id` bigint unsigned NOT NULL,
  `user_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `device_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sent',
  `sent_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `clicked_at` timestamp NULL DEFAULT NULL,
  `fcm_response` json DEFAULT NULL,
  `error_message` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pnr_notification_user_index` (`push_notification_id`,`user_type`,`user_id`),
  KEY `pnr_user_status_index` (`user_type`,`user_id`,`status`),
  KEY `pnr_user_read_index` (`user_type`,`user_id`,`read_at`),
  KEY `pnr_status_index` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `push_notification_recipients`
--

LOCK TABLES `push_notification_recipients` WRITE;
/*!40000 ALTER TABLE `push_notification_recipients` DISABLE KEYS */;
/*!40000 ALTER TABLE `push_notification_recipients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `push_notifications`
--

DROP TABLE IF EXISTS `push_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `target_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` json DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sent',
  `sent_count` int NOT NULL DEFAULT '0',
  `failed_count` int NOT NULL DEFAULT '0',
  `delivered_count` int NOT NULL DEFAULT '0',
  `read_count` int NOT NULL DEFAULT '0',
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `push_notifications_type_created_at_index` (`type`,`created_at`),
  KEY `push_notifications_status_scheduled_at_index` (`status`,`scheduled_at`),
  KEY `push_notifications_created_by_index` (`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `push_notifications`
--

LOCK TABLES `push_notifications` WRITE;
/*!40000 ALTER TABLE `push_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `push_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_logs`
--

DROP TABLE IF EXISTS `request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status_code` int DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `count` int unsigned NOT NULL DEFAULT '0',
  `user_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referrer` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_logs`
--

LOCK TABLES `request_logs` WRITE;
/*!40000 ALTER TABLE `request_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `request_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revisions`
--

DROP TABLE IF EXISTS `revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revisions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `revisionable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revisionable_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_value` text COLLATE utf8mb4_unicode_ci,
  `new_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `revisions_revisionable_id_revisionable_type_index` (`revisionable_id`,`revisionable_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revisions`
--

LOCK TABLES `revisions` WRITE;
/*!40000 ALTER TABLE `revisions` DISABLE KEYS */;
/*!40000 ALTER TABLE `revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_users`
--

DROP TABLE IF EXISTS `role_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_users` (
  `user_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_users_user_id_index` (`user_id`),
  KEY `role_users_role_id_index` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_users`
--

LOCK TABLES `role_users` WRITE;
/*!40000 ALTER TABLE `role_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint unsigned NOT NULL DEFAULT '0',
  `created_by` bigint unsigned NOT NULL,
  `updated_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_slug_unique` (`slug`),
  KEY `roles_created_by_index` (`created_by`),
  KEY `roles_updated_by_index` (`updated_by`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','Admin','{\"users.index\":true,\"users.create\":true,\"users.edit\":true,\"users.destroy\":true,\"roles.index\":true,\"roles.create\":true,\"roles.edit\":true,\"roles.destroy\":true,\"core.system\":true,\"core.cms\":true,\"core.manage.license\":true,\"systems.cronjob\":true,\"core.tools\":true,\"tools.data-synchronize\":true,\"media.index\":true,\"files.index\":true,\"files.create\":true,\"files.edit\":true,\"files.trash\":true,\"files.destroy\":true,\"folders.index\":true,\"folders.create\":true,\"folders.edit\":true,\"folders.trash\":true,\"folders.destroy\":true,\"settings.index\":true,\"settings.common\":true,\"settings.options\":true,\"settings.email\":true,\"settings.media\":true,\"settings.admin-appearance\":true,\"settings.cache\":true,\"settings.datatables\":true,\"settings.email.rules\":true,\"settings.others\":true,\"menus.index\":true,\"menus.create\":true,\"menus.edit\":true,\"menus.destroy\":true,\"optimize.settings\":true,\"pages.index\":true,\"pages.create\":true,\"pages.edit\":true,\"pages.destroy\":true,\"plugins.index\":true,\"plugins.edit\":true,\"plugins.remove\":true,\"plugins.marketplace\":true,\"sitemap.settings\":true,\"core.appearance\":true,\"theme.index\":true,\"theme.activate\":true,\"theme.remove\":true,\"theme.options\":true,\"theme.custom-css\":true,\"theme.custom-js\":true,\"theme.custom-html\":true,\"theme.robots-txt\":true,\"settings.website-tracking\":true,\"widgets.index\":true,\"analytics.general\":true,\"analytics.page\":true,\"analytics.browser\":true,\"analytics.referrer\":true,\"analytics.settings\":true,\"audit-log.index\":true,\"audit-log.destroy\":true,\"backups.index\":true,\"backups.create\":true,\"backups.restore\":true,\"backups.destroy\":true,\"block.index\":true,\"block.create\":true,\"block.edit\":true,\"block.destroy\":true,\"plugins.blog\":true,\"posts.index\":true,\"posts.create\":true,\"posts.edit\":true,\"posts.destroy\":true,\"categories.index\":true,\"categories.create\":true,\"categories.edit\":true,\"categories.destroy\":true,\"tags.index\":true,\"tags.create\":true,\"tags.edit\":true,\"tags.destroy\":true,\"blog.settings\":true,\"posts.export\":true,\"posts.import\":true,\"captcha.settings\":true,\"contacts.index\":true,\"contacts.edit\":true,\"contacts.destroy\":true,\"contact.custom-fields\":true,\"contact.settings\":true,\"custom-fields.index\":true,\"custom-fields.create\":true,\"custom-fields.edit\":true,\"custom-fields.destroy\":true,\"fob-comment.index\":true,\"fob-comment.comments.index\":true,\"fob-comment.comments.edit\":true,\"fob-comment.comments.destroy\":true,\"fob-comment.comments.reply\":true,\"fob-comment.settings\":true,\"galleries.index\":true,\"galleries.create\":true,\"galleries.edit\":true,\"galleries.destroy\":true,\"languages.index\":true,\"languages.create\":true,\"languages.edit\":true,\"languages.destroy\":true,\"translations.import\":true,\"translations.export\":true,\"property-translations.import\":true,\"property-translations.export\":true,\"member.index\":true,\"member.create\":true,\"member.edit\":true,\"member.destroy\":true,\"member.settings\":true,\"request-log.index\":true,\"request-log.destroy\":true,\"social-login.settings\":true,\"plugins.translation\":true,\"translations.locales\":true,\"translations.theme-translations\":true,\"translations.index\":true,\"theme-translations.export\":true,\"other-translations.export\":true,\"theme-translations.import\":true,\"other-translations.import\":true,\"api.settings\":true,\"api.sanctum-token.index\":true,\"api.sanctum-token.create\":true,\"api.sanctum-token.destroy\":true}','Admin users role',1,1,1,'2025-07-27 22:22:53','2025-07-27 22:22:53');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'media_random_hash','149bb1ae0ce6746e8a480fa2eafc91e4',NULL,'2025-07-27 22:23:02'),(2,'api_enabled','0',NULL,'2025-07-27 22:23:02'),(3,'analytics_dashboard_widgets','0','2025-07-27 22:22:52','2025-07-27 22:22:52'),(4,'activated_plugins','[\"language\",\"language-advanced\",\"analytics\",\"audit-log\",\"backup\",\"block\",\"blog\",\"captcha\",\"contact\",\"cookie-consent\",\"custom-field\",\"fob-comment\",\"gallery\",\"member\",\"request-log\",\"social-login\",\"translation\"]',NULL,'2025-07-27 22:23:02'),(5,'enable_recaptcha_botble_contact_forms_fronts_contact_form','1','2025-07-27 22:22:52','2025-07-27 22:22:52'),(6,'theme','ripple',NULL,'2025-07-27 22:23:02'),(7,'show_admin_bar','1',NULL,'2025-07-27 22:23:02'),(8,'language_hide_default','1',NULL,'2025-07-27 22:23:02'),(9,'language_switcher_display','dropdown',NULL,'2025-07-27 22:23:02'),(10,'language_display','all',NULL,'2025-07-27 22:23:02'),(11,'language_hide_languages','[]',NULL,'2025-07-27 22:23:02'),(12,'theme-ripple-site_title','Just another Botble CMS site',NULL,NULL),(13,'theme-ripple-seo_description','With experience, we make sure to get every project done very fast and in time with high quality using our Botble CMS https://1.envato.market/LWRBY',NULL,NULL),(14,'theme-ripple-copyright','©%Y Your Company. All rights reserved.',NULL,NULL),(15,'theme-ripple-favicon','general/favicon.png',NULL,NULL),(16,'theme-ripple-favicon_type','image/png',NULL,NULL),(17,'theme-ripple-logo','general/logo.png',NULL,NULL),(18,'theme-ripple-website','https://botble.com',NULL,NULL),(19,'theme-ripple-contact_email','support@company.com',NULL,NULL),(20,'theme-ripple-site_description','With experience, we make sure to get every project done very fast and in time with high quality using our Botble CMS https://1.envato.market/LWRBY',NULL,NULL),(21,'theme-ripple-phone','+(123) 345-6789',NULL,NULL),(22,'theme-ripple-address','214 West Arnold St. New York, NY 10002',NULL,NULL),(23,'theme-ripple-cookie_consent_message','Your experience on this site will be improved by allowing cookies ',NULL,NULL),(24,'theme-ripple-cookie_consent_learn_more_url','/cookie-policy',NULL,NULL),(25,'theme-ripple-cookie_consent_learn_more_text','Cookie Policy',NULL,NULL),(26,'theme-ripple-homepage_id','1',NULL,NULL),(27,'theme-ripple-blog_page_id','2',NULL,NULL),(28,'theme-ripple-primary_color','#AF0F26',NULL,NULL),(29,'theme-ripple-primary_font','Roboto',NULL,NULL),(30,'theme-ripple-social_links','[[{\"key\":\"name\",\"value\":\"Facebook\"},{\"key\":\"icon\",\"value\":\"ti ti-brand-facebook\"},{\"key\":\"url\",\"value\":\"https:\\/\\/www.facebook.com\"}],[{\"key\":\"name\",\"value\":\"X (Twitter)\"},{\"key\":\"icon\",\"value\":\"ti ti-brand-x\"},{\"key\":\"url\",\"value\":\"https:\\/\\/x.com\"}],[{\"key\":\"name\",\"value\":\"YouTube\"},{\"key\":\"icon\",\"value\":\"ti ti-brand-youtube\"},{\"key\":\"url\",\"value\":\"https:\\/\\/www.youtube.com\"}],[{\"key\":\"name\",\"value\":\"Instagram\"},{\"key\":\"icon\",\"value\":\"ti ti-brand-linkedin\"},{\"key\":\"url\",\"value\":\"https:\\/\\/www.linkedin.com\"}]]',NULL,NULL),(31,'theme-ripple-lazy_load_images','1',NULL,NULL),(32,'theme-ripple-lazy_load_placeholder_image','general/preloader.gif',NULL,NULL);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs`
--

DROP TABLE IF EXISTS `slugs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned NOT NULL,
  `reference_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `slugs_reference_id_index` (`reference_id`),
  KEY `slugs_key_index` (`key`),
  KEY `slugs_prefix_index` (`prefix`),
  KEY `slugs_reference_index` (`reference_id`,`reference_type`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs`
--

LOCK TABLES `slugs` WRITE;
/*!40000 ALTER TABLE `slugs` DISABLE KEYS */;
INSERT INTO `slugs` VALUES (1,'homepage',1,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(2,'blog',2,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(3,'contact',3,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(4,'cookie-policy',4,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(5,'galleries',5,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(6,'about-us',6,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(7,'privacy-policy',7,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(8,'terms-of-service',8,'Botble\\Page\\Models\\Page','','2025-07-27 22:22:53','2025-07-27 22:22:53'),(9,'artificial-intelligence',1,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(10,'cybersecurity',2,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(11,'blockchain-technology',3,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(12,'5g-and-connectivity',4,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(13,'augmented-reality-ar',5,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(14,'green-technology',6,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(15,'quantum-computing',7,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:54','2025-07-27 22:22:54'),(16,'edge-computing',8,'Botble\\Blog\\Models\\Category','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(17,'ai',1,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(18,'machine-learning',2,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(19,'neural-networks',3,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(20,'cybersecurity',4,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(21,'blockchain',5,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(22,'cryptocurrency',6,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(23,'iot',7,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(24,'arvr',8,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(25,'quantum-computing',9,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(26,'autonomous-vehicles',10,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(27,'space-tech',11,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(28,'robotics',12,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(29,'cloud-computing',13,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(30,'big-data',14,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(31,'devops',15,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(32,'mobile-tech',16,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(33,'5g',17,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(34,'biotechnology',18,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(35,'clean-energy',19,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(36,'smart-cities',20,'Botble\\Blog\\Models\\Tag','tag','2025-07-27 22:22:55','2025-07-27 22:22:55'),(37,'the-rise-of-quantum-computing-ibm-unveils-1000-qubit-processor',1,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(38,'apple-vision-pro-2-the-future-of-spatial-computing-has-arrived',2,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(39,'chatgpt-5-released-new-ai-model-shows-human-level-reasoning',3,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(40,'teslas-full-self-driving-finally-approved-for-highway-use-in-california',4,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(41,'major-cybersecurity-breach-500-million-records-exposed-in-cloud-storage-misconfiguration',5,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(42,'microsoft-introduces-ai-powered-code-review-40-reduction-in-production-bugs',6,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(43,'boston-dynamics-robots-now-working-in-amazon-warehouses',7,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(44,'metas-new-vr-gloves-let-you-feel-virtual-objects',8,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(45,'neuralink-begins-human-trials-first-patient-controls-computer-with-thoughts',9,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(46,'googles-project-starline-3d-video-calls-without-headsets',10,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(47,'nvidia-h200-gpu-breaks-ai-training-records',11,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(48,'ethereum-30-launches-100000-transactions-per-second-achieved',12,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(49,'spacex-starship-successfully-lands-on-moon-with-nasa-astronauts',13,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(50,'amazons-drone-delivery-expands-to-100-cities-across-the-us',14,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(51,'revolutionary-cancer-treatment-ai-discovers-personalized-drug-combinations',15,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(52,'samsungs-transparent-oled-displays-transform-retail-shopping',16,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(53,'waymo-robotaxis-now-operating-in-25-major-cities',17,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(54,'solar-paint-achieves-30-efficiency-every-building-can-generate-power',18,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(55,'blue-origins-space-hotel-welcomes-first-tourists',19,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(56,'ai-teachers-in-south-korea-personalized-education-for-every-student',20,'Botble\\Blog\\Models\\Post','','2025-07-27 22:22:55','2025-07-27 22:22:55'),(57,'tech-conference-2024',1,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(58,'product-launch-event',2,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(59,'team-building-retreat',3,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(60,'innovation-summit',4,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(61,'developer-meetup',5,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(62,'ai-workshop-series',6,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(63,'startup-showcase',7,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(64,'company-anniversary',8,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(65,'hackathon-weekend',9,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(66,'industry-awards-night',10,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(67,'new-office-opening',11,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(68,'community-outreach',12,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(69,'tech-talks-series',13,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(70,'partnership-celebration',14,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55'),(71,'year-in-review',15,'Botble\\Gallery\\Models\\Gallery','galleries','2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `slugs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slugs_translations`
--

DROP TABLE IF EXISTS `slugs_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slugs_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slugs_id` bigint unsigned NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prefix` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`lang_code`,`slugs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slugs_translations`
--

LOCK TABLES `slugs_translations` WRITE;
/*!40000 ALTER TABLE `slugs_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `slugs_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_logins`
--

DROP TABLE IF EXISTS `social_logins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_logins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `provider` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` text COLLATE utf8mb4_unicode_ci,
  `refresh_token` text COLLATE utf8mb4_unicode_ci,
  `token_expires_at` timestamp NULL DEFAULT NULL,
  `provider_data` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `social_logins_provider_provider_id_unique` (`provider`,`provider_id`),
  KEY `social_logins_user_type_user_id_index` (`user_type`,`user_id`),
  KEY `social_logins_user_id_user_type_index` (`user_id`,`user_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_logins`
--

LOCK TABLES `social_logins` WRITE;
/*!40000 ALTER TABLE `social_logins` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_logins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` bigint unsigned DEFAULT NULL,
  `author_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'AI',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(2,'Machine Learning',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(3,'Neural Networks',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(4,'Cybersecurity',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(5,'Blockchain',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(6,'Cryptocurrency',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(7,'IoT',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(8,'AR/VR',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(9,'Quantum Computing',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(10,'Autonomous Vehicles',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(11,'Space Tech',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(12,'Robotics',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(13,'Cloud Computing',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(14,'Big Data',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(15,'DevOps',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(16,'Mobile Tech',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(17,'5G',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(18,'Biotechnology',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(19,'Clean Energy',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55'),(20,'Smart Cities',1,'Botble\\ACL\\Models\\User',NULL,'published','2025-07-27 22:22:55','2025-07-27 22:22:55');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags_translations`
--

DROP TABLE IF EXISTS `tags_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags_translations` (
  `lang_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(400) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`lang_code`,`tags_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags_translations`
--

LOCK TABLES `tags_translations` WRITE;
/*!40000 ALTER TABLE `tags_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tags_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_meta`
--

DROP TABLE IF EXISTS `user_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_meta` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_meta_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_meta`
--

LOCK TABLES `user_meta` WRITE;
/*!40000 ALTER TABLE `user_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_settings`
--

DROP TABLE IF EXISTS `user_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_settings_user_type_user_id_key_unique` (`user_type`,`user_id`,`key`),
  KEY `user_settings_user_type_user_id_index` (`user_type`,`user_id`),
  KEY `user_settings_key_index` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_settings`
--

LOCK TABLES `user_settings` WRITE;
/*!40000 ALTER TABLE `user_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_id` bigint unsigned DEFAULT NULL,
  `super_user` tinyint(1) NOT NULL DEFAULT '0',
  `manage_supers` tinyint(1) NOT NULL DEFAULT '0',
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'mitchell.sophia@yundt.biz',NULL,NULL,'$2y$12$./AaJiIdKnQWkpuRgZhnQeqQsFl1EyY3i6w05pF6o4e0rEvPriKH6',NULL,'2025-07-27 22:22:53','2025-07-27 22:22:53','Domenico','Mohr','admin',1,1,1,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `widgets`
--

DROP TABLE IF EXISTS `widgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `widgets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `widget_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sidebar_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` tinyint unsigned NOT NULL DEFAULT '0',
  `data` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `widgets`
--

LOCK TABLES `widgets` WRITE;
/*!40000 ALTER TABLE `widgets` DISABLE KEYS */;
INSERT INTO `widgets` VALUES (1,'RecentPostsWidget','footer_sidebar','ripple',0,'{\"id\":\"RecentPostsWidget\",\"name\":\"Recent Posts\",\"number_display\":5}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(2,'RecentPostsWidget','top_sidebar','ripple',0,'{\"id\":\"RecentPostsWidget\",\"name\":\"Recent Posts\",\"number_display\":5}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(3,'TagsWidget','primary_sidebar','ripple',0,'{\"id\":\"TagsWidget\",\"name\":\"Tags\",\"number_display\":5}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(4,'BlogCategoriesWidget','primary_sidebar','ripple',1,'{\"id\":\"BlogCategoriesWidget\",\"name\":\"Categories\",\"display_posts_count\":\"yes\"}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(5,'CustomMenuWidget','primary_sidebar','ripple',2,'{\"id\":\"CustomMenuWidget\",\"name\":\"Social\",\"menu_id\":\"social\"}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(6,'Botble\\Widget\\Widgets\\CoreSimpleMenu','footer_sidebar','ripple',1,'{\"id\":\"Botble\\\\Widget\\\\Widgets\\\\CoreSimpleMenu\",\"name\":\"Favorite Websites\",\"items\":[[{\"key\":\"label\",\"value\":\"Speckyboy Magazine\"},{\"key\":\"url\",\"value\":\"https:\\/\\/speckyboy.com\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}],[{\"key\":\"label\",\"value\":\"Tympanus-Codrops\"},{\"key\":\"url\",\"value\":\"https:\\/\\/tympanus.com\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}],[{\"key\":\"label\",\"value\":\"Botble Blog\"},{\"key\":\"url\",\"value\":\"https:\\/\\/botble.com\\/blog\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}],[{\"key\":\"label\",\"value\":\"Laravel Vietnam\"},{\"key\":\"url\",\"value\":\"https:\\/\\/blog.laravelvietnam.org\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}],[{\"key\":\"label\",\"value\":\"CreativeBlog\"},{\"key\":\"url\",\"value\":\"https:\\/\\/www.creativebloq.com\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}],[{\"key\":\"label\",\"value\":\"Archi Elite JSC\"},{\"key\":\"url\",\"value\":\"https:\\/\\/archielite.com\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"1\"}]]}','2025-07-27 22:23:00','2025-07-27 22:23:00'),(7,'Botble\\Widget\\Widgets\\CoreSimpleMenu','footer_sidebar','ripple',2,'{\"id\":\"Botble\\\\Widget\\\\Widgets\\\\CoreSimpleMenu\",\"name\":\"My Links\",\"items\":[[{\"key\":\"label\",\"value\":\"Home Page\"},{\"key\":\"url\",\"value\":\"\\/\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"0\"}],[{\"key\":\"label\",\"value\":\"Contact\"},{\"key\":\"url\",\"value\":\"\\/contact\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"0\"}],[{\"key\":\"label\",\"value\":\"Green Technology\"},{\"key\":\"url\",\"value\":\"\\/green-technology\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"0\"}],[{\"key\":\"label\",\"value\":\"Augmented Reality (AR) \"},{\"key\":\"url\",\"value\":\"\\/augmented-reality-ar\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"0\"}],[{\"key\":\"label\",\"value\":\"Galleries\"},{\"key\":\"url\",\"value\":\"\\/galleries\"},{\"key\":\"attributes\",\"value\":\"\"},{\"key\":\"is_open_new_tab\",\"value\":\"0\"}]]}','2025-07-27 22:23:00','2025-07-27 22:23:00');
/*!40000 ALTER TABLE `widgets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-28 12:23:03

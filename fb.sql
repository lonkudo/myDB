/*
 Navicat Premium Data Transfer

 Source Server         : 本地
 Source Server Type    : MySQL
 Source Server Version : 80040
 Source Host           : localhost:3306
 Source Schema         : fb

 Target Server Type    : MySQL
 Target Server Version : 80040
 File Encoding         : 65001

 Date: 12/05/2026 17:02:05
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_group_permissions_group_id_permission_id_0cd325b0_uniq`(`group_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_permission_content_type_id_codename_01ab375a_uniq`(`content_type_id` ASC, `codename` ASC) USING BTREE,
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 80 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES (1, 'Can add permission', 1, 'add_permission');
INSERT INTO `auth_permission` VALUES (2, 'Can change permission', 1, 'change_permission');
INSERT INTO `auth_permission` VALUES (3, 'Can delete permission', 1, 'delete_permission');
INSERT INTO `auth_permission` VALUES (4, 'Can view permission', 1, 'view_permission');
INSERT INTO `auth_permission` VALUES (5, 'Can add group', 2, 'add_group');
INSERT INTO `auth_permission` VALUES (6, 'Can change group', 2, 'change_group');
INSERT INTO `auth_permission` VALUES (7, 'Can delete group', 2, 'delete_group');
INSERT INTO `auth_permission` VALUES (8, 'Can view group', 2, 'view_group');
INSERT INTO `auth_permission` VALUES (9, 'Can add user', 3, 'add_user');
INSERT INTO `auth_permission` VALUES (10, 'Can change user', 3, 'change_user');
INSERT INTO `auth_permission` VALUES (11, 'Can delete user', 3, 'delete_user');
INSERT INTO `auth_permission` VALUES (12, 'Can view user', 3, 'view_user');
INSERT INTO `auth_permission` VALUES (13, 'Can add content type', 4, 'add_contenttype');
INSERT INTO `auth_permission` VALUES (14, 'Can change content type', 4, 'change_contenttype');
INSERT INTO `auth_permission` VALUES (15, 'Can delete content type', 4, 'delete_contenttype');
INSERT INTO `auth_permission` VALUES (16, 'Can view content type', 4, 'view_contenttype');
INSERT INTO `auth_permission` VALUES (17, 'Can add session', 5, 'add_session');
INSERT INTO `auth_permission` VALUES (18, 'Can change session', 5, 'change_session');
INSERT INTO `auth_permission` VALUES (19, 'Can delete session', 5, 'delete_session');
INSERT INTO `auth_permission` VALUES (20, 'Can view session', 5, 'view_session');
INSERT INTO `auth_permission` VALUES (21, 'Can add Token', 6, 'add_token');
INSERT INTO `auth_permission` VALUES (22, 'Can change Token', 6, 'change_token');
INSERT INTO `auth_permission` VALUES (23, 'Can delete Token', 6, 'delete_token');
INSERT INTO `auth_permission` VALUES (24, 'Can view Token', 6, 'view_token');
INSERT INTO `auth_permission` VALUES (25, 'Can add Token', 7, 'add_tokenproxy');
INSERT INTO `auth_permission` VALUES (26, 'Can change Token', 7, 'change_tokenproxy');
INSERT INTO `auth_permission` VALUES (27, 'Can delete Token', 7, 'delete_tokenproxy');
INSERT INTO `auth_permission` VALUES (28, 'Can view Token', 7, 'view_tokenproxy');
INSERT INTO `auth_permission` VALUES (29, 'Can add account', 8, 'add_account');
INSERT INTO `auth_permission` VALUES (30, 'Can change account', 8, 'change_account');
INSERT INTO `auth_permission` VALUES (31, 'Can delete account', 8, 'delete_account');
INSERT INTO `auth_permission` VALUES (32, 'Can view account', 8, 'view_account');
INSERT INTO `auth_permission` VALUES (33, 'Can add transaction', 9, 'add_transaction');
INSERT INTO `auth_permission` VALUES (34, 'Can change transaction', 9, 'change_transaction');
INSERT INTO `auth_permission` VALUES (35, 'Can delete transaction', 9, 'delete_transaction');
INSERT INTO `auth_permission` VALUES (36, 'Can view transaction', 9, 'view_transaction');
INSERT INTO `auth_permission` VALUES (37, 'Can add spent', 10, 'add_spent');
INSERT INTO `auth_permission` VALUES (38, 'Can change spent', 10, 'change_spent');
INSERT INTO `auth_permission` VALUES (39, 'Can delete spent', 10, 'delete_spent');
INSERT INTO `auth_permission` VALUES (40, 'Can view spent', 10, 'view_spent');
INSERT INTO `auth_permission` VALUES (41, 'Can add ad account', 11, 'add_adaccount');
INSERT INTO `auth_permission` VALUES (42, 'Can change ad account', 11, 'change_adaccount');
INSERT INTO `auth_permission` VALUES (43, 'Can delete ad account', 11, 'delete_adaccount');
INSERT INTO `auth_permission` VALUES (44, 'Can view ad account', 11, 'view_adaccount');
INSERT INTO `auth_permission` VALUES (45, 'Can add link', 12, 'add_link');
INSERT INTO `auth_permission` VALUES (46, 'Can change link', 12, 'change_link');
INSERT INTO `auth_permission` VALUES (47, 'Can delete link', 12, 'delete_link');
INSERT INTO `auth_permission` VALUES (48, 'Can view link', 12, 'view_link');
INSERT INTO `auth_permission` VALUES (49, 'Can add link picture', 13, 'add_linkpicture');
INSERT INTO `auth_permission` VALUES (50, 'Can change link picture', 13, 'change_linkpicture');
INSERT INTO `auth_permission` VALUES (51, 'Can delete link picture', 13, 'delete_linkpicture');
INSERT INTO `auth_permission` VALUES (52, 'Can view link picture', 13, 'view_linkpicture');
INSERT INTO `auth_permission` VALUES (53, 'Can add trace data', 14, 'add_tracedata');
INSERT INTO `auth_permission` VALUES (54, 'Can change trace data', 14, 'change_tracedata');
INSERT INTO `auth_permission` VALUES (55, 'Can delete trace data', 14, 'delete_tracedata');
INSERT INTO `auth_permission` VALUES (56, 'Can view trace data', 14, 'view_tracedata');
INSERT INTO `auth_permission` VALUES (57, 'Can add account', 15, 'add_account');
INSERT INTO `auth_permission` VALUES (58, 'Can change account', 15, 'change_account');
INSERT INTO `auth_permission` VALUES (59, 'Can delete account', 15, 'delete_account');
INSERT INTO `auth_permission` VALUES (60, 'Can view account', 15, 'view_account');
INSERT INTO `auth_permission` VALUES (61, 'Can add spent', 16, 'add_spent');
INSERT INTO `auth_permission` VALUES (62, 'Can change spent', 16, 'change_spent');
INSERT INTO `auth_permission` VALUES (63, 'Can delete spent', 16, 'delete_spent');
INSERT INTO `auth_permission` VALUES (64, 'Can view spent', 16, 'view_spent');
INSERT INTO `auth_permission` VALUES (65, 'Can add transaction', 17, 'add_transaction');
INSERT INTO `auth_permission` VALUES (66, 'Can change transaction', 17, 'change_transaction');
INSERT INTO `auth_permission` VALUES (67, 'Can delete transaction', 17, 'delete_transaction');
INSERT INTO `auth_permission` VALUES (68, 'Can view transaction', 17, 'view_transaction');
INSERT INTO `auth_permission` VALUES (69, 'Can add files', 18, 'add_files');
INSERT INTO `auth_permission` VALUES (70, 'Can change files', 18, 'change_files');
INSERT INTO `auth_permission` VALUES (71, 'Can delete files', 18, 'delete_files');
INSERT INTO `auth_permission` VALUES (72, 'Can view files', 18, 'view_files');
INSERT INTO `auth_permission` VALUES (73, 'Can add phone', 19, 'add_phone');
INSERT INTO `auth_permission` VALUES (74, 'Can change phone', 19, 'change_phone');
INSERT INTO `auth_permission` VALUES (75, 'Can delete phone', 19, 'delete_phone');
INSERT INTO `auth_permission` VALUES (76, 'Can view phone', 19, 'view_phone');
INSERT INTO `auth_permission` VALUES (77, 'Can add record', 20, 'add_record');
INSERT INTO `auth_permission` VALUES (78, 'Can change record', 20, 'change_record');
INSERT INTO `auth_permission` VALUES (79, 'Can delete record', 20, 'delete_record');
INSERT INTO `auth_permission` VALUES (80, 'Can view record', 20, 'view_record');

-- ----------------------------
-- Table structure for auth_user
-- ----------------------------
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) NULL DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_user
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_groups_user_id_group_id_94350c0c_uniq`(`user_id` ASC, `group_id` ASC) USING BTREE,
  INDEX `auth_user_groups_group_id_97559544_fk_auth_group_id`(`group_id` ASC) USING BTREE,
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for auth_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq`(`user_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for authtoken_token
-- ----------------------------
DROP TABLE IF EXISTS `authtoken_token`;
CREATE TABLE `authtoken_token`  (
  `key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `authtoken_token_user_id_35299eff_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of authtoken_token
-- ----------------------------

-- ----------------------------
-- Table structure for data_files
-- ----------------------------
DROP TABLE IF EXISTS `data_files`;
CREATE TABLE `data_files`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of data_files
-- ----------------------------

-- ----------------------------
-- Table structure for data_phone
-- ----------------------------
DROP TABLE IF EXISTS `data_phone`;
CREATE TABLE `data_phone`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `country` int NOT NULL,
  `number` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gen_date` date NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `data_phone_number_bab02801_uniq`(`number` ASC) USING BTREE,
  INDEX `data_phone_country_a01b413b`(`country` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of data_phone
-- ----------------------------

-- ----------------------------
-- Table structure for data_record
-- ----------------------------
DROP TABLE IF EXISTS `data_record`;
CREATE TABLE `data_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sent_at` datetime(6) NOT NULL,
  `client_id` bigint NOT NULL,
  `phone_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `data_record_client_id_b0bfa473_fk_sms_transaction_account_id`(`client_id` ASC) USING BTREE,
  INDEX `data_record_phone_id_b92f6103_fk_data_phone_id`(`phone_id` ASC) USING BTREE,
  CONSTRAINT `data_record_client_id_b0bfa473_fk_sms_transaction_account_id` FOREIGN KEY (`client_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `data_record_phone_id_b92f6103_fk_data_phone_id` FOREIGN KEY (`phone_id`) REFERENCES `data_phone` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of data_record
-- ----------------------------

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `django_content_type_app_label_model_76bd3d3b_uniq`(`app_label` ASC, `model` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES (2, 'auth', 'group');
INSERT INTO `django_content_type` VALUES (1, 'auth', 'permission');
INSERT INTO `django_content_type` VALUES (3, 'auth', 'user');
INSERT INTO `django_content_type` VALUES (6, 'authtoken', 'token');
INSERT INTO `django_content_type` VALUES (7, 'authtoken', 'tokenproxy');
INSERT INTO `django_content_type` VALUES (4, 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES (18, 'data', 'files');
INSERT INTO `django_content_type` VALUES (19, 'data', 'phone');
INSERT INTO `django_content_type` VALUES (20, 'data', 'record');
INSERT INTO `django_content_type` VALUES (11, 'facebook', 'adaccount');
INSERT INTO `django_content_type` VALUES (5, 'sessions', 'session');
INSERT INTO `django_content_type` VALUES (12, 'sms', 'link');
INSERT INTO `django_content_type` VALUES (13, 'sms', 'linkpicture');
INSERT INTO `django_content_type` VALUES (14, 'sms', 'tracedata');
INSERT INTO `django_content_type` VALUES (15, 'sms_transaction', 'account');
INSERT INTO `django_content_type` VALUES (16, 'sms_transaction', 'spent');
INSERT INTO `django_content_type` VALUES (17, 'sms_transaction', 'transaction');
INSERT INTO `django_content_type` VALUES (8, 'transaction', 'account');
INSERT INTO `django_content_type` VALUES (10, 'transaction', 'spent');
INSERT INTO `django_content_type` VALUES (9, 'transaction', 'transaction');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 68 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES (1, 'contenttypes', '0001_initial', '2025-08-02 11:57:21.470786');
INSERT INTO `django_migrations` VALUES (2, 'contenttypes', '0002_remove_content_type_name', '2025-08-02 11:57:21.509747');
INSERT INTO `django_migrations` VALUES (3, 'auth', '0001_initial', '2025-08-02 11:57:21.811022');
INSERT INTO `django_migrations` VALUES (4, 'auth', '0002_alter_permission_name_max_length', '2025-08-02 11:57:21.843536');
INSERT INTO `django_migrations` VALUES (5, 'auth', '0003_alter_user_email_max_length', '2025-08-02 11:57:21.857687');
INSERT INTO `django_migrations` VALUES (6, 'auth', '0004_alter_user_username_opts', '2025-08-02 11:57:21.861204');
INSERT INTO `django_migrations` VALUES (7, 'auth', '0005_alter_user_last_login_null', '2025-08-02 11:57:21.887470');
INSERT INTO `django_migrations` VALUES (8, 'auth', '0006_require_contenttypes_0002', '2025-08-02 11:57:21.889472');
INSERT INTO `django_migrations` VALUES (9, 'auth', '0007_alter_validators_add_error_messages', '2025-08-02 11:57:21.892469');
INSERT INTO `django_migrations` VALUES (10, 'auth', '0008_alter_user_username_max_length', '2025-08-02 11:57:21.927512');
INSERT INTO `django_migrations` VALUES (11, 'auth', '0009_alter_user_last_name_max_length', '2025-08-02 11:57:21.963193');
INSERT INTO `django_migrations` VALUES (12, 'auth', '0010_alter_group_name_max_length', '2025-08-02 11:57:21.977698');
INSERT INTO `django_migrations` VALUES (13, 'auth', '0011_update_proxy_permissions', '2025-08-02 11:57:21.981698');
INSERT INTO `django_migrations` VALUES (14, 'auth', '0012_alter_user_first_name_max_length', '2025-08-02 11:57:22.021140');
INSERT INTO `django_migrations` VALUES (15, 'authtoken', '0001_initial', '2025-08-02 11:57:22.066788');
INSERT INTO `django_migrations` VALUES (16, 'authtoken', '0002_auto_20160226_1747', '2025-08-02 11:57:22.078564');
INSERT INTO `django_migrations` VALUES (17, 'authtoken', '0003_tokenproxy', '2025-08-02 11:57:22.080561');
INSERT INTO `django_migrations` VALUES (18, 'authtoken', '0004_alter_tokenproxy_options', '2025-08-02 11:57:22.083603');
INSERT INTO `django_migrations` VALUES (19, 'sms_transaction', '0001_initial', '2025-08-02 11:57:22.194337');
INSERT INTO `django_migrations` VALUES (20, 'sms_transaction', '0002_alter_account_account_type_alter_spent_spent_type', '2025-08-02 11:57:22.198856');
INSERT INTO `django_migrations` VALUES (21, 'sms_transaction', '0003_account_country', '2025-08-02 11:57:22.218421');
INSERT INTO `django_migrations` VALUES (22, 'data', '0001_initial', '2025-08-02 11:57:22.324008');
INSERT INTO `django_migrations` VALUES (23, 'data', '0002_remove_files_name', '2025-08-02 11:57:22.331807');
INSERT INTO `django_migrations` VALUES (24, 'data', '0003_alter_phone_country_alter_phone_number', '2025-08-02 11:57:22.353143');
INSERT INTO `django_migrations` VALUES (25, 'data', '0004_alter_phone_unique_together_alter_phone_country_and_more', '2025-08-02 11:57:22.401137');
INSERT INTO `django_migrations` VALUES (26, 'facebook', '0001_initial', '2025-08-02 11:57:22.413039');
INSERT INTO `django_migrations` VALUES (27, 'facebook', '0002_alter_adaccount_allocation_info_and_more', '2025-08-02 11:57:22.486575');
INSERT INTO `django_migrations` VALUES (28, 'sessions', '0001_initial', '2025-08-02 11:57:22.502889');
INSERT INTO `django_migrations` VALUES (29, 'sms', '0001_initial', '2025-08-02 11:57:22.619320');
INSERT INTO `django_migrations` VALUES (30, 'sms', '0002_alter_link_amount', '2025-08-02 11:57:22.663174');
INSERT INTO `django_migrations` VALUES (31, 'sms', '0003_link_memo', '2025-08-02 11:57:22.679221');
INSERT INTO `django_migrations` VALUES (32, 'sms', '0004_tracedata_timestamp', '2025-08-02 11:57:22.705605');
INSERT INTO `django_migrations` VALUES (33, 'sms', '0005_alter_tracedata_timestamp', '2025-08-02 11:57:22.732788');
INSERT INTO `django_migrations` VALUES (34, 'sms', '0006_alter_linkpicture_link_alter_tracedata_link_and_more', '2025-08-02 11:57:22.766031');
INSERT INTO `django_migrations` VALUES (35, 'sms', '0007_remove_linkpicture_name', '2025-08-02 11:57:22.775587');
INSERT INTO `django_migrations` VALUES (36, 'sms', '0008_link_deposit', '2025-08-02 11:57:22.800773');
INSERT INTO `django_migrations` VALUES (37, 'sms', '0009_alter_link_memo', '2025-08-02 11:57:22.805766');
INSERT INTO `django_migrations` VALUES (38, 'sms', '0010_alter_linkpicture_upload', '2025-08-02 11:57:22.808817');
INSERT INTO `django_migrations` VALUES (39, 'sms', '0011_link_channel', '2025-08-02 11:57:22.845863');
INSERT INTO `django_migrations` VALUES (40, 'sms', '0012_remove_link_channel', '2025-08-02 11:57:22.885869');
INSERT INTO `django_migrations` VALUES (41, 'sms', '0013_link_channel', '2025-08-02 11:57:22.919487');
INSERT INTO `django_migrations` VALUES (42, 'sms', '0014_alter_link_client', '2025-08-02 11:57:22.924308');
INSERT INTO `django_migrations` VALUES (43, 'transaction', '0001_initial', '2025-08-02 11:57:23.004861');
INSERT INTO `django_migrations` VALUES (44, 'transaction', '0002_rename_fee_account_currentfee', '2025-08-02 11:57:23.016909');
INSERT INTO `django_migrations` VALUES (45, 'transaction', '0003_rename_amout_transaction_amount_alter_account_memo_and_more', '2025-08-02 11:57:23.079037');
INSERT INTO `django_migrations` VALUES (46, 'transaction', '0004_account_isspecial', '2025-08-02 11:57:23.093576');
INSERT INTO `django_migrations` VALUES (47, 'transaction', '0005_alter_account_isspecial', '2025-08-02 11:57:23.122796');
INSERT INTO `django_migrations` VALUES (48, 'transaction', '0006_account_display', '2025-08-02 11:57:23.141345');
INSERT INTO `django_migrations` VALUES (49, 'transaction', '0007_alter_transaction_amount_alter_transaction_fee', '2025-08-02 11:57:23.195386');
INSERT INTO `django_migrations` VALUES (50, 'transaction', '0008_account_memo2', '2025-08-02 11:57:23.208941');
INSERT INTO `django_migrations` VALUES (51, 'transaction', '0009_remove_account_openfee', '2025-08-02 11:57:23.221534');
INSERT INTO `django_migrations` VALUES (52, 'transaction', '0010_account_address', '2025-08-02 11:57:23.239349');
INSERT INTO `django_migrations` VALUES (53, 'transaction', '0011_alter_account_display_alter_account_isspecial', '2025-08-02 11:57:23.293701');
INSERT INTO `django_migrations` VALUES (54, 'transaction', '0012_alter_account_address', '2025-08-02 11:57:23.296857');
INSERT INTO `django_migrations` VALUES (55, 'transaction', '0013_remove_account_balance_account_charge_amount_and_more', '2025-08-02 11:57:23.372738');
INSERT INTO `django_migrations` VALUES (56, 'transaction', '0014_alter_account_charge_amount_and_more', '2025-08-02 11:57:23.469631');
INSERT INTO `django_migrations` VALUES (57, 'transaction', '0015_alter_account_currentfee', '2025-08-02 11:57:23.494724');
INSERT INTO `django_migrations` VALUES (58, 'transaction', '0016_alter_transaction_transaction_type', '2025-08-02 11:57:23.498240');
INSERT INTO `django_migrations` VALUES (59, 'transaction', '0017_remove_account_charge_amount_and_more', '2025-08-02 11:57:23.584735');
INSERT INTO `django_migrations` VALUES (60, 'transaction', '0018_remove_transaction_amount_remove_transaction_fee', '2025-08-02 11:57:23.602879');
INSERT INTO `django_migrations` VALUES (61, 'transaction', '0019_alter_account_deposit_amount_and_more', '2025-08-02 11:57:23.666689');
INSERT INTO `django_migrations` VALUES (62, 'transaction', '0020_spent_timestamp', '2025-08-02 11:57:23.683319');
INSERT INTO `django_migrations` VALUES (63, 'transaction', '0021_transaction_transaction_type', '2025-08-02 11:57:23.697888');
INSERT INTO `django_migrations` VALUES (64, 'transaction', '0022_remove_transaction_transaction_type', '2025-08-02 11:57:23.709204');
INSERT INTO `django_migrations` VALUES (65, 'transaction', '0023_transaction_transaction_type', '2025-08-02 11:57:23.725487');
INSERT INTO `django_migrations` VALUES (66, 'transaction', '0024_remove_account_address_remove_account_isspecial_and_more', '2025-08-02 11:57:23.780044');
INSERT INTO `django_migrations` VALUES (67, 'transaction', '0025_alter_account_currentfee_alter_spent_spent_type', '2025-08-02 11:57:23.821749');
INSERT INTO `django_migrations` VALUES (68, 'transaction', '0026_alter_account_account_type', '2025-08-02 11:57:23.826792');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session`  (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  INDEX `django_session_expire_date_a5c62663`(`expire_date` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_session
-- ----------------------------

-- ----------------------------
-- Table structure for facebook_adaccount
-- ----------------------------
DROP TABLE IF EXISTS `facebook_adaccount`;
CREATE TABLE `facebook_adaccount`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status` int NOT NULL,
  `login_info` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nickname` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `allocation_info` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `card_info` varchar(52) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of facebook_adaccount
-- ----------------------------

-- ----------------------------
-- Table structure for sms_link
-- ----------------------------
DROP TABLE IF EXISTS `sms_link`;
CREATE TABLE `sms_link`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` int NOT NULL,
  `unit_price` double NOT NULL,
  `text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `links` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` bigint NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deposit` int NOT NULL,
  `channel_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sms_link_client_id_9d636b78_fk_sms_transaction_account_id`(`client_id` ASC) USING BTREE,
  INDEX `sms_link_channel_id_606ba042_fk_sms_transaction_account_id`(`channel_id` ASC) USING BTREE,
  CONSTRAINT `sms_link_channel_id_606ba042_fk_sms_transaction_account_id` FOREIGN KEY (`channel_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `sms_link_client_id_9d636b78_fk_sms_transaction_account_id` FOREIGN KEY (`client_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_link
-- ----------------------------

-- ----------------------------
-- Table structure for sms_linkpicture
-- ----------------------------
DROP TABLE IF EXISTS `sms_linkpicture`;
CREATE TABLE `sms_linkpicture`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `upload` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `link_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sms_linkpicture_link_id_2fa57125_fk_sms_link_id`(`link_id` ASC) USING BTREE,
  CONSTRAINT `sms_linkpicture_link_id_2fa57125_fk_sms_link_id` FOREIGN KEY (`link_id`) REFERENCES `sms_link` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_linkpicture
-- ----------------------------

-- ----------------------------
-- Table structure for sms_tracedata
-- ----------------------------
DROP TABLE IF EXISTS `sms_tracedata`;
CREATE TABLE `sms_tracedata`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `clicks_count` int NOT NULL,
  `register_count` int NOT NULL,
  `charge_count` int NOT NULL,
  `link_id` bigint NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sms_tracedata_link_id_4047931c_fk_sms_link_id`(`link_id` ASC) USING BTREE,
  CONSTRAINT `sms_tracedata_link_id_4047931c_fk_sms_link_id` FOREIGN KEY (`link_id`) REFERENCES `sms_link` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_tracedata
-- ----------------------------

-- ----------------------------
-- Table structure for sms_transaction_account
-- ----------------------------
DROP TABLE IF EXISTS `sms_transaction_account`;
CREATE TABLE `sms_transaction_account`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `real_amount` decimal(10, 2) NOT NULL,
  `deposit_amount` decimal(10, 2) NOT NULL,
  `currentFee` decimal(10, 3) NOT NULL,
  `account_type` int NOT NULL,
  `display` tinyint(1) NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `memo2` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `country` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_transaction_account
-- ----------------------------

-- ----------------------------
-- Table structure for sms_transaction_spent
-- ----------------------------
DROP TABLE IF EXISTS `sms_transaction_spent`;
CREATE TABLE `sms_transaction_spent`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `spent_amount` decimal(10, 2) NULL DEFAULT NULL,
  `spent_type` int NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `timestamp` datetime(6) NOT NULL,
  `account_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sms_transaction_spen_account_id_270b1c1c_fk_sms_trans`(`account_id` ASC) USING BTREE,
  CONSTRAINT `sms_transaction_spen_account_id_270b1c1c_fk_sms_trans` FOREIGN KEY (`account_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_transaction_spent
-- ----------------------------

-- ----------------------------
-- Table structure for sms_transaction_transaction
-- ----------------------------
DROP TABLE IF EXISTS `sms_transaction_transaction`;
CREATE TABLE `sms_transaction_transaction`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `real_amount` decimal(10, 2) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `transaction_type` int NOT NULL,
  `fromAccount_id` bigint NOT NULL,
  `toAccount_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sms_transaction_tran_fromAccount_id_c6c55782_fk_sms_trans`(`fromAccount_id` ASC) USING BTREE,
  INDEX `sms_transaction_tran_toAccount_id_b2115122_fk_sms_trans`(`toAccount_id` ASC) USING BTREE,
  CONSTRAINT `sms_transaction_tran_fromAccount_id_c6c55782_fk_sms_trans` FOREIGN KEY (`fromAccount_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `sms_transaction_tran_toAccount_id_b2115122_fk_sms_trans` FOREIGN KEY (`toAccount_id`) REFERENCES `sms_transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sms_transaction_transaction
-- ----------------------------

-- ----------------------------
-- Table structure for transaction_account
-- ----------------------------
DROP TABLE IF EXISTS `transaction_account`;
CREATE TABLE `transaction_account`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currentFee` decimal(10, 3) NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `display` tinyint(1) NOT NULL,
  `memo2` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `deposit_amount` decimal(10, 2) NOT NULL,
  `real_amount` decimal(10, 2) NOT NULL,
  `account_type` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_account
-- ----------------------------
INSERT INTO `transaction_account` VALUES (1, '鳄鱼', 0.000, '', 1, '', 0.00, 523891.21, 0);
INSERT INTO `transaction_account` VALUES (2, 'BIG', 0.040, '', 1, '', 202162.14, -202162.14, 2);
INSERT INTO `transaction_account` VALUES (3, 'ALL', 0.040, '', 1, '', 251009.07, -251009.07, 2);
INSERT INTO `transaction_account` VALUES (4, 'HAISEN', 0.030, '', 1, '', 0.00, 0.00, 2);
INSERT INTO `transaction_account` VALUES (5, 'MD', 0.040, '', 1, '', 0.00, 0.00, 2);
INSERT INTO `transaction_account` VALUES (6, 'TOFU', 0.030, '', 1, '', 0.00, 0.00, 2);
INSERT INTO `transaction_account` VALUES (7, 'yepay', 0.005, '', 1, '', 0.00, 0.00, 1);
INSERT INTO `transaction_account` VALUES (8, 'HYY', 0.040, '', 1, '', 70720.00, -70720.00, 2);

-- ----------------------------
-- Table structure for transaction_spent
-- ----------------------------
DROP TABLE IF EXISTS `transaction_spent`;
CREATE TABLE `transaction_spent`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `spent_amount` decimal(10, 2) NULL DEFAULT NULL,
  `spent_type` int NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `account_id` bigint NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `transaction_spent_account_id_06530dbd_fk_transaction_account_id`(`account_id` ASC) USING BTREE,
  CONSTRAINT `transaction_spent_account_id_06530dbd_fk_transaction_account_id` FOREIGN KEY (`account_id`) REFERENCES `transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_spent
-- ----------------------------

-- ----------------------------
-- Table structure for transaction_transaction
-- ----------------------------
DROP TABLE IF EXISTS `transaction_transaction`;
CREATE TABLE `transaction_transaction`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `real_amount` decimal(10, 2) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `memo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `fromAccount_id` bigint NOT NULL,
  `toAccount_id` bigint NOT NULL,
  `transaction_type` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `transaction_transact_fromAccount_id_e1627cee_fk_transacti`(`fromAccount_id` ASC) USING BTREE,
  INDEX `transaction_transact_toAccount_id_720018a4_fk_transacti`(`toAccount_id` ASC) USING BTREE,
  CONSTRAINT `transaction_transact_fromAccount_id_e1627cee_fk_transacti` FOREIGN KEY (`fromAccount_id`) REFERENCES `transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `transaction_transact_toAccount_id_720018a4_fk_transacti` FOREIGN KEY (`toAccount_id`) REFERENCES `transaction_account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 169 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transaction_transaction
-- ----------------------------
INSERT INTO `transaction_transaction` VALUES (1, 2080.00, '2025-08-03 09:12:12.547616', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (2, 3120.00, '2025-08-03 09:12:29.104748', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (3, 2080.00, '2025-08-03 09:12:37.451199', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (4, 6760.00, '2025-08-03 09:13:00.430021', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (5, 6240.00, '2025-08-03 09:13:06.957608', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (6, 6240.00, '2025-08-03 09:13:23.637419', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (7, 15600.00, '2025-08-03 09:13:32.081617', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (8, 2080.00, '2025-08-03 09:13:45.876890', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (9, 21840.00, '2025-08-03 09:13:56.883378', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (10, 40560.00, '2025-08-03 09:14:04.525516', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (11, 46800.00, '2025-08-03 09:14:16.886559', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (12, 2080.00, '2025-08-03 09:14:22.317568', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (13, 7280.00, '2025-08-03 09:15:19.562431', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (14, 14560.00, '2025-08-03 09:15:30.340197', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (15, 4160.00, '2025-08-03 09:16:18.769532', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (16, 4791.70, '2025-08-03 09:16:40.778466', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (17, 687.84, '2025-08-03 09:16:53.703530', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (18, 2080.00, '2025-08-03 09:16:59.810320', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (19, 6240.00, '2025-08-03 09:17:07.694360', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (20, 10400.00, '2025-08-03 09:17:15.068509', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (21, 6240.00, '2025-08-03 09:17:21.558955', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (22, 11459.01, '2025-08-03 09:17:29.412011', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (23, 6240.00, '2025-08-03 09:17:40.566203', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (24, 1040.00, '2025-08-03 09:17:45.997401', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (25, 8320.00, '2025-08-03 09:17:53.650259', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (26, 8320.00, '2025-08-03 09:18:00.970291', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (27, 3750.82, '2025-08-03 09:18:10.495520', '', 3, 1, 0);
INSERT INTO `transaction_transaction` VALUES (29, 40.30, '2025-08-03 09:27:31.976208', '', 1, 3, 1);
INSERT INTO `transaction_transaction` VALUES (82, 1040.00, '2025-08-03 10:37:13.244866', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (83, 1040.00, '2025-08-03 10:37:18.425270', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (84, 1040.00, '2025-08-03 10:37:24.485314', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (85, 520.00, '2025-08-03 10:37:58.557255', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (86, 2080.00, '2025-08-03 10:38:28.050061', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (87, 3120.00, '2025-08-03 10:38:33.183106', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (88, 2080.00, '2025-08-03 10:38:43.854368', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (89, 1040.00, '2025-08-03 10:38:51.454108', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (90, 5200.00, '2025-08-03 10:39:05.569553', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (91, 208.00, '2025-08-03 10:39:10.075154', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (92, 312.00, '2025-08-03 10:39:16.601126', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (93, 4160.00, '2025-08-03 10:39:27.707208', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (94, 7280.00, '2025-08-03 10:39:35.638010', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (95, 1040.00, '2025-08-03 10:39:42.872857', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (96, 520.00, '2025-08-03 10:39:47.659381', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (97, 208.00, '2025-08-03 10:39:51.612914', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (98, 416.00, '2025-08-03 10:39:58.510124', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (99, 1040.00, '2025-08-03 10:40:09.577076', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (100, 4160.00, '2025-08-03 10:40:18.199381', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (101, 1040.00, '2025-08-03 10:40:25.176006', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (102, 2080.00, '2025-08-03 10:40:35.847968', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (103, 3120.00, '2025-08-03 10:40:41.907206', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (104, 3120.00, '2025-08-03 10:40:44.104626', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (105, 5200.00, '2025-08-03 10:40:50.072692', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (106, 3120.00, '2025-08-03 10:40:58.003928', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (107, 3120.00, '2025-08-03 10:41:00.939929', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (108, 2080.00, '2025-08-03 10:41:36.482622', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (109, 5200.00, '2025-08-03 10:41:41.644348', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (110, 5200.00, '2025-08-03 10:41:47.566914', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (111, 3952.00, '2025-08-03 10:41:52.881424', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (112, 3286.67, '2025-08-03 10:42:08.575254', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (113, 2080.00, '2025-08-03 10:42:14.963799', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (114, 2080.00, '2025-08-03 10:42:20.889517', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (115, 4291.47, '2025-08-03 10:42:27.846857', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (116, 2080.00, '2025-08-03 10:42:34.228283', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (117, 208.00, '2025-08-03 10:42:40.090063', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (118, 7280.00, '2025-08-03 10:42:48.355239', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (119, 1040.00, '2025-08-03 10:42:53.256109', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (120, 17680.00, '2025-08-03 10:43:01.376027', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (121, 20800.00, '2025-08-03 10:43:08.215390', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (122, 4160.00, '2025-08-03 10:43:57.960706', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (123, 7280.00, '2025-08-03 10:44:04.403833', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (124, 4160.00, '2025-08-03 10:44:11.461811', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (125, 5200.00, '2025-08-03 10:44:18.198745', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (126, 4160.00, '2025-08-03 10:44:25.007838', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (127, 5200.00, '2025-08-03 10:44:30.370921', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (128, 5200.00, '2025-08-03 10:44:37.247153', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (129, 8320.00, '2025-08-03 10:44:45.924987', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (130, 8320.00, '2025-08-03 10:44:51.955772', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (131, 4160.00, '2025-08-03 10:44:58.287250', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (132, 10400.00, '2025-08-03 10:45:05.269088', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (133, 1040.00, '2025-08-03 12:51:50.433399', '', 2, 1, 0);
INSERT INTO `transaction_transaction` VALUES (136, 3120.00, '2025-08-31 03:12:12.543502', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (137, 2080.00, '2025-08-31 03:12:22.028698', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (138, 2080.00, '2025-08-31 03:12:27.907773', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (139, 2080.00, '2025-08-31 03:12:32.566214', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (140, 3120.00, '2025-08-31 03:12:37.258540', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (141, 3120.00, '2025-08-31 03:12:40.145690', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (142, 3120.00, '2025-08-31 03:12:43.433475', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (143, 2080.00, '2025-08-31 03:12:49.058479', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (144, 2080.00, '2025-08-31 03:12:52.069745', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (145, 2080.00, '2025-08-31 03:12:55.349527', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (146, 2080.00, '2025-08-31 03:12:58.715801', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (147, 2080.00, '2025-08-31 03:13:01.025955', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (148, 2080.00, '2025-08-31 03:13:03.673189', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (149, 2080.00, '2025-08-31 03:13:05.902740', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (150, 2080.00, '2025-08-31 03:13:08.450478', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (151, 1040.00, '2025-08-31 03:13:13.093192', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (152, 2080.00, '2025-08-31 03:13:16.523596', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (153, 3120.00, '2025-08-31 03:13:20.893522', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (154, 2080.00, '2025-08-31 03:13:25.401588', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (155, 2080.00, '2025-08-31 03:13:28.468629', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (156, 3120.00, '2025-08-31 03:13:34.090326', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (157, 2080.00, '2025-08-31 03:13:38.078389', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (158, 3120.00, '2025-08-31 03:13:42.486656', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (159, 3120.00, '2025-08-31 03:13:45.230887', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (160, 2080.00, '2025-08-31 03:13:49.229952', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (166, 2080.00, '2025-09-03 11:33:45.982240', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (167, 3120.00, '2025-09-03 11:33:49.909515', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (168, 3120.00, '2025-09-03 11:33:50.351678', '', 8, 1, 0);
INSERT INTO `transaction_transaction` VALUES (169, 3120.00, '2025-09-03 11:33:50.825621', '', 8, 1, 0);

SET FOREIGN_KEY_CHECKS = 1;

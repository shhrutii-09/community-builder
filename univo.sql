-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 03:39 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `univo`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add Category', 7, 'add_category'),
(26, 'Can change Category', 7, 'change_category'),
(27, 'Can delete Category', 7, 'delete_category'),
(28, 'Can view Category', 7, 'view_category'),
(29, 'Can add chat', 8, 'add_chat'),
(30, 'Can change chat', 8, 'change_chat'),
(31, 'Can delete chat', 8, 'delete_chat'),
(32, 'Can view chat', 8, 'view_chat'),
(33, 'Can add Community', 9, 'add_community'),
(34, 'Can change Community', 9, 'change_community'),
(35, 'Can delete Community', 9, 'delete_community'),
(36, 'Can view Community', 9, 'view_community'),
(37, 'Can add state', 10, 'add_state'),
(38, 'Can change state', 10, 'change_state'),
(39, 'Can delete state', 10, 'delete_state'),
(40, 'Can view state', 10, 'view_state'),
(41, 'Can add community message', 11, 'add_communitymessage'),
(42, 'Can change community message', 11, 'change_communitymessage'),
(43, 'Can delete community message', 11, 'delete_communitymessage'),
(44, 'Can view community message', 11, 'view_communitymessage'),
(45, 'Can add City', 12, 'add_city'),
(46, 'Can change City', 12, 'change_city'),
(47, 'Can delete City', 12, 'delete_city'),
(48, 'Can view City', 12, 'view_city'),
(49, 'Can add Sub Category', 13, 'add_subcategory'),
(50, 'Can change Sub Category', 13, 'change_subcategory'),
(51, 'Can delete Sub Category', 13, 'delete_subcategory'),
(52, 'Can view Sub Category', 13, 'view_subcategory'),
(53, 'Can add user', 14, 'add_user'),
(54, 'Can change user', 14, 'change_user'),
(55, 'Can delete user', 14, 'delete_user'),
(56, 'Can view user', 14, 'view_user'),
(57, 'Can add post', 15, 'add_post'),
(58, 'Can change post', 15, 'change_post'),
(59, 'Can delete post', 15, 'delete_post'),
(60, 'Can view post', 15, 'view_post'),
(61, 'Can add like', 16, 'add_like'),
(62, 'Can change like', 16, 'change_like'),
(63, 'Can delete like', 16, 'delete_like'),
(64, 'Can view like', 16, 'view_like'),
(65, 'Can add images', 17, 'add_images'),
(66, 'Can change images', 17, 'change_images'),
(67, 'Can delete images', 17, 'delete_images'),
(68, 'Can view images', 17, 'view_images'),
(69, 'Can add follow', 18, 'add_follow'),
(70, 'Can change follow', 18, 'change_follow'),
(71, 'Can delete follow', 18, 'delete_follow'),
(72, 'Can view follow', 18, 'view_follow'),
(73, 'Can add Community Member', 19, 'add_communitymember'),
(74, 'Can change Community Member', 19, 'change_communitymember'),
(75, 'Can delete Community Member', 19, 'delete_communitymember'),
(76, 'Can view Community Member', 19, 'view_communitymember'),
(77, 'Can add Community Admin', 20, 'add_communityadmins'),
(78, 'Can change Community Admin', 20, 'change_communityadmins'),
(79, 'Can delete Community Admin', 20, 'delete_communityadmins'),
(80, 'Can view Community Admin', 20, 'view_communityadmins'),
(81, 'Can add comment', 21, 'add_comment'),
(82, 'Can change comment', 21, 'change_comment'),
(83, 'Can delete comment', 21, 'delete_comment'),
(84, 'Can view comment', 21, 'view_comment'),
(85, 'Can add community invite', 22, 'add_communityinvite'),
(86, 'Can change community invite', 22, 'change_communityinvite'),
(87, 'Can delete community invite', 22, 'delete_communityinvite'),
(88, 'Can view community invite', 22, 'view_communityinvite'),
(89, 'Can add story', 23, 'add_story'),
(90, 'Can change story', 23, 'change_story'),
(91, 'Can delete story', 23, 'delete_story'),
(92, 'Can view story', 23, 'view_story'),
(93, 'Can add story seen', 24, 'add_storyseen'),
(94, 'Can change story seen', 24, 'change_storyseen'),
(95, 'Can delete story seen', 24, 'delete_storyseen'),
(96, 'Can view story seen', 24, 'view_storyseen'),
(97, 'Can add blog', 25, 'add_blog'),
(98, 'Can change blog', 25, 'change_blog'),
(99, 'Can delete blog', 25, 'delete_blog'),
(100, 'Can view blog', 25, 'view_blog'),
(101, 'Can add meetup', 26, 'add_meetup'),
(102, 'Can change meetup', 26, 'change_meetup'),
(103, 'Can delete meetup', 26, 'delete_meetup'),
(104, 'Can view meetup', 26, 'view_meetup'),
(105, 'Can add Meetup Member', 27, 'add_meetup_member'),
(106, 'Can change Meetup Member', 27, 'change_meetup_member'),
(107, 'Can delete Meetup Member', 27, 'delete_meetup_member'),
(108, 'Can view Meetup Member', 27, 'view_meetup_member'),
(109, 'Can add payment', 28, 'add_payment'),
(110, 'Can change payment', 28, 'change_payment'),
(111, 'Can delete payment', 28, 'delete_payment'),
(112, 'Can view payment', 28, 'view_payment'),
(113, 'Can add user settings', 29, 'add_usersettings'),
(114, 'Can change user settings', 29, 'change_usersettings'),
(115, 'Can delete user settings', 29, 'delete_usersettings'),
(116, 'Can view user settings', 29, 'view_usersettings'),
(117, 'Can add follow request', 30, 'add_followrequest'),
(118, 'Can change follow request', 30, 'change_followrequest'),
(119, 'Can delete follow request', 30, 'delete_followrequest'),
(120, 'Can view follow request', 30, 'view_followrequest'),
(121, 'Can add contact message', 31, 'add_contactmessage'),
(122, 'Can change contact message', 31, 'change_contactmessage'),
(123, 'Can delete contact message', 31, 'delete_contactmessage'),
(124, 'Can view contact message', 31, 'view_contactmessage');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$2dEAu5lmCcVgyYZYOkrK9O$fmwxLtVppi8HfYK7aeMF6FzG2FqN3TUxejG05z3dVTo=', '2026-12-16 18:45:28.379468', 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2026-12-16 16:53:58.634468');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_adminpermission`
--

CREATE TABLE `custom_admin_adminpermission` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `codename` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_admin_adminpermission`
--

INSERT INTO `custom_admin_adminpermission` (`id`, `name`, `codename`, `module`, `description`) VALUES
(1, 'View Website Users', 'users.view', 'users', ''),
(2, 'Edit Website Users', 'users.edit', 'users', ''),
(3, 'Suspend Website Users', 'users.suspend', 'users', ''),
(4, 'Reactivate Website Users', 'users.reactivate', 'users', ''),
(5, 'View Communities', 'communities.view', 'communities', ''),
(6, 'Edit Communities', 'communities.edit', 'communities', ''),
(7, 'Suspend Communities', 'communities.suspend', 'communities', ''),
(8, 'View Posts', 'posts.view', 'posts', ''),
(9, 'Moderate Posts', 'posts.moderate', 'posts', ''),
(10, 'Delete Posts', 'posts.delete', 'posts', ''),
(11, 'View Meetups', 'meetups.view', 'meetups', ''),
(12, 'Manage Meetups', 'meetups.manage', 'meetups', ''),
(13, 'Cancel Meetups', 'meetups.cancel', 'meetups', ''),
(14, 'View Payments', 'payments.view', 'payments', ''),
(15, 'Verify Payments', 'payments.verify', 'payments', ''),
(16, 'Refund Payments', 'payments.refund', 'payments', ''),
(17, 'View Support Messages', 'support.view', 'support', ''),
(18, 'Reply to Support Messages', 'support.reply', 'support', ''),
(19, 'Resolve Support Messages', 'support.resolve', 'support', '');

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_adminrole`
--

CREATE TABLE `custom_admin_adminrole` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_system` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_admin_adminrole`
--

INSERT INTO `custom_admin_adminrole` (`id`, `name`, `description`, `created_at`, `is_system`) VALUES
(1, 'User Manager', 'Manages UniVo website user accounts.', '2026-12-16 16:47:17.273459', 1),
(2, 'Community Manager', 'Manages communities on the platform.', '2026-12-16 16:47:17.279715', 1),
(3, 'Content Moderator', 'Reviews and moderates website posts.', '2026-12-16 16:47:17.281715', 1),
(4, 'Meetup Manager', 'Manages platform meetups.', '2026-12-16 16:47:17.283715', 1),
(5, 'Payment Manager', 'Handles payment-related administration.', '2026-12-16 16:47:17.285713', 1),
(6, 'Support Manager', 'Handles user support messages.', '2026-12-16 16:47:17.288722', 1);

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_adminrole_permissions`
--

CREATE TABLE `custom_admin_adminrole_permissions` (
  `id` int(11) NOT NULL,
  `adminrole_id` bigint(20) NOT NULL,
  `adminpermission_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_admin_adminrole_permissions`
--

INSERT INTO `custom_admin_adminrole_permissions` (`id`, `adminrole_id`, `adminpermission_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 2, 5),
(6, 2, 6),
(7, 2, 7),
(8, 3, 8),
(9, 3, 9),
(10, 3, 10),
(11, 4, 11),
(12, 4, 12),
(13, 4, 13),
(15, 5, 14),
(16, 5, 15),
(14, 5, 16),
(17, 6, 17),
(18, 6, 18),
(19, 6, 19);

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_contactmessagereply`
--

CREATE TABLE `custom_admin_contactmessagereply` (
  `id` bigint(20) NOT NULL,
  `channel` varchar(20) NOT NULL,
  `body` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `contact_message_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_customadminaccount`
--

CREATE TABLE `custom_admin_customadminaccount` (
  `id` bigint(20) NOT NULL,
  `is_super_admin` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `account_id` int(11) NOT NULL,
  `created_by_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_admin_customadminaccount`
--

INSERT INTO `custom_admin_customadminaccount` (`id`, `is_super_admin`, `is_active`, `created_at`, `account_id`, `created_by_id`) VALUES
(1, 1, 1, '2026-12-16 16:59:50.570335', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_customadminaccount_denied_permissions`
--

CREATE TABLE `custom_admin_customadminaccount_denied_permissions` (
  `id` int(11) NOT NULL,
  `customadminaccount_id` bigint(20) NOT NULL,
  `adminpermission_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_customadminaccount_individual_permissions`
--

CREATE TABLE `custom_admin_customadminaccount_individual_permissions` (
  `id` int(11) NOT NULL,
  `customadminaccount_id` bigint(20) NOT NULL,
  `adminpermission_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_admin_customadminaccount_roles`
--

CREATE TABLE `custom_admin_customadminaccount_roles` (
  `id` int(11) NOT NULL,
  `customadminaccount_id` bigint(20) NOT NULL,
  `adminrole_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-12-16 16:56:26.539620', '1', '1-gujarat', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-12-16 16:56:28.782384', '1', '1-surat', 1, '[{\"added\": {}}]', 12, 1),
(3, '2026-12-16 16:57:16.180646', '1', '1-shruti', 1, '[{\"added\": {}}]', 14, 1),
(4, '2026-12-17 01:05:59.375711', '1', '1-Getting Started with Web Development', 1, '[{\"added\": {}}]', 25, 1),
(5, '2026-12-17 01:07:42.398807', '2', '2-How to Build Better Study Habits', 1, '[{\"added\": {}}]', 25, 1),
(6, '2026-12-17 01:08:10.690042', '1', '1-Getting Started with Web Development', 2, '[{\"changed\": {\"fields\": [\"Author\", \"Categoryid\"]}}]', 25, 1),
(7, '2026-12-17 01:24:14.436250', '6', '6-Travel & Adventure', 3, '', 7, 1),
(8, '2026-12-17 01:24:25.636249', '9', '9-Travel & Adventure', 1, '[{\"added\": {}}]', 7, 1),
(9, '2026-12-17 01:24:35.155120', '5', '5-Business and Entrepreneurship', 2, '[{\"changed\": {\"fields\": [\"Categoryname\"]}}]', 7, 1),
(10, '2026-12-17 02:33:44.275746', '1', '1-learning and growing', 1, '[{\"added\": {}}]', 9, 1),
(11, '2026-12-17 02:34:53.045354', '1', '1-discussing the learning path', 1, '[{\"added\": {}}]', 26, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_cache`
--

CREATE TABLE `django_cache` (
  `cache_key` varchar(255) NOT NULL,
  `value` longtext NOT NULL,
  `expires` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_cache`
--

INSERT INTO `django_cache` (`cache_key`, `value`, `expires`) VALUES
(':1:rl:login:127.0.0.1:admin@gmail.com', 'gAVLAS4=', '2026-12-16 16:59:43.000000');

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(32, 'custom_admin', 'adminpermission'),
(33, 'custom_admin', 'adminrole'),
(35, 'custom_admin', 'contactmessagereply'),
(34, 'custom_admin', 'customadminaccount'),
(6, 'sessions', 'session'),
(25, 'user', 'blog'),
(7, 'user', 'category'),
(8, 'user', 'chat'),
(12, 'user', 'city'),
(21, 'user', 'comment'),
(9, 'user', 'community'),
(20, 'user', 'communityadmins'),
(22, 'user', 'communityinvite'),
(19, 'user', 'communitymember'),
(11, 'user', 'communitymessage'),
(31, 'user', 'contactmessage'),
(18, 'user', 'follow'),
(30, 'user', 'followrequest'),
(17, 'user', 'images'),
(16, 'user', 'like'),
(26, 'user', 'meetup'),
(27, 'user', 'meetup_member'),
(28, 'user', 'payment'),
(15, 'user', 'post'),
(10, 'user', 'state'),
(23, 'user', 'story'),
(24, 'user', 'storyseen'),
(13, 'user', 'subcategory'),
(14, 'user', 'user'),
(29, 'user', 'usersettings');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-12-16 16:47:13.138519'),
(2, 'auth', '0001_initial', '2026-12-16 16:47:13.567357'),
(3, 'admin', '0001_initial', '2026-12-16 16:47:13.617766'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-12-16 16:47:13.621893'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-12-16 16:47:13.627415'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-12-16 16:47:13.658241'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-12-16 16:47:13.690928'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-12-16 16:47:13.698218'),
(9, 'auth', '0004_alter_user_username_opts', '2026-12-16 16:47:13.704743'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-12-16 16:47:13.738622'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-12-16 16:47:13.740685'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-12-16 16:47:13.745114'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-12-16 16:47:13.750443'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-12-16 16:47:13.759104'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-12-16 16:47:13.766439'),
(16, 'auth', '0011_update_proxy_permissions', '2026-12-16 16:47:13.772540'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-12-16 16:47:13.779173'),
(18, 'user', '0001_initial', '2026-12-16 16:47:14.429738'),
(19, 'user', '0002_remove_community_subcategoryid_community_categoryid', '2026-12-16 16:47:15.020833'),
(20, 'user', '0003_communityinvite', '2026-12-16 16:47:15.094569'),
(21, 'user', '0004_communitymember_role', '2026-12-16 16:47:15.105835'),
(22, 'user', '0005_communitymember_can_post_and_more', '2026-12-16 16:47:15.124978'),
(23, 'user', '0006_community_background_image', '2026-12-16 16:47:15.135450'),
(24, 'user', '0007_alter_user_dob_story', '2026-12-16 16:47:15.172882'),
(25, 'user', '0008_storyseen', '2026-12-16 16:47:15.236955'),
(26, 'user', '0009_blog', '2026-12-16 16:47:15.314492'),
(27, 'user', '0010_follow_createddt_like_createddt_and_more', '2026-12-16 16:47:15.377726'),
(28, 'user', '0011_alter_post_communityid', '2026-12-16 16:47:15.583973'),
(29, 'user', '0012_user_google_id', '2026-12-16 16:47:15.597320'),
(30, 'user', '0013_alter_blog_title_alter_category_categoryname_and_more', '2026-12-16 16:47:15.974002'),
(31, 'user', '0014_alter_communityadmins_options_and_more', '2026-12-16 16:47:15.990939'),
(32, 'user', '0015_meetup', '2026-12-16 16:47:16.049564'),
(33, 'user', '0016_alter_meetup_meetup_type', '2026-12-16 16:47:16.056818'),
(34, 'user', '0017_meetup_location_link', '2026-12-16 16:47:16.071174'),
(35, 'user', '0018_remove_meetup_location_link', '2026-12-16 16:47:16.084037'),
(36, 'user', '0019_contactmessage', '2026-12-16 16:47:16.089039'),
(37, 'user', '0020_delete_contactmessage_meetup_meeting_end_date', '2026-12-16 16:47:16.104077'),
(38, 'user', '0021_meetup_member_limit_meetup_member', '2026-12-16 16:47:16.180137'),
(39, 'user', '0022_communitymessage_image', '2026-12-16 16:47:16.192478'),
(40, 'user', '0023_user_last_seen_alter_chat_receiverid_and_more', '2026-12-16 16:47:16.224930'),
(41, 'user', '0024_chat_shared_post', '2026-12-16 16:47:16.261174'),
(42, 'user', '0025_community_is_paid_community_price', '2026-12-16 16:47:16.286237'),
(43, 'user', '0026_payment', '2026-12-16 16:47:16.346690'),
(44, 'user', '0027_user_phone_usersettings', '2026-12-16 16:47:16.401208'),
(45, 'user', '0028_chat_image', '2026-12-16 16:47:16.409714'),
(46, 'user', '0029_followrequest', '2026-12-16 16:47:16.478856'),
(47, 'user', '0030_contactmessage', '2026-12-16 16:47:16.489033'),
(48, 'user', '0031_alter_community_price_alter_post_posttitle', '2026-12-16 16:47:16.525882'),
(49, 'user', '0032_alter_blog_image_alter_chat_image_and_more', '2026-12-16 16:47:16.599757'),
(50, 'user', '0033_alter_user_password_length', '2026-12-16 16:47:16.637005'),
(51, 'user', '0034_hash_user_passwords', '2026-12-16 16:47:16.660813'),
(52, 'user', '0035_create_cache_table', '2026-12-16 16:47:16.692953'),
(53, 'user', '0036_fix_empty_password_hashes', '2026-12-16 16:47:16.761458'),
(54, 'user', '0037_alter_chat_senderid_alter_chat_status', '2026-12-16 16:47:16.771448'),
(55, 'user', '0038_user_is_suspended', '2026-12-16 16:47:16.787185'),
(56, 'user', '0039_contactmessage_status', '2026-12-16 16:47:16.805267'),
(57, 'custom_admin', '0001_initial', '2026-12-16 16:47:17.223908'),
(58, 'custom_admin', '0002_seed_admin_permissions', '2026-12-16 16:47:17.257753'),
(59, 'custom_admin', '0003_seed_admin_roles', '2026-12-16 16:47:17.291380'),
(60, 'custom_admin', '0004_adminrole_is_system', '2026-12-16 16:47:17.314746'),
(61, 'custom_admin', '0005_contactmessagereply', '2026-12-16 16:47:17.373886'),
(62, 'sessions', '0001_initial', '2026-12-16 16:47:17.394762'),
(63, 'user', '0040_alter_user_bio_alter_user_profile', '2026-12-16 16:47:17.458395'),
(64, 'user', '0041_alter_category_options_alter_city_options_and_more', '2026-12-16 16:47:17.474703'),
(65, 'user', '0042_alter_community_createddt_alter_post_createddt_and_more', '2026-12-16 18:03:44.300820');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('dgyrv2g1bm33tk6b5nwq5fj5ri21mcc3', '.eJxVjE0OwiAYBe_C2hBAKNSle89Avh-QqoGktCvj3Q1JF7p9M_PeIsK-lbj3tMaFxUVocfrdEOiZ6gD8gHpvklrd1gXlUORBu7w1Tq_r4f4dFOhl1AFUxuws2UlD9sAMszHakWM8p0zAVpPJhrMCjR4JOVjQTk0U_Mzi8wUhozlo:1xdu0G:Zc3vI1NtHuLERhxr5PUfJIp5SCujOeu-NICPAenyC6o', '2026-12-30 18:45:28.381478'),
('tutk9zug4q0kx18pz0tsxxv3uddqm2x3', 'eyJ1c2VyaWQiOjEsInVzZXJuYW1lIjoic2hydXRpIn0:1xdsrK:jEtgVeXYP85AYBixx-ePcxNEcoblgs90i7glvRWooBE', '2026-12-30 17:32:10.265274');

-- --------------------------------------------------------

--
-- Table structure for table `user_blog`
--

CREATE TABLE `user_blog` (
  `blogid` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `author_id` int(11) NOT NULL,
  `categoryid_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_blog`
--

INSERT INTO `user_blog` (`blogid`, `title`, `description`, `image`, `createddt`, `author_id`, `categoryid_id`) VALUES
(1, 'Getting Started with Web Development', 'Getting Started with Web Development', 'blogs/istockphoto-2212508544-612x612.jpg', '2026-12-17 01:05:59.364111', 2, 1),
(2, 'How to Build Better Study Habits', 'Study habits | consistency', 'blogs/01322975c7372285da3692d8b817cc62.jpg', '2026-12-17 01:07:42.394811', 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `user_category`
--

CREATE TABLE `user_category` (
  `categoryid` int(11) NOT NULL,
  `categoryname` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_category`
--

INSERT INTO `user_category` (`categoryid`, `categoryname`) VALUES
(1, 'Technology'),
(2, 'Education'),
(3, 'Arts & Creativity'),
(4, 'Health & Fitness'),
(5, 'Business and Entrepreneurship'),
(7, 'Food & Cooking'),
(8, 'Gaming'),
(9, 'Travel & Adventure');

-- --------------------------------------------------------

--
-- Table structure for table `user_chat`
--

CREATE TABLE `user_chat` (
  `chatid` int(11) NOT NULL,
  `senderid` int(11) NOT NULL,
  `receiverid` int(11) NOT NULL,
  `message` longtext NOT NULL,
  `senddt` datetime(6) NOT NULL,
  `status` int(11) NOT NULL,
  `shared_post_id` int(11) DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_city`
--

CREATE TABLE `user_city` (
  `cityid` int(11) NOT NULL,
  `cityname` varchar(50) NOT NULL,
  `stateid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_city`
--

INSERT INTO `user_city` (`cityid`, `cityname`, `stateid_id`) VALUES
(1, 'surat', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_comment`
--

CREATE TABLE `user_comment` (
  `commentid` int(11) NOT NULL,
  `comment` longtext NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `postid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_comment`
--

INSERT INTO `user_comment` (`commentid`, `comment`, `createddt`, `postid_id`, `userid_id`) VALUES
(1, 'This is a great post! Looking forward to more updates.', '2026-12-17 02:07:17.408575', 1, 1),
(2, 'Really interesting. Thanks for sharing!', '2026-12-17 02:07:17.431463', 1, 3),
(3, 'I completely agree with this point.', '2026-12-17 02:07:17.436477', 1, 4),
(4, 'Can you share more details about this topic?', '2026-12-17 02:07:17.439472', 1, 5),
(5, 'Nice work! Keep it up.', '2026-12-17 02:07:17.440977', 1, 6),
(6, 'This is helpful for the community.', '2026-12-17 02:07:17.442982', 1, 7),
(7, 'I would love to discuss this further.', '2026-12-17 02:07:17.444985', 1, 8),
(8, 'Thanks for posting this information.', '2026-12-17 02:07:17.445983', 1, 9);

-- --------------------------------------------------------

--
-- Table structure for table `user_community`
--

CREATE TABLE `user_community` (
  `communityid` int(11) NOT NULL,
  `communitytitle` varchar(50) NOT NULL,
  `thumbnail` varchar(100) NOT NULL,
  `discription` longtext NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `userid_id` int(11) NOT NULL,
  `categoryid_id` int(11) NOT NULL,
  `background_image` varchar(100) DEFAULT NULL,
  `is_paid` tinyint(1) NOT NULL,
  `price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_community`
--

INSERT INTO `user_community` (`communityid`, `communitytitle`, `thumbnail`, `discription`, `createddt`, `userid_id`, `categoryid_id`, `background_image`, `is_paid`, `price`) VALUES
(1, 'learning and growing', 'images/01322975c7372285da3692d8b817cc62.jpg', 'grow in your life', '2026-12-17 02:33:44.273743', 3, 2, 'images/backgrounds/istockphoto-2212508544-612x612.jpg', 0, 100);

-- --------------------------------------------------------

--
-- Table structure for table `user_communityadmins`
--

CREATE TABLE `user_communityadmins` (
  `communityAdminsid` int(11) NOT NULL,
  `addedbyuserid` int(11) NOT NULL,
  `addeddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `adminid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_communityinvite`
--

CREATE TABLE `user_communityinvite` (
  `inviteid` int(11) NOT NULL,
  `senderid` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `receiverid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_communitymember`
--

CREATE TABLE `user_communitymember` (
  `communitymemberid` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `addeddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL,
  `role` varchar(10) NOT NULL,
  `can_post` tinyint(1) NOT NULL,
  `post_request_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_communitymessage`
--

CREATE TABLE `user_communitymessage` (
  `communityMessageid` int(11) NOT NULL,
  `senderid` int(11) NOT NULL,
  `message` longtext NOT NULL,
  `senddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `image` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_contactmessage`
--

CREATE TABLE `user_contactmessage` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `is_read` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_follow`
--

CREATE TABLE `user_follow` (
  `followid` int(11) NOT NULL,
  `followerid` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL,
  `createddt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_followrequest`
--

CREATE TABLE `user_followrequest` (
  `requestid` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_images`
--

CREATE TABLE `user_images` (
  `imageid` int(11) NOT NULL,
  `addeddt` datetime(6) NOT NULL,
  `image` varchar(100) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_like`
--

CREATE TABLE `user_like` (
  `likeid` int(11) NOT NULL,
  `postid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL,
  `createddt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_meetup`
--

CREATE TABLE `user_meetup` (
  `meetupid` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `meetup_type` varchar(10) NOT NULL,
  `meeting_link` varchar(500) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `meeting_date` datetime(6) NOT NULL,
  `thumbnail` varchar(100) DEFAULT NULL,
  `createddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `created_by_id` int(11) NOT NULL,
  `meeting_end_date` datetime(6) DEFAULT NULL,
  `member_limit` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_meetup`
--

INSERT INTO `user_meetup` (`meetupid`, `title`, `description`, `meetup_type`, `meeting_link`, `location`, `meeting_date`, `thumbnail`, `createddt`, `communityid_id`, `created_by_id`, `meeting_end_date`, `member_limit`) VALUES
(1, 'discussing the learning path', 'road map', 'offline', NULL, 'surat', '2026-12-17 04:32:46.000000', '', '2026-12-17 02:34:53.044367', 1, 3, '2026-12-17 06:32:55.000000', -6);

-- --------------------------------------------------------

--
-- Table structure for table `user_meetup_member`
--

CREATE TABLE `user_meetup_member` (
  `meetup_member_id` int(11) NOT NULL,
  `joineddt` datetime(6) NOT NULL,
  `meetupid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_payment`
--

CREATE TABLE `user_payment` (
  `paymentid` int(11) NOT NULL,
  `razorpay_order_id` varchar(200) NOT NULL,
  `razorpay_payment_id` varchar(200) DEFAULT NULL,
  `razorpay_signature` varchar(500) DEFAULT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(20) NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `communityid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_post`
--

CREATE TABLE `user_post` (
  `postid` int(11) NOT NULL,
  `posttitle` varchar(200) NOT NULL,
  `thumbnail` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `isapproved` tinyint(1) NOT NULL,
  `communityid_id` int(11) DEFAULT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_post`
--

INSERT INTO `user_post` (`postid`, `posttitle`, `thumbnail`, `description`, `createddt`, `isapproved`, `communityid_id`, `userid_id`) VALUES
(1, '[ADMIN TEST] Sample post for comments', '', 'This post is only for testing the Comments admin page.', '2026-12-17 02:07:04.769875', 1, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `user_state`
--

CREATE TABLE `user_state` (
  `stateid` int(11) NOT NULL,
  `statename` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_state`
--

INSERT INTO `user_state` (`stateid`, `statename`) VALUES
(1, 'gujarat');

-- --------------------------------------------------------

--
-- Table structure for table `user_story`
--

CREATE TABLE `user_story` (
  `storyid` int(11) NOT NULL,
  `image` varchar(100) NOT NULL,
  `createddt` datetime(6) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_storyseen`
--

CREATE TABLE `user_storyseen` (
  `seenid` int(11) NOT NULL,
  `seendt` datetime(6) NOT NULL,
  `storyid_id` int(11) NOT NULL,
  `userid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_subcategory`
--

CREATE TABLE `user_subcategory` (
  `subcategoryid` int(11) NOT NULL,
  `subcategoryname` varchar(50) NOT NULL,
  `categoryid_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_subcategory`
--

INSERT INTO `user_subcategory` (`subcategoryid`, `subcategoryname`, `categoryid_id`) VALUES
(1, 'Programming', 1),
(2, 'Web Development', 1),
(3, 'Artificial Intelligence', 1),
(4, 'Study Groups', 2),
(5, 'Career Guidance', 2),
(6, 'Exam Preparation', 2),
(7, 'Photography', 3),
(8, 'Painting', 3),
(9, 'Graphic Design', 3),
(10, 'Yoga', 4),
(11, 'Running', 4),
(12, 'Healthy Cooking', 4),
(13, 'Startups', 5),
(14, 'Marketing', 5),
(15, 'Freelancing', 5),
(19, 'Home Cooking', 7),
(20, 'Baking', 7),
(21, 'Vegetarian Recipes', 7),
(22, 'PC Gaming', 8),
(23, 'Mobile Gaming', 8),
(24, 'Game Development', 8);

-- --------------------------------------------------------

--
-- Table structure for table `user_user`
--

CREATE TABLE `user_user` (
  `userid` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(128) NOT NULL,
  `profile` varchar(100) DEFAULT NULL,
  `bio` longtext DEFAULT NULL,
  `gender` varchar(10) NOT NULL,
  `dob` date NOT NULL,
  `registrationdt` datetime(6) NOT NULL,
  `cityid_id` int(11) NOT NULL,
  `last_checked_activity` datetime(6) DEFAULT NULL,
  `last_checked_chats` datetime(6) DEFAULT NULL,
  `last_checked_invites` datetime(6) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `last_seen` datetime(6) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `is_suspended` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_user`
--

INSERT INTO `user_user` (`userid`, `username`, `email`, `password`, `profile`, `bio`, `gender`, `dob`, `registrationdt`, `cityid_id`, `last_checked_activity`, `last_checked_chats`, `last_checked_invites`, `google_id`, `last_seen`, `phone`, `is_suspended`) VALUES
(1, 'shruti', 'shruti@gmail.com', 'pbkdf2_sha256$600000$YFivRGK9GM8c5Ja84LZJAr$ntkqsb0+TAfRxXZaQmlg7OT2llBeBj72lDI4VLudhQU=', '', NULL, 'female', '2005-03-09', '2026-12-16 17:31:33.361634', 1, NULL, '2026-12-16 17:31:33.361634', NULL, 'shrut@gmail.com', '2026-12-16 18:45:19.039206', '9988778878', 0),
(2, 'rahul_shah', 'rahul.shah@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Software developer interested in web technologies and coding.', 'male', '2001-04-15', '2025-01-12 10:30:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501001', 0),
(3, 'priya_patel', 'priya.patel@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Enjoys reading, learning new skills and sharing knowledge.', 'female', '2002-08-21', '2025-03-18 14:20:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501002', 0),
(4, 'arjun_mehta', 'arjun.mehta@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Interested in artificial intelligence and app development.', 'male', '2000-11-09', '2025-05-22 09:15:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501003', 0),
(5, 'neha_desai', 'neha.desai@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Photography enthusiast who loves creative projects.', 'female', '2001-02-17', '2025-07-10 16:45:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501004', 0),
(6, 'krish_trivedi', 'krish.trivedi@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Passionate about gaming and game development.', 'male', '2003-06-12', '2025-09-05 11:00:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501005', 0),
(7, 'ananya_joshi', 'ananya.joshi@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Enjoys yoga, fitness and healthy living.', 'female', '2002-12-03', '2026-01-14 13:30:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501006', 0),
(8, 'dev_parmar', 'dev.parmar@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Interested in startups, business ideas and freelancing.', 'male', '1999-09-25', '2026-03-20 08:45:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501007', 0),
(9, 'riya_shah', 'riya.shah@example.com', 'pbkdf2_sha256$600000$z761Cd274ZnekYlklFRIAd$gSrYRUqjzz5Qm8jsiaCcQj3UW5HGJy5yA1KGqDsF5f8=', NULL, 'Loves cooking, baking and exploring new recipes.', 'female', '2001-07-30', '2026-06-11 17:10:00.000000', 1, NULL, NULL, NULL, NULL, NULL, '9876501008', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user_usersettings`
--

CREATE TABLE `user_usersettings` (
  `id` int(11) NOT NULL,
  `dark_mode` tinyint(1) NOT NULL,
  `theme_color` varchar(20) NOT NULL,
  `font_size` varchar(10) NOT NULL,
  `email_notifications` tinyint(1) NOT NULL,
  `push_notifications` tinyint(1) NOT NULL,
  `meetup_reminders` tinyint(1) NOT NULL,
  `community_updates` tinyint(1) NOT NULL,
  `notification_frequency` varchar(20) NOT NULL,
  `language` varchar(20) NOT NULL,
  `currency_format` varchar(10) NOT NULL,
  `date_time_format` varchar(20) NOT NULL,
  `profile_visibility` varchar(10) NOT NULL,
  `data_usage_consent` tinyint(1) NOT NULL,
  `ai_recommendations` tinyint(1) NOT NULL,
  `two_factor_auth` tinyint(1) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_usersettings`
--

INSERT INTO `user_usersettings` (`id`, `dark_mode`, `theme_color`, `font_size`, `email_notifications`, `push_notifications`, `meetup_reminders`, `community_updates`, `notification_frequency`, `language`, `currency_format`, `date_time_format`, `profile_visibility`, `data_usage_consent`, `ai_recommendations`, `two_factor_auth`, `user_id`) VALUES
(1, 0, 'blue', 'medium', 1, 1, 1, 1, 'instant', 'English', 'USD', 'MM/DD/YYYY', 'public', 1, 1, 0, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `custom_admin_adminpermission`
--
ALTER TABLE `custom_admin_adminpermission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codename` (`codename`);

--
-- Indexes for table `custom_admin_adminrole`
--
ALTER TABLE `custom_admin_adminrole`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `custom_admin_adminrole_permissions`
--
ALTER TABLE `custom_admin_adminrole_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_admin_adminrole_p_adminrole_id_adminpermis_79b01125_uniq` (`adminrole_id`,`adminpermission_id`),
  ADD KEY `custom_admin_adminro_adminpermission_id_f09f6ac1_fk_custom_ad` (`adminpermission_id`);

--
-- Indexes for table `custom_admin_contactmessagereply`
--
ALTER TABLE `custom_admin_contactmessagereply`
  ADD PRIMARY KEY (`id`),
  ADD KEY `custom_admin_contact_admin_id_5805dcd6_fk_auth_user` (`admin_id`),
  ADD KEY `custom_admin_contact_contact_message_id_9bbfddf2_fk_user_cont` (`contact_message_id`);

--
-- Indexes for table `custom_admin_customadminaccount`
--
ALTER TABLE `custom_admin_customadminaccount`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `account_id` (`account_id`),
  ADD KEY `custom_admin_customa_created_by_id_ca26bc5e_fk_auth_user` (`created_by_id`);

--
-- Indexes for table `custom_admin_customadminaccount_denied_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_denied_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_admin_customadmin_customadminaccount_id_ad_33389862_uniq` (`customadminaccount_id`,`adminpermission_id`),
  ADD KEY `custom_admin_customa_adminpermission_id_e8e5120a_fk_custom_ad` (`adminpermission_id`);

--
-- Indexes for table `custom_admin_customadminaccount_individual_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_individual_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_admin_customadmin_customadminaccount_id_ad_5d8a4747_uniq` (`customadminaccount_id`,`adminpermission_id`),
  ADD KEY `custom_admin_customa_adminpermission_id_58c40d50_fk_custom_ad` (`adminpermission_id`);

--
-- Indexes for table `custom_admin_customadminaccount_roles`
--
ALTER TABLE `custom_admin_customadminaccount_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_admin_customadmin_customadminaccount_id_ad_3394a438_uniq` (`customadminaccount_id`,`adminrole_id`),
  ADD KEY `custom_admin_customa_adminrole_id_07858971_fk_custom_ad` (`adminrole_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_cache`
--
ALTER TABLE `django_cache`
  ADD PRIMARY KEY (`cache_key`),
  ADD KEY `django_cache_expires` (`expires`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `user_blog`
--
ALTER TABLE `user_blog`
  ADD PRIMARY KEY (`blogid`),
  ADD KEY `user_blog_author_id_4f1f0cef_fk_user_user_userid` (`author_id`),
  ADD KEY `user_blog_categoryid_id_917bafc4_fk_user_category_categoryid` (`categoryid_id`);

--
-- Indexes for table `user_category`
--
ALTER TABLE `user_category`
  ADD PRIMARY KEY (`categoryid`);

--
-- Indexes for table `user_chat`
--
ALTER TABLE `user_chat`
  ADD PRIMARY KEY (`chatid`),
  ADD KEY `user_chat_shared_post_id_58a1e6cd_fk_user_post_postid` (`shared_post_id`);

--
-- Indexes for table `user_city`
--
ALTER TABLE `user_city`
  ADD PRIMARY KEY (`cityid`),
  ADD KEY `user_city_stateid_id_22afafda_fk_user_state_stateid` (`stateid_id`);

--
-- Indexes for table `user_comment`
--
ALTER TABLE `user_comment`
  ADD PRIMARY KEY (`commentid`),
  ADD KEY `user_comment_postid_id_e0b29966_fk_user_post_postid` (`postid_id`),
  ADD KEY `user_comment_userid_id_0c3673eb_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_community`
--
ALTER TABLE `user_community`
  ADD PRIMARY KEY (`communityid`),
  ADD KEY `user_community_userid_id_6ae497b5_fk_user_user_userid` (`userid_id`),
  ADD KEY `user_community_categoryid_id_d77eacee_fk_user_cate` (`categoryid_id`);

--
-- Indexes for table `user_communityadmins`
--
ALTER TABLE `user_communityadmins`
  ADD PRIMARY KEY (`communityAdminsid`),
  ADD KEY `user_communityadmins_communityid_id_f18c4569_fk_user_comm` (`communityid_id`),
  ADD KEY `user_communityadmins_adminid_id_7c694bcf_fk_user_user_userid` (`adminid_id`);

--
-- Indexes for table `user_communityinvite`
--
ALTER TABLE `user_communityinvite`
  ADD PRIMARY KEY (`inviteid`),
  ADD KEY `user_communityinvite_communityid_id_66944321_fk_user_comm` (`communityid_id`),
  ADD KEY `user_communityinvite_receiverid_id_6747ce2c_fk_user_user_userid` (`receiverid_id`);

--
-- Indexes for table `user_communitymember`
--
ALTER TABLE `user_communitymember`
  ADD PRIMARY KEY (`communitymemberid`),
  ADD KEY `user_communitymember_communityid_id_61220671_fk_user_comm` (`communityid_id`),
  ADD KEY `user_communitymember_userid_id_a6e4af0a_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_communitymessage`
--
ALTER TABLE `user_communitymessage`
  ADD PRIMARY KEY (`communityMessageid`),
  ADD KEY `user_communitymessag_communityid_id_d257dddf_fk_user_comm` (`communityid_id`);

--
-- Indexes for table `user_contactmessage`
--
ALTER TABLE `user_contactmessage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_contactmessage_status_cbfd7889` (`status`);

--
-- Indexes for table `user_follow`
--
ALTER TABLE `user_follow`
  ADD PRIMARY KEY (`followid`),
  ADD KEY `user_follow_userid_id_4d5f0211_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_followrequest`
--
ALTER TABLE `user_followrequest`
  ADD PRIMARY KEY (`requestid`),
  ADD KEY `user_followrequest_receiver_id_d96d4309_fk_user_user_userid` (`receiver_id`),
  ADD KEY `user_followrequest_sender_id_1f55a6b1_fk_user_user_userid` (`sender_id`);

--
-- Indexes for table `user_images`
--
ALTER TABLE `user_images`
  ADD PRIMARY KEY (`imageid`),
  ADD KEY `user_images_communityid_id_e03ecfc2_fk_user_comm` (`communityid_id`),
  ADD KEY `user_images_userid_id_f4d11bf8_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_like`
--
ALTER TABLE `user_like`
  ADD PRIMARY KEY (`likeid`),
  ADD KEY `user_like_postid_id_41bba8a9_fk_user_post_postid` (`postid_id`),
  ADD KEY `user_like_userid_id_91cf6a31_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_meetup`
--
ALTER TABLE `user_meetup`
  ADD PRIMARY KEY (`meetupid`),
  ADD KEY `user_meetup_communityid_id_3d82143a_fk_user_comm` (`communityid_id`),
  ADD KEY `user_meetup_created_by_id_152709b2_fk_user_user_userid` (`created_by_id`);

--
-- Indexes for table `user_meetup_member`
--
ALTER TABLE `user_meetup_member`
  ADD PRIMARY KEY (`meetup_member_id`),
  ADD UNIQUE KEY `user_meetup_member_meetupid_id_userid_id_7f42e1a0_uniq` (`meetupid_id`,`userid_id`),
  ADD KEY `user_meetup_member_userid_id_bad2efc0_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_payment`
--
ALTER TABLE `user_payment`
  ADD PRIMARY KEY (`paymentid`),
  ADD KEY `user_payment_communityid_id_3d66d769_fk_user_comm` (`communityid_id`),
  ADD KEY `user_payment_userid_id_0ae0c1a4_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_post`
--
ALTER TABLE `user_post`
  ADD PRIMARY KEY (`postid`),
  ADD KEY `user_post_userid_id_fc5d494d_fk_user_user_userid` (`userid_id`),
  ADD KEY `user_post_communityid_id_23a1ebe6_fk_user_community_communityid` (`communityid_id`);

--
-- Indexes for table `user_state`
--
ALTER TABLE `user_state`
  ADD PRIMARY KEY (`stateid`);

--
-- Indexes for table `user_story`
--
ALTER TABLE `user_story`
  ADD PRIMARY KEY (`storyid`),
  ADD KEY `user_story_userid_id_ce19b7c3_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_storyseen`
--
ALTER TABLE `user_storyseen`
  ADD PRIMARY KEY (`seenid`),
  ADD KEY `user_storyseen_storyid_id_92802e23_fk_user_story_storyid` (`storyid_id`),
  ADD KEY `user_storyseen_userid_id_aa78818c_fk_user_user_userid` (`userid_id`);

--
-- Indexes for table `user_subcategory`
--
ALTER TABLE `user_subcategory`
  ADD PRIMARY KEY (`subcategoryid`),
  ADD KEY `user_subcategory_categoryid_id_30da2890_fk_user_cate` (`categoryid_id`);

--
-- Indexes for table `user_user`
--
ALTER TABLE `user_user`
  ADD PRIMARY KEY (`userid`),
  ADD KEY `user_user_cityid_id_fe97d9ce_fk_user_city_cityid` (`cityid_id`);

--
-- Indexes for table `user_usersettings`
--
ALTER TABLE `user_usersettings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_admin_adminpermission`
--
ALTER TABLE `custom_admin_adminpermission`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `custom_admin_adminrole`
--
ALTER TABLE `custom_admin_adminrole`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `custom_admin_adminrole_permissions`
--
ALTER TABLE `custom_admin_adminrole_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `custom_admin_contactmessagereply`
--
ALTER TABLE `custom_admin_contactmessagereply`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_admin_customadminaccount`
--
ALTER TABLE `custom_admin_customadminaccount`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `custom_admin_customadminaccount_denied_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_denied_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_admin_customadminaccount_individual_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_individual_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_admin_customadminaccount_roles`
--
ALTER TABLE `custom_admin_customadminaccount_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `user_blog`
--
ALTER TABLE `user_blog`
  MODIFY `blogid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_category`
--
ALTER TABLE `user_category`
  MODIFY `categoryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `user_chat`
--
ALTER TABLE `user_chat`
  MODIFY `chatid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_city`
--
ALTER TABLE `user_city`
  MODIFY `cityid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_comment`
--
ALTER TABLE `user_comment`
  MODIFY `commentid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_community`
--
ALTER TABLE `user_community`
  MODIFY `communityid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_communityadmins`
--
ALTER TABLE `user_communityadmins`
  MODIFY `communityAdminsid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_communityinvite`
--
ALTER TABLE `user_communityinvite`
  MODIFY `inviteid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_communitymember`
--
ALTER TABLE `user_communitymember`
  MODIFY `communitymemberid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_communitymessage`
--
ALTER TABLE `user_communitymessage`
  MODIFY `communityMessageid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_contactmessage`
--
ALTER TABLE `user_contactmessage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_follow`
--
ALTER TABLE `user_follow`
  MODIFY `followid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_followrequest`
--
ALTER TABLE `user_followrequest`
  MODIFY `requestid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_images`
--
ALTER TABLE `user_images`
  MODIFY `imageid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_like`
--
ALTER TABLE `user_like`
  MODIFY `likeid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_meetup`
--
ALTER TABLE `user_meetup`
  MODIFY `meetupid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_meetup_member`
--
ALTER TABLE `user_meetup_member`
  MODIFY `meetup_member_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_payment`
--
ALTER TABLE `user_payment`
  MODIFY `paymentid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_post`
--
ALTER TABLE `user_post`
  MODIFY `postid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_state`
--
ALTER TABLE `user_state`
  MODIFY `stateid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_story`
--
ALTER TABLE `user_story`
  MODIFY `storyid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_storyseen`
--
ALTER TABLE `user_storyseen`
  MODIFY `seenid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_subcategory`
--
ALTER TABLE `user_subcategory`
  MODIFY `subcategoryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `user_user`
--
ALTER TABLE `user_user`
  MODIFY `userid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `user_usersettings`
--
ALTER TABLE `user_usersettings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `custom_admin_adminrole_permissions`
--
ALTER TABLE `custom_admin_adminrole_permissions`
  ADD CONSTRAINT `custom_admin_adminro_adminpermission_id_f09f6ac1_fk_custom_ad` FOREIGN KEY (`adminpermission_id`) REFERENCES `custom_admin_adminpermission` (`id`),
  ADD CONSTRAINT `custom_admin_adminro_adminrole_id_ad2f273d_fk_custom_ad` FOREIGN KEY (`adminrole_id`) REFERENCES `custom_admin_adminrole` (`id`);

--
-- Constraints for table `custom_admin_contactmessagereply`
--
ALTER TABLE `custom_admin_contactmessagereply`
  ADD CONSTRAINT `custom_admin_contact_admin_id_5805dcd6_fk_auth_user` FOREIGN KEY (`admin_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `custom_admin_contact_contact_message_id_9bbfddf2_fk_user_cont` FOREIGN KEY (`contact_message_id`) REFERENCES `user_contactmessage` (`id`);

--
-- Constraints for table `custom_admin_customadminaccount`
--
ALTER TABLE `custom_admin_customadminaccount`
  ADD CONSTRAINT `custom_admin_customa_account_id_338e5a99_fk_auth_user` FOREIGN KEY (`account_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `custom_admin_customa_created_by_id_ca26bc5e_fk_auth_user` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `custom_admin_customadminaccount_denied_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_denied_permissions`
  ADD CONSTRAINT `custom_admin_customa_adminpermission_id_e8e5120a_fk_custom_ad` FOREIGN KEY (`adminpermission_id`) REFERENCES `custom_admin_adminpermission` (`id`),
  ADD CONSTRAINT `custom_admin_customa_customadminaccount_i_a7874382_fk_custom_ad` FOREIGN KEY (`customadminaccount_id`) REFERENCES `custom_admin_customadminaccount` (`id`);

--
-- Constraints for table `custom_admin_customadminaccount_individual_permissions`
--
ALTER TABLE `custom_admin_customadminaccount_individual_permissions`
  ADD CONSTRAINT `custom_admin_customa_adminpermission_id_58c40d50_fk_custom_ad` FOREIGN KEY (`adminpermission_id`) REFERENCES `custom_admin_adminpermission` (`id`),
  ADD CONSTRAINT `custom_admin_customa_customadminaccount_i_b1442458_fk_custom_ad` FOREIGN KEY (`customadminaccount_id`) REFERENCES `custom_admin_customadminaccount` (`id`);

--
-- Constraints for table `custom_admin_customadminaccount_roles`
--
ALTER TABLE `custom_admin_customadminaccount_roles`
  ADD CONSTRAINT `custom_admin_customa_adminrole_id_07858971_fk_custom_ad` FOREIGN KEY (`adminrole_id`) REFERENCES `custom_admin_adminrole` (`id`),
  ADD CONSTRAINT `custom_admin_customa_customadminaccount_i_2be1995c_fk_custom_ad` FOREIGN KEY (`customadminaccount_id`) REFERENCES `custom_admin_customadminaccount` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `user_blog`
--
ALTER TABLE `user_blog`
  ADD CONSTRAINT `user_blog_author_id_4f1f0cef_fk_user_user_userid` FOREIGN KEY (`author_id`) REFERENCES `user_user` (`userid`),
  ADD CONSTRAINT `user_blog_categoryid_id_917bafc4_fk_user_category_categoryid` FOREIGN KEY (`categoryid_id`) REFERENCES `user_category` (`categoryid`);

--
-- Constraints for table `user_chat`
--
ALTER TABLE `user_chat`
  ADD CONSTRAINT `user_chat_shared_post_id_58a1e6cd_fk_user_post_postid` FOREIGN KEY (`shared_post_id`) REFERENCES `user_post` (`postid`);

--
-- Constraints for table `user_city`
--
ALTER TABLE `user_city`
  ADD CONSTRAINT `user_city_stateid_id_22afafda_fk_user_state_stateid` FOREIGN KEY (`stateid_id`) REFERENCES `user_state` (`stateid`);

--
-- Constraints for table `user_comment`
--
ALTER TABLE `user_comment`
  ADD CONSTRAINT `user_comment_postid_id_e0b29966_fk_user_post_postid` FOREIGN KEY (`postid_id`) REFERENCES `user_post` (`postid`),
  ADD CONSTRAINT `user_comment_userid_id_0c3673eb_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_community`
--
ALTER TABLE `user_community`
  ADD CONSTRAINT `user_community_categoryid_id_d77eacee_fk_user_cate` FOREIGN KEY (`categoryid_id`) REFERENCES `user_category` (`categoryid`),
  ADD CONSTRAINT `user_community_userid_id_6ae497b5_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_communityadmins`
--
ALTER TABLE `user_communityadmins`
  ADD CONSTRAINT `user_communityadmins_adminid_id_7c694bcf_fk_user_user_userid` FOREIGN KEY (`adminid_id`) REFERENCES `user_user` (`userid`),
  ADD CONSTRAINT `user_communityadmins_communityid_id_f18c4569_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`);

--
-- Constraints for table `user_communityinvite`
--
ALTER TABLE `user_communityinvite`
  ADD CONSTRAINT `user_communityinvite_communityid_id_66944321_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_communityinvite_receiverid_id_6747ce2c_fk_user_user_userid` FOREIGN KEY (`receiverid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_communitymember`
--
ALTER TABLE `user_communitymember`
  ADD CONSTRAINT `user_communitymember_communityid_id_61220671_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_communitymember_userid_id_a6e4af0a_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_communitymessage`
--
ALTER TABLE `user_communitymessage`
  ADD CONSTRAINT `user_communitymessag_communityid_id_d257dddf_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`);

--
-- Constraints for table `user_follow`
--
ALTER TABLE `user_follow`
  ADD CONSTRAINT `user_follow_userid_id_4d5f0211_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_followrequest`
--
ALTER TABLE `user_followrequest`
  ADD CONSTRAINT `user_followrequest_receiver_id_d96d4309_fk_user_user_userid` FOREIGN KEY (`receiver_id`) REFERENCES `user_user` (`userid`),
  ADD CONSTRAINT `user_followrequest_sender_id_1f55a6b1_fk_user_user_userid` FOREIGN KEY (`sender_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_images`
--
ALTER TABLE `user_images`
  ADD CONSTRAINT `user_images_communityid_id_e03ecfc2_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_images_userid_id_f4d11bf8_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_like`
--
ALTER TABLE `user_like`
  ADD CONSTRAINT `user_like_postid_id_41bba8a9_fk_user_post_postid` FOREIGN KEY (`postid_id`) REFERENCES `user_post` (`postid`),
  ADD CONSTRAINT `user_like_userid_id_91cf6a31_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_meetup`
--
ALTER TABLE `user_meetup`
  ADD CONSTRAINT `user_meetup_communityid_id_3d82143a_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_meetup_created_by_id_152709b2_fk_user_user_userid` FOREIGN KEY (`created_by_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_meetup_member`
--
ALTER TABLE `user_meetup_member`
  ADD CONSTRAINT `user_meetup_member_meetupid_id_c6688f3d_fk_user_meetup_meetupid` FOREIGN KEY (`meetupid_id`) REFERENCES `user_meetup` (`meetupid`),
  ADD CONSTRAINT `user_meetup_member_userid_id_bad2efc0_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_payment`
--
ALTER TABLE `user_payment`
  ADD CONSTRAINT `user_payment_communityid_id_3d66d769_fk_user_comm` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_payment_userid_id_0ae0c1a4_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_post`
--
ALTER TABLE `user_post`
  ADD CONSTRAINT `user_post_communityid_id_23a1ebe6_fk_user_community_communityid` FOREIGN KEY (`communityid_id`) REFERENCES `user_community` (`communityid`),
  ADD CONSTRAINT `user_post_userid_id_fc5d494d_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_story`
--
ALTER TABLE `user_story`
  ADD CONSTRAINT `user_story_userid_id_ce19b7c3_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_storyseen`
--
ALTER TABLE `user_storyseen`
  ADD CONSTRAINT `user_storyseen_storyid_id_92802e23_fk_user_story_storyid` FOREIGN KEY (`storyid_id`) REFERENCES `user_story` (`storyid`),
  ADD CONSTRAINT `user_storyseen_userid_id_aa78818c_fk_user_user_userid` FOREIGN KEY (`userid_id`) REFERENCES `user_user` (`userid`);

--
-- Constraints for table `user_subcategory`
--
ALTER TABLE `user_subcategory`
  ADD CONSTRAINT `user_subcategory_categoryid_id_30da2890_fk_user_cate` FOREIGN KEY (`categoryid_id`) REFERENCES `user_category` (`categoryid`);

--
-- Constraints for table `user_user`
--
ALTER TABLE `user_user`
  ADD CONSTRAINT `user_user_cityid_id_fe97d9ce_fk_user_city_cityid` FOREIGN KEY (`cityid_id`) REFERENCES `user_city` (`cityid`);

--
-- Constraints for table `user_usersettings`
--
ALTER TABLE `user_usersettings`
  ADD CONSTRAINT `user_usersettings_user_id_7af26f5c_fk_user_user_userid` FOREIGN KEY (`user_id`) REFERENCES `user_user` (`userid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

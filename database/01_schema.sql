-- Core IPS 4.6 Base Tables
SET FOREIGN_KEY_CHECKS = 0;
CREATE TABLE IF NOT EXISTS `core_sys_conf_settings` (
  `conf_key` varchar(255) NOT NULL,
  `conf_value` text DEFAULT NULL,
  `conf_default` text DEFAULT NULL,
  `conf_app` varchar(32) NOT NULL DEFAULT 'core',
  PRIMARY KEY (`conf_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `core_groups` (
  `g_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `g_title` varchar(255) NOT NULL,
  `g_prefix` varchar(255) DEFAULT '',
  `g_suffix` varchar(255) DEFAULT '',
  `g_is_supmod` tinyint(1) NOT NULL DEFAULT 0,
  `g_access_cp` tinyint(1) NOT NULL DEFAULT 0,
  `g_can_post` tinyint(1) NOT NULL DEFAULT 1,
  `g_view_board` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`g_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `core_members` (
  `member_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `member_group_id` int(10) UNSIGNED NOT NULL DEFAULT 3,
  `joined` int(10) UNSIGNED NOT NULL,
  `ip_address` varchar(46) NOT NULL DEFAULT '127.0.0.1',
  `member_posts` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `member_title` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `forums_forums` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(10) NOT NULL DEFAULT -1,
  `topics` mediumint(8) NOT NULL DEFAULT 0,
  `posts` mediumint(8) NOT NULL DEFAULT 0,
  `position` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `forums_topics` (
  `tid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `state` varchar(8) NOT NULL DEFAULT 'open',
  `posts` int(10) NOT NULL DEFAULT 0,
  `starter_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `start_date` int(10) UNSIGNED NOT NULL,
  `forum_id` int(10) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET FOREIGN_KEY_CHECKS = 1;

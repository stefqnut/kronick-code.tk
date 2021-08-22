INSERT INTO `core_groups` (`g_id`, `g_title`, `g_prefix`, `g_suffix`, `g_is_supmod`, `g_access_cp`, `g_can_post`, `g_view_board`) VALUES
(1, 'Validating', '<span style="color:#8c8c8c;">', '</span>', 0, 0, 0, 1),
(2, 'Guests', '<span style="color:#a0a0a0;">', '</span>', 0, 0, 0, 1),
(3, 'Members', '<span style="color:#4fc3f7;">', '</span>', 0, 0, 1, 1),
(4, 'Administrators', '<span style="color:#ff3366;font-weight:bold;text-shadow:0 0 8px rgba(255,51,102,0.6);">', '</span>', 1, 1, 1, 1),
(6, 'Global Moderators', '<span style="color:#00e676;font-weight:bold;text-shadow:0 0 8px rgba(0,230,118,0.5);">', '</span>', 1, 0, 1, 1),
(7, 'Developers', '<span style="color:#b388ff;font-weight:bold;text-shadow:0 0 8px rgba(179,136,255,0.5);">', '</span>', 0, 0, 1, 1),
(8, 'V.I.P / Contributors', '<span style="color:#ffd700;font-weight:bold;text-shadow:0 0 8px rgba(255,215,0,0.5);">', '</span>', 0, 0, 1, 1),
(11, 'Banned', '<span style="color:#555;text-decoration:line-through;">', '</span>', 0, 0, 0, 0);

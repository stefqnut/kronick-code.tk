<?php
require_once __DIR__ . '/constants.php';
require_once __DIR__ . '/conf_global.php';
class IPS_Kernel {
    public static function boot() {
        if (!file_exists(__DIR__ . '/conf_global.php')) {
            header('Location: /admin/install/');
            exit;
        }
    }
}
IPS_Kernel::boot();

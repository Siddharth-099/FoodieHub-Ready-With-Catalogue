<?php if (session_status() === PHP_SESSION_NONE) session_start();
unset($_SESSION['admin_id'], $_SESSION['admin_name']);
session_regenerate_id(true);
require_once __DIR__ . '/../includes/functions.php';
redirect(app_url('admin/login.php'));

<?php require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';
if (!isAdminLoggedIn() || $_SERVER['REQUEST_METHOD'] !== 'POST' || !verify_csrf()) redirect(app_url('admin/coupons/index.php'));
$id = (int)($_POST['coupon_id'] ?? 0);
if ($id > 0) {
    $s = $pdo->prepare('DELETE FROM coupons WHERE coupon_id=?');
    $s->execute([$id]);
}
redirect(app_url('admin/coupons/index.php?deleted=1'));

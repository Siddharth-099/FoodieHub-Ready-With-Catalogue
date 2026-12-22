<?php
require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';
if (!isAdminLoggedIn()) redirect(app_url('admin/login.php'));
$orderId = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare('SELECT * FROM orders WHERE order_id=?');
$s->execute([$orderId]);
$order = $s->fetch();
if (!$order) redirect(app_url('admin/orders/index.php'));
$statuses = ['pending', 'confirmed', 'preparing', 'out_for_delivery', 'delivered', 'cancelled'];
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) $error = 'Session expired. Refresh and try again.';
    else {
        $new = $_POST['order_status'] ?? '';
        if (!in_array($new, $statuses, true)) $error = 'Invalid order status.';
        else {
            $u = $pdo->prepare('UPDATE orders SET order_status=? WHERE order_id=?');
            $u->execute([$new, $orderId]);
            redirect(app_url('admin/orders/index.php?updated=1'));
        }
    }
}
$pageTitle = 'Update Order Status';
require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php'; ?><div class="dashboard-heading">
    <div>
        <h2>Update Order Status</h2>
        <p>Change the current status of this order.</p>
    </div><a href="index.php" class="btn btn-dark">Back to orders</a>
</div>
<div class="table-card" style="max-width:650px;margin:auto">
    <h5 class="mb-4">Order #<?= $orderId ?></h5><?php if ($error): ?><div class="alert alert-danger"><?= clean($error) ?></div><?php endif; ?><p>Current status: <b><?= clean(ucwords(str_replace('_', ' ', $order['order_status']))) ?></b></p>
    <form method="post"><?= csrf_field() ?><label class="form-label">New status</label><select class="form-select mb-4" name="order_status"><?php foreach ($statuses as $v): ?><option value="<?= $v ?>" <?= $order['order_status'] === $v ? 'selected' : '' ?>><?= clean(ucwords(str_replace('_', ' ', $v))) ?></option><?php endforeach; ?></select><button class="btn btn-brand">Update status</button></form>
</div><?php require_once __DIR__ . '/../includes/footer.php'; ?>
<?php
$pageTitle = 'Add Coupon';
require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';
if (!isAdminLoggedIn()) redirect(app_url('admin/login.php'));
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    $code = strtoupper(trim($_POST['coupon_code'] ?? ''));
    $type = $_POST['discount_type'] ?? '';
    $value = (float)($_POST['discount_value'] ?? 0);
    $min = (float)($_POST['minimum_order'] ?? 0);
    $expiry = $_POST['expiry_date'] ?: null;
    $status = $_POST['status'] ?? 'active';
    if (!$code || !in_array($type, ['percentage', 'fixed'], true) || $value <= 0 || $min < 0 || ($type === 'percentage' && $value > 100) || !in_array($status, ['active', 'inactive'], true)) $error = 'Please enter valid coupon details.';
    else {
        try {
            $s = $pdo->prepare('INSERT INTO coupons(coupon_code,discount_type,discount_value,minimum_order,expiry_date,status) VALUES(?,?,?,?,?,?)');
            $s->execute([$code, $type, $value, $min, $expiry, $status]);
            redirect(app_url('admin/coupons/index.php?added=1'));
        } catch (PDOException $e) {
            $error = 'Coupon code already exists or could not be saved.';
        }
    }
}
?><?php require_once __DIR__ . '/../includes/header.php';
    require_once __DIR__ . '/../includes/sidebar.php'; ?><div class="dashboard-heading">
    <div>
        <h2>Add New Coupon</h2>
        <p>Create a discount offer for customers.</p>
    </div>
</div>
<div class="table-card" style="max-width:760px"><?php if ($error): ?><div class="alert alert-danger"><?= clean($error) ?></div><?php endif; ?><form method="post"><?= csrf_field() ?><label class="form-label">Coupon code</label><input class="form-control mb-3" name="coupon_code" placeholder="FOODIE20" required>
        <div class="row g-3">
            <div class="col-md-6"><label class="form-label">Discount type</label><select class="form-select" name="discount_type">
                    <option value="percentage">Percentage (%)</option>
                    <option value="fixed">Fixed amount (₹)</option>
                </select></div>
            <div class="col-md-6"><label class="form-label">Discount value</label><input class="form-control" type="number" min="0.01" step="0.01" name="discount_value" required></div>
            <div class="col-md-6"><label class="form-label">Minimum order</label><input class="form-control" type="number" min="0" step="0.01" name="minimum_order" value="0"></div>
            <div class="col-md-6"><label class="form-label">Expiry date</label><input class="form-control" type="date" name="expiry_date" min="<?= date('Y-m-d') ?>"></div>
            <div class="col-md-6"><label class="form-label">Status</label><select class="form-select" name="status">
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select></div>
        </div><button class="btn btn-brand mt-4">Save coupon</button> <a class="btn btn-secondary mt-4" href="index.php">Cancel</a>
    </form>
</div><?php require_once __DIR__ . '/../includes/footer.php'; ?>
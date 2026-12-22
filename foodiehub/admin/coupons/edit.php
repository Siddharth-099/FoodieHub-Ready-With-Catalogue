<?php $pageTitle = 'Edit Coupon';
require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';
if (!isAdminLoggedIn()) redirect(app_url('admin/login.php'));
$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare('SELECT * FROM coupons WHERE coupon_id=?');
$s->execute([$id]);
$c = $s->fetch();
if (!$c) redirect(app_url('admin/coupons/index.php'));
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
            $u = $pdo->prepare('UPDATE coupons SET coupon_code=?,discount_type=?,discount_value=?,minimum_order=?,expiry_date=?,status=? WHERE coupon_id=?');
            $u->execute([$code, $type, $value, $min, $expiry, $status, $id]);
            redirect(app_url('admin/coupons/index.php?updated=1'));
        } catch (PDOException $e) {
            $error = 'Coupon code already exists or could not be updated.';
        }
    }
} ?><?php require_once __DIR__ . '/../includes/header.php';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            require_once __DIR__ . '/../includes/sidebar.php'; ?><div class="dashboard-heading">
    <div>
        <h2>Edit Coupon</h2>
        <p>Update this discount offer.</p>
    </div>
</div>
<div class="table-card" style="max-width:760px"><?php if ($error): ?><div class="alert alert-danger"><?= clean($error) ?></div><?php endif; ?><form method="post"><?= csrf_field() ?><label class="form-label">Coupon code</label><input class="form-control mb-3" name="coupon_code" value="<?= clean($c['coupon_code']) ?>" required>
        <div class="row g-3">
            <div class="col-md-6"><label class="form-label">Discount type</label><select class="form-select" name="discount_type">
                    <option value="percentage" <?= $c['discount_type'] === 'percentage' ? 'selected' : '' ?>>Percentage</option>
                    <option value="fixed" <?= $c['discount_type'] === 'fixed' ? 'selected' : '' ?>>Fixed amount</option>
                </select></div>
            <div class="col-md-6"><label class="form-label">Discount value</label><input class="form-control" type="number" min="0.01" step="0.01" name="discount_value" value="<?= clean($c['discount_value']) ?>" required></div>
            <div class="col-md-6"><label class="form-label">Minimum order</label><input class="form-control" type="number" min="0" step="0.01" name="minimum_order" value="<?= clean($c['minimum_order']) ?>"></div>
            <div class="col-md-6"><label class="form-label">Expiry date</label><input class="form-control" type="date" name="expiry_date" value="<?= clean($c['expiry_date'] ?? '') ?>"></div>
            <div class="col-md-6"><label class="form-label">Status</label><select class="form-select" name="status">
                    <option value="active" <?= $c['status'] === 'active' ? 'selected' : '' ?>>Active</option>
                    <option value="inactive" <?= $c['status'] === 'inactive' ? 'selected' : '' ?>>Inactive</option>
                </select></div>
        </div><button class="btn btn-brand mt-4">Update coupon</button> <a class="btn btn-secondary mt-4" href="index.php">Cancel</a>
    </form>
</div><?php require_once __DIR__ . '/../includes/footer.php'; ?>
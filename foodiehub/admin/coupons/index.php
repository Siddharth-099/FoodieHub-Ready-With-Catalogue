<?php

$pageTitle = 'Coupon Management';
require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

$search = trim($_GET['search'] ?? '');

if ($search !== '') {
    $stmt = $pdo->prepare("
        SELECT * FROM coupons
        WHERE coupon_code LIKE :search
        ORDER BY coupon_id DESC
    ");
    $stmt->execute(['search' => "%$search%"]);
} else {
    $stmt = $pdo->query("
        SELECT * FROM coupons
        ORDER BY coupon_id DESC
    ");
}

$coupons = $stmt->fetchAll(PDO::FETCH_ASSOC);

$totalCoupons = count($coupons);

$pageTitle = "Coupon Management";

?>

<div class="dashboard-heading">
    <div>
        <h2>Coupon Management</h2>
        <p>Manage discount coupons of FoodieHub.</p>
    </div>

    <a href="add.php" class="btn btn-danger">
        <i class="fa-solid fa-plus"></i> Add New Coupon
    </a>
</div>

<div class="table-card">

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>
            <h5>All Coupons</h5>
            <p class="text-muted mb-0">
                Total Coupons: <?= $totalCoupons ?>
            </p>
        </div>

        <form method="GET" class="d-flex">
            <input type="text"
                name="search"
                class="form-control"
                placeholder="Search coupon..."
                value="<?= clean($search) ?>">

            <button class="btn btn-dark ms-2">
                <i class="fa-solid fa-search"></i>
            </button>
        </form>

    </div>

    <div class="table-responsive">

        <table class="table align-middle">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Coupon Code</th>
                    <th>Discount Type</th>
                    <th>Discount Value</th>
                    <th>Minimum Order</th>
                    <th>Expiry Date</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

                <?php if (empty($coupons)): ?>

                    <tr>
                        <td colspan="8" class="text-center py-5">
                            <i class="fa-solid fa-ticket fa-3x text-muted"></i>
                            <h5 class="mt-3">No Coupons Found</h5>
                            <p class="text-muted">Add your first coupon.</p>
                        </td>
                    </tr>

                <?php else: ?>

                    <?php foreach ($coupons as $coupon): ?>

                        <tr>

                            <td>#<?= (int)$coupon['coupon_id'] ?></td>

                            <td>
                                <strong><?= clean($coupon['coupon_code']) ?></strong>
                            </td>

                            <td><?= clean(ucfirst($coupon['discount_type'])) ?></td>

                            <td>
                                <?php if ($coupon['discount_type'] === 'percentage'): ?>
                                    <?= number_format((float)$coupon['discount_value'], 2) ?>%
                                <?php else: ?>
                                    ₹<?= number_format((float)$coupon['discount_value'], 2) ?>
                                <?php endif; ?>
                            </td>

                            <td>
                                ₹<?= number_format((float)$coupon['minimum_order'], 2) ?>
                            </td>

                            <td>
                                <?= $coupon['expiry_date']
                                    ? date('d M Y', strtotime($coupon['expiry_date']))
                                    : 'No Expiry' ?>
                            </td>

                            <td>
                                <?php if ($coupon['status'] === 'active'): ?>
                                    <span class="badge bg-success">Active</span>
                                <?php else: ?>
                                    <span class="badge bg-danger">Inactive</span>
                                <?php endif; ?>
                            </td>

                            <td>

                                <div class="d-flex gap-2">

                                    <a href="edit.php?id=<?= (int)$coupon['coupon_id'] ?>"
                                        class="btn btn-primary btn-sm">
                                        <i class="fa-solid fa-pen"></i>
                                    </a>

                                    <form method="POST" action="delete.php"
                                        onsubmit="return confirm('Delete this coupon?');">

                                        <?= csrf_field() ?>
                                        <input type="hidden" name="coupon_id"
                                            value="<?= (int)$coupon['coupon_id'] ?>">

                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="fa-solid fa-trash"></i>
                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    <?php endforeach; ?>

                <?php endif; ?>

            </tbody>

        </table>

    </div>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
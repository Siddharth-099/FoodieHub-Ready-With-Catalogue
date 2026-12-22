<?php $pageTitle = 'Payment Management';
require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';
$q = trim($_GET['search'] ?? '');
$status = $_GET['status'] ?? '';
$sql = "SELECT p.*,o.order_id,u.full_name,u.email FROM payments p JOIN orders o ON o.order_id=p.order_id JOIN users u ON u.user_id=o.user_id WHERE 1=1";
$args = [];
if ($q !== '') {
    $sql .= ' AND (CAST(p.payment_id AS CHAR) LIKE ? OR CAST(o.order_id AS CHAR) LIKE ? OR u.full_name LIKE ? OR p.transaction_id LIKE ?)';
    $v = "%$q%";
    $args = [$v, $v, $v, $v];
}
if (in_array($status, ['pending', 'success', 'failed'], true)) {
    $sql .= ' AND p.payment_status=?';
    $args[] = $status;
}
$sql .= ' ORDER BY p.payment_id DESC';
$s = $pdo->prepare($sql);
$s->execute($args);
$rows = $s->fetchAll(); ?><div class="dashboard-heading">
    <div>
        <h2>Payment Management</h2>
        <p>Review customer payments and transaction status.</p>
    </div>
</div>
<div class="table-card">
    <form class="row g-2 mb-4">
        <div class="col-md-7"><input class="form-control" name="search" value="<?= clean($q) ?>" placeholder="Search payment, order or customer"></div>
        <div class="col-md-3"><select class="form-select" name="status">
                <option value="">All statuses</option><?php foreach (['pending', 'success', 'failed'] as $v): ?><option value="<?= $v ?>" <?= $status === $v ? 'selected' : '' ?>><?= ucfirst($v) ?></option><?php endforeach; ?>
            </select></div>
        <div class="col-md-2"><button class="btn btn-dark w-100">Filter</button></div>
    </form>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr>
                    <th>Payment</th>
                    <th>Order</th>
                    <th>Customer</th>
                    <th>Method</th>
                    <th>Transaction</th>
                    <th>Amount</th>
                    <th>Status</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody><?php foreach ($rows as $r): ?><tr>
                        <td>#<?= (int)$r['payment_id'] ?></td>
                        <td><a href="<?= app_url('admin/orders/details.php?id=' . (int)$r['order_id']) ?>">#<?= (int)$r['order_id'] ?></a></td>
                        <td><?= clean($r['full_name']) ?><small class="d-block text-secondary"><?= clean($r['email']) ?></small></td>
                        <td><?= strtoupper(clean($r['payment_method'])) ?></td>
                        <td><?= clean($r['transaction_id'] ?? '—') ?></td>
                        <td><?= formatPrice($r['amount']) ?></td>
                        <td><span class="badge <?= $r['payment_status'] === 'success' ? 'bg-success' : ($r['payment_status'] === 'failed' ? 'bg-danger' : 'bg-warning text-dark') ?>"><?= clean(ucfirst($r['payment_status'])) ?></span></td>
                        <td><?= date('d M Y', strtotime($r['created_at'])) ?></td>
                    </tr><?php endforeach; ?><?php if (!$rows): ?><tr>
                        <td colspan="8" class="text-center py-5">No payments found.</td>
                    </tr><?php endif; ?></tbody>
        </table>
    </div>
</div><?php require_once __DIR__ . '/../includes/footer.php'; ?>
<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare('SELECT * FROM orders WHERE order_id=? AND user_id=?');
$s->execute([$id, getUserId()]);
$o = $s->fetch();
if (!$o) redirect(app_url('user/my-orders.php'));
$steps = ['pending' => 'Order received', 'confirmed' => 'Confirmed', 'preparing' => 'Preparing your food', 'out_for_delivery' => 'Out for delivery', 'delivered' => 'Delivered'];
$pageTitle = 'Track order #' . $id;
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">We’ll keep you posted</div>
        <h1>Track order #<?= $id ?></h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="content-card p-4 mx-auto" style="max-width:760px">
            <h4 class="fw-bold">Current status: <?= clean(ucwords(str_replace('_', ' ', $o['order_status']))) ?></h4><?php if ($o['order_status'] === 'cancelled'): ?><div class="alert alert-danger mt-3">This order has been cancelled.</div><?php else: ?><div class="mt-4"><?php $sequence = array_keys($steps);
                                                                                                                                                                                                                                                                        $current = array_search($o['order_status'], $sequence, true);
                                                                                                                                                                                                                                                                        foreach ($steps as $key => $label): $idx = array_search($key, $sequence, true); ?><div class="d-flex gap-3 align-items-center py-3">
                            <div class="rounded-circle d-grid" style="width:38px;height:38px;place-items:center;background:<?= $current !== false && $idx <= $current ? '#e5f5eb' : '#f1f1f1' ?>;color:<?= $current !== false && $idx <= $current ? '#21834a' : '#999' ?>"><i class="fa-solid fa-check"></i></div>
                            <div class="fw-bold <?= $current !== false && $idx <= $current ? '' : 'text-secondary' ?>"><?= $label ?></div>
                        </div><?php endforeach; ?></div><?php endif; ?><p class="text-secondary small mt-3">Status updates are provided by the restaurant/admin. Delivery estimates may vary.</p>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
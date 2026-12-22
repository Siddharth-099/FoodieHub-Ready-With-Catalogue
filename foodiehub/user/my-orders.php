<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$s = $pdo->prepare('SELECT o.*,p.payment_method,p.payment_status FROM orders o LEFT JOIN payments p ON p.order_id=o.order_id WHERE o.user_id=? ORDER BY o.order_id DESC');
$s->execute([getUserId()]);
$rows = $s->fetchAll();
$pageTitle = 'My orders | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Every bite, accounted for</div>
        <h1>My orders</h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="content-card p-3 p-lg-4">
            <h4 class="fw-bold mb-4">Order history</h4><?php foreach ($rows as $o): ?><div class="d-flex flex-wrap justify-content-between align-items-center border-bottom py-3 gap-3">
                    <div><b>Order #<?= (int)$o['order_id'] ?></b>
                        <div class="small text-secondary"><?= date('d M Y, h:i A', strtotime($o['created_at'])) ?> · <?= clean(strtoupper($o['payment_method'] ?? 'N/A')) ?></div>
                    </div>
                    <div><b><?= formatPrice($o['final_amount']) ?></b>
                        <div class="small text-secondary"><?= clean(ucwords(str_replace('_', ' ', $o['order_status']))) ?></div>
                    </div><a class="btn btn-outline-dark btn-sm" href="<?= app_url('user/order-details.php?id=' . (int)$o['order_id']) ?>">Details</a>
                </div><?php endforeach; ?><?php if (!$rows): ?><div class="empty-state"><i class="fa-solid fa-receipt"></i>
                    <h4>No orders yet</h4>
                    <p>Your future favourites will show up here.</p><a class="btn btn-brand" href="<?= app_url('restaurants/index.php') ?>">Find food</a>
                </div><?php endif; ?>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
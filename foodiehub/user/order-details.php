<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare('SELECT o.*,a.full_address,a.city,a.pincode,p.payment_method,p.payment_status FROM orders o JOIN addresses a ON a.address_id=o.address_id LEFT JOIN payments p ON p.order_id=o.order_id WHERE o.order_id=? AND o.user_id=?');
$s->execute([$id, getUserId()]);
$o = $s->fetch();
if (!$o) redirect(app_url('user/my-orders.php'));
$s = $pdo->prepare('SELECT oi.*,p.product_name,p.product_image FROM order_items oi JOIN products p ON p.product_id=oi.product_id WHERE oi.order_id=?');
$s->execute([$id]);
$items = $s->fetchAll();
$pageTitle = 'Order #' . $id . ' | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Order details</div>
        <h1>Order #<?= $id ?></h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-8">
                <div class="content-card p-4">
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold">Items</h4><span class="status-pill"><?= clean(ucwords(str_replace('_', ' ', $o['order_status']))) ?></span>
                    </div><?php foreach ($items as $it): ?><div class="d-flex align-items-center gap-3 border-bottom py-3"><img src="<?= media_url($it['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" style="width:65px;height:60px;object-fit:cover;border-radius:10px">
                            <div class="flex-grow-1"><b><?= clean($it['product_name']) ?></b>
                                <div class="small text-secondary">Qty <?= (int)$it['quantity'] ?></div>
                            </div><b><?= formatPrice($it['subtotal']) ?></b>
                        </div><?php endforeach; ?>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="checkout-summary">
                    <h5 class="fw-bold">Summary</h5>
                    <p class="text-secondary small">Delivery to<br><?= clean($o['full_address']) ?>, <?= clean($o['city']) ?> <?= clean($o['pincode']) ?></p>
                    <hr>
                    <div class="d-flex justify-content-between"><span>Items</span><b><?= formatPrice($o['total_amount']) ?></b></div>
                    <div class="d-flex justify-content-between mt-2"><span>Delivery</span><b><?= formatPrice($o['delivery_charge']) ?></b></div>
                    <hr>
                    <div class="d-flex justify-content-between fs-5"><b>Total</b><b><?= formatPrice($o['final_amount']) ?></b></div>
                    <p class="small text-secondary mt-3 mb-0">Payment: <?= clean(strtoupper($o['payment_method'] ?? '')) ?> · <?= clean($o['payment_status'] ?? '') ?></p><a class="btn btn-brand w-100 mt-3" href="<?= app_url('user/track-order.php?id=' . $id) ?>">Track order</a>
                </div>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
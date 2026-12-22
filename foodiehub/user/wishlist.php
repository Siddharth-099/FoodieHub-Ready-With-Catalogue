<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$uid = getUserId();
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    $pid = (int)($_POST['product_id'] ?? 0);
    if (($_POST['action'] ?? 'remove') === 'add') {
        $d = $pdo->prepare('INSERT IGNORE INTO wishlist(user_id,product_id) SELECT ?,product_id FROM products WHERE product_id=?');
        $d->execute([$uid, $pid]);
    } else {
        $d = $pdo->prepare('DELETE FROM wishlist WHERE user_id=? AND product_id=?');
        $d->execute([$uid, $pid]);
    }
}
$s = $pdo->prepare('SELECT p.*,r.restaurant_name FROM wishlist w JOIN products p ON p.product_id=w.product_id JOIN restaurants r ON r.restaurant_id=p.restaurant_id WHERE w.user_id=? ORDER BY w.wishlist_id DESC');
$s->execute([$uid]);
$rows = $s->fetchAll();
$pageTitle = 'My wishlist | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Saved for later</div>
        <h1>Your wishlist</h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row g-4"><?php foreach ($rows as $p): ?><div class="col-sm-6 col-lg-3">
                    <div class="food-card"><img src="<?= media_url($p['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'">
                        <div class="card-body">
                            <h5><?= clean($p['product_name']) ?></h5>
                            <p class="small text-secondary"><?= clean($p['restaurant_name']) ?></p>
                            <div class="d-flex justify-content-between"><b><?= formatPrice($p['price']) ?></b>
                                <form method="post"><?= csrf_field() ?><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><input type="hidden" name="action" value="remove"><button class="btn btn-sm btn-outline-danger">Remove</button></form>
                            </div>
                        </div>
                    </div>
                </div><?php endforeach; ?><?php if (!$rows): ?><div class="empty-state"><i class="fa-regular fa-heart"></i>
                    <h4>Your wishlist is empty</h4><a href="<?= app_url('search.php') ?>" class="btn btn-brand">Explore dishes</a>
                </div><?php endif; ?></div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
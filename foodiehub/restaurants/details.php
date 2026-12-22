<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare("SELECT * FROM restaurants WHERE restaurant_id=? AND status='active'");
$s->execute([$id]);
$r = $s->fetch();
if (!$r) {
    http_response_code(404);
    $pageTitle = 'Restaurant not found';
    require __DIR__ . '/../includes/header.php';
    echo '<div class="container section-space"><h2>Restaurant not found</h2><a href="' . app_url('restaurants/index.php') . '">Browse restaurants</a></div>';
    require __DIR__ . '/../includes/footer.php';
    exit;
}
$s = $pdo->prepare("SELECT p.*,c.category_name FROM products p JOIN categories c ON c.category_id=p.category_id WHERE p.restaurant_id=? AND p.is_available=1 AND c.status='active' ORDER BY c.category_name,p.product_name");
$s->execute([$id]);
$items = $s->fetchAll();
$pageTitle = $r['restaurant_name'] . ' | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="row align-items-center g-4">
            <div class="col-md-4"><img class="w-100 rounded-4" style="height:230px;object-fit:cover" src="<?= media_url($r['image'] ?? '', 'uploads/restaurants/logos') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'"></div>
            <div class="col-md-8">
                <div class="eyebrow">Restaurant</div>
                <h1><?= clean($r['restaurant_name']) ?></h1>
                <p class="text-secondary"><?= clean($r['description'] ?? '') ?></p><span class="me-3">★ <?= clean($r['rating']) ?> rating</span><span class="me-3"><i class="fa-regular fa-clock"></i> <?= clean($r['delivery_time'] ?? '') ?></span><span><i class="fa-solid fa-location-dot"></i> <?= clean($r['city'] ?? '') ?></span>
            </div>
        </div>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <h2 class="section-title mb-4">Menu</h2>
        <div class="row g-4"><?php foreach ($items as $p): ?><div class="col-md-6 col-lg-4">
                    <div class="food-card"><a href="<?= app_url('foods/details.php?id=' . (int)$p['product_id']) ?>"><img src="<?= media_url($p['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'"></a>
                        <div class="card-body"><span class="tag"><?= clean($p['category_name']) ?></span>
                            <h5 class="mt-2"><?= clean($p['product_name']) ?></h5>
                            <p class="text-secondary small"><?= clean($p['description'] ?? '') ?></p>
                            <div class="d-flex justify-content-between align-items-center"><span class="price"><?= formatPrice((float)$p['price'] * (1 - (float)$p['discount'] / 100)) ?></span>
                                <form method="post" action="<?= app_url('cart/add.php') ?>"><?= csrf_field() ?><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><button class="btn btn-brand">Add <i class="fa-solid fa-plus"></i></button></form>
                            </div>
                        </div>
                    </div>
                </div><?php endforeach; ?><?php if (!$items): ?><div class="empty-state">This restaurant has not published its menu yet.</div><?php endif; ?></div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
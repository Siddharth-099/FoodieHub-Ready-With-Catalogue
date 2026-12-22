<?php require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/functions.php';
$q = trim($_GET['q'] ?? '');
$cat = (int)($_GET['category'] ?? 0);
$sql = "SELECT p.*,r.restaurant_name,c.category_name FROM products p JOIN restaurants r ON r.restaurant_id=p.restaurant_id JOIN categories c ON c.category_id=p.category_id WHERE p.is_available=1 AND r.status='active'";
$args = [];
if ($q !== '') {
    $sql .= ' AND (p.product_name LIKE ? OR p.description LIKE ? OR r.restaurant_name LIKE ? OR c.category_name LIKE ?)';
    $v = "%$q%";
    $args = [$v, $v, $v, $v];
}
if ($cat) {
    $sql .= ' AND p.category_id=?';
    $args[] = $cat;
}
$sql .= ' ORDER BY p.product_id DESC';
$s = $pdo->prepare($sql);
$s->execute($args);
$rows = $s->fetchAll();
$pageTitle = 'Search food | FoodieHub';
require __DIR__ . '/includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Find something delicious</div>
        <h1>Explore the menu</h1>
        <form class="row g-2 mt-3">
            <div class="col-md-9"><input class="form-control" name="q" value="<?= clean($q) ?>" placeholder="Try pizza, pasta, burger..."></div>
            <div class="col-md-3"><button class="btn btn-brand w-100">Search</button></div>
        </form>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <p class="text-secondary mb-4"><?= count($rows) ?> item(s) found</p>
        <div class="row g-4"><?php foreach ($rows as $p): ?><div class="col-sm-6 col-lg-3">
                    <div class="food-card"><a href="<?= app_url('foods/details.php?id=' . (int)$p['product_id']) ?>"><img src="<?= media_url($p['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'"></a>
                        <div class="card-body"><small class="text-secondary"><?= clean($p['restaurant_name']) ?></small>
                            <h5 class="mt-1"><?= clean($p['product_name']) ?></h5>
                            <div class="d-flex justify-content-between align-items-center"><b><?= formatPrice((float)$p['price'] * (1 - (float)$p['discount'] / 100)) ?></b>
                                <form method="post" action="<?= app_url('cart/add.php') ?>"><?= csrf_field() ?><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><button class="btn btn-brand btn-sm">Add +</button></form>
                            </div>
                        </div>
                    </div>
                </div><?php endforeach; ?><?php if (!$rows): ?><div class="empty-state"><i class="fa-solid fa-magnifying-glass"></i>
                    <h4>No matching dishes</h4>
                    <p>Try another keyword or browse our restaurants.</p>
                </div><?php endif; ?></div>
    </div>
</section><?php require __DIR__ . '/includes/footer.php'; ?>
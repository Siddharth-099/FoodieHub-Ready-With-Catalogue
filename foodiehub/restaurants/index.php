<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
$q = trim($_GET['q'] ?? '');
$sql = "SELECT * FROM restaurants WHERE status='active'";
$params = [];
if ($q !== '') {
    $sql .= ' AND (restaurant_name LIKE ? OR city LIKE ? OR description LIKE ?)';
    $params = ["%$q%", "%$q%", "%$q%"];
}
$sql .= ' ORDER BY rating DESC, restaurant_id DESC';
$s = $pdo->prepare($sql);
$s->execute($params);
$rows = $s->fetchAll();
$pageTitle = 'Restaurants | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Good places, great plates</div>
        <h1>Find your next favourite</h1>
        <p class="text-secondary mb-0">Explore local restaurants and their menus.</p>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <form class="row g-2 mb-4">
            <div class="col-md-9"><input class="form-control" name="q" value="<?= clean($q) ?>" placeholder="Search restaurant or city"></div>
            <div class="col-md-3"><button class="btn btn-brand w-100">Search restaurants</button></div>
        </form>
        <div class="row g-4"><?php foreach ($rows as $r): ?><div class="col-md-6 col-lg-4"><a class="restaurant-card d-block text-dark" href="<?= app_url('restaurants/details.php?id=' . (int)$r['restaurant_id']) ?>"><img src="<?= media_url($r['image'] ?? '', 'uploads/restaurants/logos') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <h5><?= clean($r['restaurant_name']) ?></h5><span class="rating">★ <?= clean($r['rating']) ?></span>
                            </div>
                            <p class="text-secondary small"><?= clean($r['city'] ?? '') ?> · <?= clean($r['delivery_time'] ?? '') ?></p><span class="tag">Explore menu</span>
                        </div>
                    </a></div><?php endforeach; ?><?php if (!$rows): ?><div class="empty-state">No restaurants match your search yet.</div><?php endif; ?></div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
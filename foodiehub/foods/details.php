<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
$id = (int)($_GET['id'] ?? 0);
$s = $pdo->prepare("SELECT p.*,r.restaurant_name,c.category_name FROM products p JOIN restaurants r ON r.restaurant_id=p.restaurant_id JOIN categories c ON c.category_id=p.category_id WHERE p.product_id=? AND p.is_available=1 AND r.status='active'");
$s->execute([$id]);
$p = $s->fetch();
if (!$p) {
    http_response_code(404);
    $pageTitle = 'Food not found';
    require __DIR__ . '/../includes/header.php';
    echo '<div class="container section-space"><h2>Food item not found</h2></div>';
    require __DIR__ . '/../includes/footer.php';
    exit;
}
$pageTitle = $p['product_name'] . ' | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="section-space">
    <div class="container">
        <div class="row g-5 align-items-center">
            <div class="col-lg-6"><img class="food-detail-img" src="<?= media_url($p['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" alt="<?= clean($p['product_name']) ?>"></div>
            <div class="col-lg-6">
                <div class="eyebrow"><?= clean($p['category_name']) ?></div>
                <h1 class="section-title"><?= clean($p['product_name']) ?></h1>
                <p class="text-secondary">From <a class="text-danger" href="<?= app_url('restaurants/details.php?id=' . (int)$p['restaurant_id']) ?>"><?= clean($p['restaurant_name']) ?></a></p>
                <p class="text-secondary lh-lg"><?= clean($p['description'] ?? 'Freshly prepared and full of flavour.') ?></p>
                <div class="price fs-3 mb-4"><?= formatPrice((float)$p['price'] * (1 - (float)$p['discount'] / 100)) ?> <?php if ((float)$p['discount'] > 0): ?><small class="text-secondary text-decoration-line-through fs-6"><?= formatPrice($p['price']) ?></small><?php endif; ?></div>
                <form method="post" action="<?= app_url('cart/add.php') ?>" class="d-flex gap-3 align-items-center"><?= csrf_field() ?><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><input class="form-control" style="max-width:95px" type="number" min="1" max="20" name="quantity" value="1"><button class="btn btn-brand btn-lg">Add to cart <i class="fa-solid fa-bag-shopping ms-2"></i></button></form><?php if (isUserLoggedIn()): ?><form method="post" action="<?= app_url('user/wishlist.php') ?>" class="mt-3"><?= csrf_field() ?><input type="hidden" name="action" value="add"><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><button class="btn btn-outline-danger"><i class="fa-regular fa-heart me-2"></i>Save to wishlist</button></form><?php endif; ?>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
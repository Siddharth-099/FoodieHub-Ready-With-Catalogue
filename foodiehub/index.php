<?php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/functions.php';
$pageTitle = 'FoodieHub | Delicious food, delivered';
$categories = $pdo->query("SELECT * FROM categories WHERE status='active' ORDER BY category_id ASC LIMIT 18")->fetchAll();
$restaurants = $pdo->query("SELECT * FROM restaurants WHERE status='active' ORDER BY rating DESC, restaurant_id DESC LIMIT 15")->fetchAll();
$products = $pdo->query("SELECT p.*,r.restaurant_name,c.category_name FROM products p JOIN restaurants r ON r.restaurant_id=p.restaurant_id JOIN categories c ON c.category_id=p.category_id WHERE p.is_available=1 AND r.status='active' AND c.status='active' ORDER BY p.product_id DESC LIMIT 12")->fetchAll();
require __DIR__ . '/includes/header.php'; ?>
<section class="hero">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <div class="hero-kicker mb-3">Fresh cravings, happy moments</div>
                <h1>Your next favourite meal is <em>just a click away.</em></h1>
                <p class="my-4">Discover neighbourhood restaurants, explore delicious dishes and get the good stuff delivered right to your door.</p>
                <form action="<?= app_url('search.php') ?>" class="d-flex gap-2 bg-white p-2 rounded-pill shadow-sm" style="max-width:520px"><input class="form-control border-0" name="q" placeholder="Search pizza, burger, restaurant..." aria-label="Search food"><button class="btn btn-brand rounded-pill px-4"><i class="fa-solid fa-magnifying-glass me-2"></i>Explore</button></form>
                <div class="d-flex gap-4 mt-4 small text-secondary"><span><i class="fa-solid fa-circle-check text-success"></i> Local favourites</span><span><i class="fa-solid fa-truck-fast text-success"></i> Doorstep delivery</span></div>
            </div>
            <div class="col-lg-6">
                <div class="hero-art"><img src="<?= media_url($products[0]['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" alt="Delicious featured food"></div>
            </div>
        </div>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4">
            <div>
                <div class="eyebrow">What's on your mind?</div>
                <h2 class="section-title mb-0">Browse categories</h2>
            </div><a href="<?= app_url('search.php') ?>" class="text-danger fw-bold">See all <i class="fa-solid fa-arrow-right"></i></a>
        </div>
        <div class="row g-3"><?php if (!$categories): ?><div class="col-12 text-muted">Categories are coming soon.</div><?php endif;
                                                                                                                    foreach ($categories as $c): ?><div class="col-6 col-md-3 col-lg-2"><a class="category-card d-block text-center" href="<?= app_url('search.php?category=' . (int)$c['category_id']) ?>"><img src="<?= media_url($c['category_image'] ?? '', 'uploads/categories') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" alt="">
                        <h6><?= clean($c['category_name']) ?></h6>
                    </a></div><?php endforeach; ?></div>
    </div>
</section>
<section class="section-space pt-0">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4">
            <div>
                <div class="eyebrow">Handpicked for you</div>
                <h2 class="section-title mb-0">Popular near you</h2>
            </div><a href="<?= app_url('restaurants/index.php') ?>" class="text-danger fw-bold">All restaurants <i class="fa-solid fa-arrow-right"></i></a>
        </div>
        <div class="row g-4"><?php if (!$restaurants): ?><div class="col-12 text-muted">Restaurants will appear here once added by the admin.</div><?php endif;
                                                                                                                                                foreach ($restaurants as $r): ?><div class="col-md-6 col-lg-4"><a class="restaurant-card d-block text-dark" href="<?= app_url('restaurants/details.php?id=' . (int)$r['restaurant_id']) ?>"><img src="<?= media_url($r['image'] ?? '', 'uploads/restaurants/logos') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" alt="<?= clean($r['restaurant_name']) ?>">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <h5><?= clean($r['restaurant_name']) ?></h5><span class="rating"><i class="fa-solid fa-star"></i> <?= clean($r['rating']) ?></span>
                            </div>
                            <p class="text-secondary small mb-1"><?= clean($r['city'] ?? '') ?> · <?= clean($r['delivery_time'] ?? 'Delivery') ?></p><span class="tag">View menu</span>
                        </div>
                    </a></div><?php endforeach; ?></div>
    </div>
</section>
<section class="section-space pt-0">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4">
            <div>
                <div class="eyebrow">Made to satisfy</div>
                <h2 class="section-title mb-0">Customer favourites</h2>
            </div><a href="<?= app_url('search.php') ?>" class="text-danger fw-bold">Explore menu <i class="fa-solid fa-arrow-right"></i></a>
        </div>
        <div class="row g-4"><?php if (!$products): ?><div class="col-12 text-muted">Food items will appear here when restaurants add their menus.</div><?php endif;
                                                                                                                                                    foreach ($products as $p): ?><div class="col-sm-6 col-lg-3">
                    <div class="food-card"><a href="<?= app_url('foods/details.php?id=' . (int)$p['product_id']) ?>"><img src="<?= media_url($p['product_image'] ?? '', 'uploads/products') ?>" onerror="this.src='<?= app_url('assets/images/food/placeholder.svg') ?>'" alt="<?= clean($p['product_name']) ?>"></a>
                        <div class="card-body">
                            <div class="small text-secondary mb-1"><?= clean($p['restaurant_name']) ?></div>
                            <h5><?= clean($p['product_name']) ?></h5>
                            <div class="d-flex justify-content-between align-items-center mt-3"><span class="price"><?= formatPrice($p['price'] * (1 - (float)$p['discount'] / 100)) ?></span>
                                <form method="post" action="<?= app_url('cart/add.php') ?>"><?= csrf_field() ?><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><input type="hidden" name="quantity" value="1"><button class="btn btn-brand rounded-circle" title="Add to cart"><i class="fa-solid fa-plus"></i></button></form>
                            </div>
                        </div>
                    </div>
                </div><?php endforeach; ?></div>
    </div>
</section>
<section class="container">
    <div class="feature-strip row align-items-center g-3">
        <div class="col-md-4"><i class="fa-solid fa-bowl-food"></i>
            <h5 class="mt-2">A menu worth exploring</h5>
            <p class="small text-white-50 mb-0">From comfort classics to new discoveries.</p>
        </div>
        <div class="col-md-4"><i class="fa-solid fa-location-dot"></i>
            <h5 class="mt-2">Local places, real flavour</h5>
            <p class="small text-white-50 mb-0">Find restaurants around your neighbourhood.</p>
        </div>
        <div class="col-md-4"><i class="fa-solid fa-heart"></i>
            <h5 class="mt-2">Made for your cravings</h5>
            <p class="small text-white-50 mb-0">Save favourites and order with ease.</p>
        </div>
    </div>
</section>
<?php require __DIR__ . '/includes/footer.php'; ?>
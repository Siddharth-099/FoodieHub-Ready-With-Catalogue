<?php require_once __DIR__ . '/includes/functions.php';
$pageTitle = 'About FoodieHub';
require __DIR__ . '/includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">A little about us</div>
        <h1>Good food. Good people. Good moments.</h1>
        <p class="text-secondary">We make discovering local food simple and joyful.</p>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <div class="hero-art"><img src="<?= app_url('assets/images/food/placeholder.svg') ?>" alt="Food illustration"></div>
            </div>
            <div class="col-lg-6">
                <h2 class="section-title">Your neighbourhood, served fresh.</h2>
                <p class="text-secondary lh-lg">FoodieHub brings customers and local restaurants together in one easy place. Browse menus, choose what you love, and follow your order from checkout to your doorstep.</p>
                <p class="text-secondary lh-lg">Our goal is to make every order feel easy, transparent and satisfying while helping local food businesses reach more hungry customers.</p><a href="<?= app_url('restaurants/index.php') ?>" class="btn btn-brand">Explore restaurants</a>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/includes/footer.php'; ?>
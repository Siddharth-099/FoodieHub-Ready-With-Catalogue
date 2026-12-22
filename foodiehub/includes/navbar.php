<nav class="navbar navbar-expand-lg fh-nav sticky-top">
    <div class="container"><a class="navbar-brand fh-brand" href="<?= app_url('index.php') ?>">Foodie<span>Hub</span><small>GOOD FOOD, GOOD MOOD</small></a><button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#fhNav"><span class="navbar-toggler-icon"></span></button>
        <div class="collapse navbar-collapse" id="fhNav">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item"><a class="nav-link" href="<?= app_url('index.php') ?>">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="<?= app_url('restaurants/index.php') ?>">Restaurants</a></li>
                <li class="nav-item"><a class="nav-link" href="<?= app_url('about.php') ?>">About</a></li>
                <li class="nav-item"><a class="nav-link" href="<?= app_url('contact.php') ?>">Contact</a></li>
            </ul>
            <div class="d-flex align-items-center gap-2"><a class="nav-cart" href="<?= app_url('cart/index.php') ?>"><i class="fa-solid fa-bag-shopping"></i><span><?= cart_count() ?></span></a><?php if (isUserLoggedIn()): ?><a class="btn btn-dark btn-sm rounded-pill px-3" href="<?= app_url('user/profile.php') ?>">My Account</a><a class="btn btn-outline-secondary btn-sm rounded-pill" href="<?= app_url('auth/logout.php') ?>">Logout</a><?php else: ?><a class="btn btn-outline-dark btn-sm rounded-pill px-3" href="<?= app_url('auth/login.php') ?>">Log in</a><a class="btn btn-brand btn-sm rounded-pill px-3" href="<?= app_url('auth/register.php') ?>">Sign up</a><?php endif; ?></div>
        </div>
    </div>
</nav>
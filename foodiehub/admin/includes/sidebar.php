<aside class="admin-sidebar">
    <div class="sidebar-brand">
        <h3>Foodie<span>Hub</span></h3><small>ADMIN PANEL</small>
    </div>
    <div class="admin-profile">
        <div class="profile-icon"><i class="fa-solid fa-user-shield"></i></div>
        <div>
            <h6><?= clean($_SESSION['admin_name'] ?? 'Administrator') ?></h6><small>Administrator</small>
        </div>
    </div>
    <nav class="sidebar-nav">
        <p class="sidebar-heading">MAIN MENU</p><a class="sidebar-link" href="<?= app_url('admin/dashboard.php') ?>"><i class="fa-solid fa-gauge-high"></i>Dashboard</a>
        <p class="sidebar-heading">MANAGEMENT</p><a class="sidebar-link" href="<?= app_url('admin/categories/index.php') ?>"><i class="fa-solid fa-layer-group"></i>Categories</a><a class="sidebar-link" href="<?= app_url('admin/restaurants/index.php') ?>"><i class="fa-solid fa-store"></i>Restaurants</a><a class="sidebar-link" href="<?= app_url('admin/products/index.php') ?>"><i class="fa-solid fa-burger"></i>Food Products</a><a class="sidebar-link" href="<?= app_url('admin/orders/index.php') ?>"><i class="fa-solid fa-bag-shopping"></i>Orders</a><a class="sidebar-link" href="<?= app_url('admin/users/index.php') ?>"><i class="fa-solid fa-users"></i>Customers</a><a class="sidebar-link" href="<?= app_url('admin/payments/index.php') ?>"><i class="fa-solid fa-credit-card"></i>Payments</a><a class="sidebar-link" href="<?= app_url('admin/coupons/index.php') ?>"><i class="fa-solid fa-ticket"></i>Coupons</a>
        <p class="sidebar-heading">ACCOUNT</p><a class="sidebar-link" href="<?= app_url('admin/logout.php') ?>"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
    </nav>
</aside>
<main class="admin-main">
    <header class="admin-topbar">
        <h5 class="mb-0 fw-bold">Administration</h5><span><i class="fa-solid fa-circle-user"></i> <?= clean($_SESSION['admin_name'] ?? 'Admin') ?></span>
    </header>
    <div class="admin-content">
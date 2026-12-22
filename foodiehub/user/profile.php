<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$s = $pdo->prepare('SELECT * FROM users WHERE user_id=?');
$s->execute([getUserId()]);
$u = $s->fetch();
$msg = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    $name = trim($_POST['full_name'] ?? '');
    $phone = trim($_POST['phone'] ?? '');
    if ($name === '') $msg = 'Name is required.';
    else {
        try {
            $up = $pdo->prepare('UPDATE users SET full_name=?,phone=? WHERE user_id=?');
            $up->execute([$name, $phone ?: null, getUserId()]);
            $_SESSION['customer_name'] = $name;
            $u['full_name'] = $name;
            $u['phone'] = $phone;
            $msg = 'Profile updated successfully.';
        } catch (PDOException $e) {
            $msg = 'Phone number may already be used by another account.';
        }
    }
}
$pageTitle = 'My profile | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Your FoodieHub</div>
        <h1>My account</h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-3">
                <div class="content-card p-3 profile-menu"><a class="active" href="<?= app_url('user/profile.php') ?>">Profile</a><a href="<?= app_url('user/addresses.php') ?>">Addresses</a><a href="<?= app_url('user/my-orders.php') ?>">My orders</a><a href="<?= app_url('user/wishlist.php') ?>">Wishlist</a><a href="<?= app_url('auth/logout.php') ?>">Sign out</a></div>
            </div>
            <div class="col-lg-9">
                <div class="content-card p-4">
                    <h3 class="fw-bold">Personal information</h3><?php if ($msg): ?><div class="alert alert-info mt-3"><?= clean($msg) ?></div><?php endif; ?><form method="post" class="mt-4"><?= csrf_field() ?><label class="form-label">Full name</label><input class="form-control mb-3" name="full_name" value="<?= clean($u['full_name']) ?>" required><label class="form-label">Email address</label><input class="form-control mb-3" value="<?= clean($u['email']) ?>" disabled><label class="form-label">Phone</label><input class="form-control mb-4" name="phone" value="<?= clean($u['phone'] ?? '') ?>"><button class="btn btn-brand">Save changes</button></form>
                </div>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
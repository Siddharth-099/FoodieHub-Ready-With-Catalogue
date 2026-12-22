<?php require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
require_user();
$uid = getUserId();
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    $action = $_POST['action'] ?? 'save';
    if ($action === 'delete') {
        $s = $pdo->prepare('DELETE FROM addresses WHERE address_id=? AND user_id=?');
        $s->execute([(int)$_POST['address_id'], $uid]);
    } else {
        $full = trim($_POST['full_address'] ?? '');
        $city = trim($_POST['city'] ?? '');
        $pin = trim($_POST['pincode'] ?? '');
        $land = trim($_POST['landmark'] ?? '');
        if ($full === '' || $city === '' || !preg_match('/^[0-9]{5,10}$/', $pin)) $error = 'Enter address, city and a valid pincode.';
        else {
            $pdo->beginTransaction();
            if (!empty($_POST['is_default'])) {
                $x = $pdo->prepare('UPDATE addresses SET is_default=0 WHERE user_id=?');
                $x->execute([$uid]);
            }
            $x = $pdo->prepare('INSERT INTO addresses(user_id,full_address,city,pincode,landmark,is_default) VALUES(?,?,?,?,?,?)');
            $x->execute([$uid, $full, $city, $pin, $land, !empty($_POST['is_default']) ? 1 : 0]);
            $pdo->commit();
        }
    }
}
$s = $pdo->prepare('SELECT * FROM addresses WHERE user_id=? ORDER BY is_default DESC,address_id DESC');
$s->execute([$uid]);
$rows = $s->fetchAll();
$pageTitle = 'My addresses | FoodieHub';
require __DIR__ . '/../includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">Delivery made easy</div>
        <h1>Saved addresses</h1>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-7">
                <div class="content-card p-4">
                    <h4 class="fw-bold mb-3">Your addresses</h4><?php foreach ($rows as $a): ?><div class="border rounded-3 p-3 mb-3">
                            <div class="d-flex justify-content-between"><b><?= clean($a['city']) ?> <?= $a['is_default'] ? '<span class="tag">Default</span>' : '' ?></b>
                                <form method="post"><?= csrf_field() ?><input type="hidden" name="action" value="delete"><input type="hidden" name="address_id" value="<?= (int)$a['address_id'] ?>"><button class="btn btn-sm btn-outline-danger" data-confirm="Delete this address?">Remove</button></form>
                            </div>
                            <p class="text-secondary mb-0 mt-2"><?= clean($a['full_address']) ?><br><?= clean($a['pincode']) ?> · <?= clean($a['landmark'] ?? '') ?></p>
                        </div><?php endforeach; ?><?php if (!$rows): ?><p class="text-secondary">No saved addresses yet.</p><?php endif; ?>
                </div>
            </div>
            <div class="col-lg-5">
                <div class="content-card p-4">
                    <h4 class="fw-bold">Add an address</h4><?php if ($error): ?><div class="alert alert-danger"><?= clean($error) ?></div><?php endif; ?><form method="post"><?= csrf_field() ?><input type="hidden" name="action" value="save"><label class="form-label">Full address</label><textarea class="form-control mb-3" name="full_address" rows="3" required></textarea><label class="form-label">City</label><input class="form-control mb-3" name="city" required><label class="form-label">Pincode</label><input class="form-control mb-3" name="pincode" required><label class="form-label">Landmark (optional)</label><input class="form-control mb-3" name="landmark">
                        <div class="form-check mb-3"><input class="form-check-input" type="checkbox" name="is_default" value="1" id="def"><label class="form-check-label" for="def">Set as default</label></div><button class="btn btn-brand">Save address</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/../includes/footer.php'; ?>
<?php

session_start();

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';

if (!isset($_SESSION['admin_id'])) {
    redirect(app_url('admin/login.php'));
    exit;
}

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    header("Location: index.php");
    exit;
}

$userId = (int) $_GET['id'];

$stmt = $pdo->prepare("SELECT * FROM users WHERE user_id = ?");
$stmt->execute([$userId]);

$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user) {
    die("Customer not found!");
}

$pageTitle = "Customer Details";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Customer Details</h2>
        <p>View complete customer information.</p>
    </div>

    <a href="index.php" class="btn btn-secondary">
        Back to Customers
    </a>

</div>

<div class="table-card">

    <div class="text-center mb-4">

        <?php if (!empty($user['profile_image'])): ?>

            <img src="/<?= clean($user['profile_image']); ?>"
                 width="120"
                 height="120"
                 style="object-fit:cover;border-radius:50%;">

        <?php else: ?>

            <i class="fa-solid fa-circle-user fa-5x"></i>

        <?php endif; ?>

        <h3 class="mt-3">
            <?= clean($user['full_name']); ?>
        </h3>

    </div>

    <table class="table">

        <tr>
            <th>Customer ID</th>
            <td>#<?= $user['user_id']; ?></td>
        </tr>

        <tr>
            <th>Full Name</th>
            <td><?= clean($user['full_name']); ?></td>
        </tr>

        <tr>
            <th>Email</th>
            <td><?= clean($user['email']); ?></td>
        </tr>

        <tr>
            <th>Phone</th>
            <td><?= clean($user['phone'] ?? 'Not Available'); ?></td>
        </tr>

        <tr>
            <th>Status</th>
            <td><?= clean(ucfirst($user['status'])); ?></td>
        </tr>

        <tr>
            <th>Registered Date</th>
            <td><?= clean($user['created_at']); ?></td>
        </tr>

    </table>

    <a href="edit.php?id=<?= $userId; ?>"
       class="btn btn-primary">
        Edit Customer
    </a>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
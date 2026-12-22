<?php

require_once __DIR__ . '/../../config/database.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (!isset($_SESSION['admin_id'])) {
    redirect(app_url('admin/login.php'));
    exit;
}

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$id) {
    header("Location: index.php");
    exit;
}

$stmt = $pdo->prepare("
    SELECT * FROM restaurants
    WHERE restaurant_id = ?
");

$stmt->execute([$id]);

$restaurant = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$restaurant) {
    header("Location: index.php");
    exit;
}

$pageTitle = "Restaurant Details";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Restaurant Details</h2>
        <p>Complete restaurant information.</p>
    </div>

    <a href="index.php" class="btn btn-secondary">
        Back to Restaurants
    </a>

</div>


<div class="table-card">

    <div class="text-center mb-4">

        <?php if (!empty($restaurant['image'])): ?>

            <img
                src="<?= clean(media_url($restaurant['image'] ?? '', 'uploads/restaurants/logos')) ?>"
                width="150"
                height="150"
                style="object-fit:cover;border-radius:20px;"
                alt="Restaurant"
            >

        <?php else: ?>

            <i class="fa-solid fa-store fa-5x text-secondary"></i>

        <?php endif; ?>

        <h3 class="mt-3">
            <?= htmlspecialchars($restaurant['restaurant_name']); ?>
        </h3>

        <span class="badge bg-success">
            <?= htmlspecialchars(ucfirst($restaurant['status'])); ?>
        </span>

    </div>


    <table class="table table-bordered">

        <tr>
            <th>Restaurant ID</th>
            <td><?= $restaurant['restaurant_id']; ?></td>
        </tr>

        <tr>
            <th>Description</th>
            <td><?= htmlspecialchars($restaurant['description'] ?? 'N/A'); ?></td>
        </tr>

        <tr>
            <th>Address</th>
            <td><?= htmlspecialchars($restaurant['address'] ?? 'N/A'); ?></td>
        </tr>

        <tr>
            <th>City</th>
            <td><?= htmlspecialchars($restaurant['city'] ?? 'N/A'); ?></td>
        </tr>

        <tr>
            <th>Rating</th>
            <td>⭐ <?= number_format((float)$restaurant['rating'], 1); ?></td>
        </tr>

        <tr>
            <th>Delivery Time</th>
            <td><?= htmlspecialchars($restaurant['delivery_time'] ?? 'N/A'); ?></td>
        </tr>

        <tr>
            <th>Created Date</th>
            <td><?= htmlspecialchars($restaurant['created_at']); ?></td>
        </tr>

    </table>


    <a
        href="edit.php?id=<?= $restaurant['restaurant_id']; ?>"
        class="btn btn-primary"
    >
        <i class="fa-solid fa-pen"></i>
        Edit Restaurant
    </a>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
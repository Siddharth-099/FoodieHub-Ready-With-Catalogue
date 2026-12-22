<?php

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (!isset($_SESSION['admin_id'])) {
    redirect(app_url('admin/login.php'));
    exit;
}

$pageTitle = "Restaurant Management";

$search = trim($_GET['search'] ?? '');

if ($search !== '') {

    $stmt = $pdo->prepare("
        SELECT * FROM restaurants
        WHERE restaurant_name LIKE ?
        OR city LIKE ?
        ORDER BY restaurant_id DESC
    ");

    $stmt->execute(["%$search%", "%$search%"]);

} else {

    $stmt = $pdo->query("
        SELECT * FROM restaurants
        ORDER BY restaurant_id DESC
    ");

}

$restaurants = $stmt->fetchAll(PDO::FETCH_ASSOC);

$totalRestaurants = count($restaurants);

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Restaurant Management</h2>
        <p>Manage all restaurants available on FoodieHub.</p>
    </div>

    <a href="add.php" class="btn btn-danger">
        <i class="fa-solid fa-plus"></i>
        Add New Restaurant
    </a>

</div>

<?php if (isset($_SESSION['success'])): ?>

    <div class="alert alert-success">
        <?= htmlspecialchars($_SESSION['success']); ?>
    </div>

    <?php unset($_SESSION['success']); ?>

<?php endif; ?>

<?php if (isset($_SESSION['error'])): ?>

    <div class="alert alert-danger">
        <?= htmlspecialchars($_SESSION['error']); ?>
    </div>

    <?php unset($_SESSION['error']); ?>

<?php endif; ?>


<div class="table-card">

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div>

            <h5>All Restaurants</h5>

            <p class="text-muted">
                Total Restaurants: <?= $totalRestaurants; ?>
            </p>

        </div>

        <form method="GET" class="d-flex">

            <input
                type="text"
                name="search"
                class="form-control"
                placeholder="Search restaurant..."
                value="<?= htmlspecialchars($search); ?>"
            >

            <button class="btn btn-dark ms-2">
                <i class="fa-solid fa-search"></i>
            </button>

        </form>

    </div>


    <div class="table-responsive">

        <table class="table align-middle">

            <thead>

                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Restaurant</th>
                    <th>City</th>
                    <th>Rating</th>
                    <th>Delivery Time</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>

            </thead>

            <tbody>

                <?php if (empty($restaurants)): ?>

                    <tr>

                        <td colspan="8" class="text-center py-5">

                            <i class="fa-solid fa-store fa-3x text-secondary"></i>

                            <h5 class="mt-3">No Restaurants Found</h5>

                            <p>Add your first restaurant.</p>

                        </td>

                    </tr>

                <?php else: ?>

                    <?php foreach ($restaurants as $restaurant): ?>

                        <tr>

                            <td>
                                #<?= $restaurant['restaurant_id']; ?>
                            </td>

                            <td>

                                <?php if (!empty($restaurant['image'])): ?>

                                    <img
                                        src="<?= clean(media_url($restaurant['image'] ?? '', 'uploads/restaurants/logos')) ?>"
                                        width="60"
                                        height="60"
                                        style="object-fit:cover;border-radius:10px;"
                                        alt="Restaurant"
                                    >

                                <?php else: ?>

                                    <i class="fa-solid fa-store fa-2x text-secondary"></i>

                                <?php endif; ?>

                            </td>

                            <td>
                                <strong>
                                    <?= htmlspecialchars($restaurant['restaurant_name']); ?>
                                </strong>
                            </td>

                            <td>
                                <?= htmlspecialchars($restaurant['city'] ?? 'N/A'); ?>
                            </td>

                            <td>
                                ⭐ <?= number_format((float)$restaurant['rating'], 1); ?>
                            </td>

                            <td>
                                <?= htmlspecialchars($restaurant['delivery_time'] ?? 'N/A'); ?>
                            </td>

                            <td>

                                <?php if ($restaurant['status'] === 'active'): ?>

                                    <span class="badge bg-success">
                                        Active
                                    </span>

                                <?php else: ?>

                                    <span class="badge bg-danger">
                                        Inactive
                                    </span>

                                <?php endif; ?>

                            </td>

                            <td>

                                <a
                                    href="view.php?id=<?= $restaurant['restaurant_id']; ?>"
                                    class="btn btn-sm btn-info text-white"
                                    title="View"
                                >
                                    <i class="fa-solid fa-eye"></i>
                                </a>

                                <a
                                    href="edit.php?id=<?= $restaurant['restaurant_id']; ?>"
                                    class="btn btn-sm btn-primary"
                                    title="Edit"
                                >
                                    <i class="fa-solid fa-pen"></i>
                                </a>

                                <a
                                    href="delete.php?id=<?= $restaurant['restaurant_id']; ?>"
                                    class="btn btn-sm btn-danger"
                                    title="Delete"
                                >
                                    <i class="fa-solid fa-trash"></i>
                                </a>

                            </td>

                        </tr>

                    <?php endforeach; ?>

                <?php endif; ?>

            </tbody>

        </table>

    </div>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
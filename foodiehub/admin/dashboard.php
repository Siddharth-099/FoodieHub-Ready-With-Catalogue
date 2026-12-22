<?php

session_start();

require_once __DIR__ . '/../config/database.php';

require_once __DIR__ . '/../includes/functions.php';


if (!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Dashboard";

function getCount($pdo, $sql) {

    return (int) $pdo->query($sql)->fetchColumn();

}

$totalUsers = getCount($pdo, "SELECT COUNT(*) FROM users");

$totalRestaurants = getCount($pdo, "SELECT COUNT(*) FROM restaurants");

$totalProducts = getCount($pdo, "SELECT COUNT(*) FROM products");

$totalOrders = getCount($pdo, "SELECT COUNT(*) FROM orders");

$totalRevenue = getCount(
    $pdo,
    "SELECT COALESCE(SUM(amount), 0)
     FROM payments
     WHERE payment_status = 'success'"
);

$recentOrders = $pdo->query(
    "SELECT o.order_id, o.final_amount, o.order_status,
            o.created_at, u.full_name
     FROM orders o
     INNER JOIN users u ON o.user_id = u.user_id
     ORDER BY o.order_id DESC
     LIMIT 5"
)->fetchAll();

require_once __DIR__ . '/includes/header.php';

require_once __DIR__ . '/includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Dashboard Overview</h2>
        <p>Welcome back! Here's what's happening with FoodieHub.</p>
    </div>

</div>

<div class="row g-4">

    <div class="col-md-6 col-xl-3">

        <div class="stat-card">

            <div class="stat-icon icon-users">
                <i class="fa-solid fa-users"></i>
            </div>

            <div>
                <p>Total Customers</p>
                <h3><?= $totalUsers; ?></h3>
            </div>

        </div>

    </div>

    <div class="col-md-6 col-xl-3">

        <div class="stat-card">

            <div class="stat-icon icon-orders">
                <i class="fa-solid fa-bag-shopping"></i>
            </div>

            <div>
                <p>Total Orders</p>
                <h3><?= $totalOrders; ?></h3>
            </div>

        </div>

    </div>

    <div class="col-md-6 col-xl-3">

        <div class="stat-card">

            <div class="stat-icon icon-restaurants">
                <i class="fa-solid fa-store"></i>
            </div>

            <div>
                <p>Restaurants</p>
                <h3><?= $totalRestaurants; ?></h3>
            </div>

        </div>

    </div>

    <div class="col-md-6 col-xl-3">

        <div class="stat-card">

            <div class="stat-icon icon-products">
                <i class="fa-solid fa-burger"></i>
            </div>

            <div>
                <p>Food Products</p>
                <h3><?= $totalProducts; ?></h3>
            </div>

        </div>

    </div>

</div>

<div class="row mt-4">

    <div class="col-lg-4">

        <div class="revenue-card">

            <p>Total Successful Payments</p>

            <h2><?= formatPrice($totalRevenue); ?></h2>

            <span>
                <i class="fa-solid fa-wallet"></i>
                Received Payments
            </span>

        </div>

    </div>

    <div class="col-lg-8">

        <div class="table-card">

            <h5>Recent Orders</h5>

            <div class="table-responsive">

                <table class="table align-middle">

                    <thead>

                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>

                    </thead>

                    <tbody>

                        <?php if (empty($recentOrders)): ?>

                            <tr>
                                <td colspan="4" class="text-center">
                                    No orders available yet.
                                </td>
                            </tr>

                        <?php else: ?>

                            <?php foreach ($recentOrders as $order): ?>

                                <tr>

                                    <td>#<?= $order['order_id']; ?></td>

                                    <td><?= clean($order['full_name']); ?></td>

                                    <td><?= formatPrice($order['final_amount']); ?></td>

                                    <td>
                                        <span class="badge bg-secondary">
                                            <?= clean(ucwords(str_replace('_', ' ', $order['order_status']))); ?>
                                        </span>
                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        <?php endif; ?>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

<div class="mt-4">

    <div class="table-card">

        <h5>Quick Information</h5>

        <p class="text-muted mb-0">
            Your FoodieHub administration panel is ready.
            You can manage restaurants, food products, customers and orders.
        </p>

    </div>

</div>

<?php require_once __DIR__ . '/includes/footer.php'; ?>
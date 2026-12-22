<?php

$pageTitle = "Order Details";

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';
if (!isAdminLoggedIn()) redirect(app_url('admin/login.php'));

$orderId = (int)($_GET['id'] ?? 0);

if ($orderId <= 0) redirect(app_url('admin/orders/index.php'));

// Fetch order and customer
$stmt = $pdo->prepare("
    SELECT
        o.*,
        u.full_name,
        u.email,
        u.phone,
        a.full_address,
        a.city,
        a.pincode,
        a.landmark
    FROM orders o
    LEFT JOIN users u ON o.user_id = u.user_id
    LEFT JOIN addresses a ON o.address_id = a.address_id
    WHERE o.order_id = ?
");

$stmt->execute([$orderId]);

$order = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$order) redirect(app_url('admin/orders/index.php'));

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

// Fetch order products
$stmt = $pdo->prepare("
    SELECT
        oi.*,
        p.product_name,
        p.product_image
    FROM order_items oi
    LEFT JOIN products p ON oi.product_id = p.product_id
    WHERE oi.order_id = ?
");

$stmt->execute([$orderId]);

$items = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Fetch payment
$stmt = $pdo->prepare("
    SELECT *
    FROM payments
    WHERE order_id = ?
    ORDER BY payment_id DESC
");

$stmt->execute([$orderId]);

$payments = $stmt->fetchAll(PDO::FETCH_ASSOC);

?>

<div class="dashboard-heading">

    <div>
        <h2>Order Details</h2>
        <p>Complete information about this customer order.</p>
    </div>

    <a href="index.php" class="btn btn-dark">
        <i class="fa-solid fa-arrow-left"></i> Back to Orders
    </a>

</div>

<div class="row g-4">

    <div class="col-lg-6">

        <div class="table-card">

            <h5 class="mb-4">Customer Information</h5>

            <p><strong>Name:</strong>
                <?= clean($order['full_name'] ?? 'N/A'); ?>
            </p>

            <p><strong>Email:</strong>
                <?= clean($order['email'] ?? 'N/A'); ?>
            </p>

            <p><strong>Phone:</strong>
                <?= clean($order['phone'] ?? 'N/A'); ?>
            </p>

        </div>

    </div>

    <div class="col-lg-6">

        <div class="table-card">

            <h5 class="mb-4">Delivery Address</h5>

            <p>
                <?= clean($order['full_address'] ?? 'N/A'); ?>
            </p>

            <p><strong>City:</strong>
                <?= clean($order['city'] ?? 'N/A'); ?>
            </p>

            <p><strong>Pincode:</strong>
                <?= clean($order['pincode'] ?? 'N/A'); ?>
            </p>

            <p><strong>Landmark:</strong>
                <?= clean($order['landmark'] ?? 'N/A'); ?>
            </p>

        </div>

    </div>

</div>


<div class="table-card mt-4">

    <h5 class="mb-4">Ordered Products</h5>

    <div class="table-responsive">

        <table class="table align-middle">

            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
            </thead>

            <tbody>

                <?php if (empty($items)): ?>

                    <tr>
                        <td colspan="4" class="text-center">
                            No products found.
                        </td>
                    </tr>

                <?php else: ?>

                    <?php foreach ($items as $item): ?>

                        <tr>

                            <td>
                                <?= clean($item['product_name'] ?? 'Product unavailable'); ?>
                            </td>

                            <td>
                                ₹<?= number_format((float)$item['price'], 2); ?>
                            </td>

                            <td>
                                <?= (int)$item['quantity']; ?>
                            </td>

                            <td>
                                ₹<?= number_format((float)$item['subtotal'], 2); ?>
                            </td>

                        </tr>

                    <?php endforeach; ?>

                <?php endif; ?>

            </tbody>

        </table>

    </div>

</div>


<div class="row g-4 mt-2">

    <div class="col-lg-6">

        <div class="table-card">

            <h5 class="mb-4">Payment Information</h5>

            <?php if (empty($payments)): ?>

                <p class="text-muted">No payment information available.</p>

            <?php else: ?>

                <?php foreach ($payments as $payment): ?>

                    <hr>

                    <p>
                        <strong>Payment Method:</strong>
                        <?= clean(strtoupper($payment['payment_method'])); ?>
                    </p>

                    <p>
                        <strong>Transaction ID:</strong>
                        <?= clean($payment['transaction_id'] ?? 'N/A'); ?>
                    </p>

                    <p>
                        <strong>Amount:</strong>
                        ₹<?= number_format((float)$payment['amount'], 2); ?>
                    </p>

                    <p>
                        <strong>Payment Status:</strong>
                        <?= clean(ucfirst($payment['payment_status'])); ?>
                    </p>

                <?php endforeach; ?>

            <?php endif; ?>

        </div>

    </div>


    <div class="col-lg-6">

        <div class="table-card">

            <h5 class="mb-4">Order Summary</h5>

            <p>
                Total Amount:
                <strong class="float-end">
                    ₹<?= number_format((float)$order['total_amount'], 2); ?>
                </strong>
            </p>

            <p>
                Discount:
                <strong class="float-end">
                    ₹<?= number_format((float)$order['discount_amount'], 2); ?>
                </strong>
            </p>

            <p>
                Delivery Charge:
                <strong class="float-end">
                    ₹<?= number_format((float)$order['delivery_charge'], 2); ?>
                </strong>
            </p>

            <hr>

            <h5>
                Final Amount:

                <strong class="float-end text-success">
                    ₹<?= number_format((float)$order['final_amount'], 2); ?>
                </strong>
            </h5>

            <p class="mt-4">
                Order Status:

                <span class="badge bg-primary">
                    <?= clean(ucwords(str_replace('_', ' ', $order['order_status']))); ?>
                </span>
            </p>

        </div>

    </div>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
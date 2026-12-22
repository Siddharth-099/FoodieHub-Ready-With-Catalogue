<?php

$pageTitle = "Order Management";

require_once __DIR__ . '/../includes/header.php';

// =====================================
// SEARCH AND FILTERS
// =====================================

$search = trim($_GET['search'] ?? '');
$status = trim($_GET['status'] ?? '');
$paymentFilter = trim($_GET['payment'] ?? '');

// =====================================
// GET ORDER STATUS OPTIONS
// =====================================

$statusStmt = $pdo->query(
    "SHOW COLUMNS FROM orders LIKE 'order_status'"
);

$statusColumn = $statusStmt->fetch(PDO::FETCH_ASSOC);

$statuses = [];

if ($statusColumn && preg_match('/^enum\((.*)\)$/', $statusColumn['Type'], $matches)) {

    preg_match_all("/'((?:[^'\\\\]|\\\\.)*)'/", $matches[1], $enumMatches);

    $statuses = $enumMatches[1];
}

// =====================================
// DASHBOARD STATISTICS
// =====================================

$statsStmt = $pdo->query("
    SELECT

        COUNT(*) AS total_orders,

        SUM(CASE
            WHEN order_status = 'pending' THEN 1
            ELSE 0
        END) AS pending_orders,

        SUM(CASE
            WHEN order_status = 'preparing' THEN 1
            ELSE 0
        END) AS preparing_orders,

        SUM(CASE
            WHEN order_status = 'delivered' THEN 1
            ELSE 0
        END) AS delivered_orders,

        SUM(CASE
            WHEN order_status = 'cancelled' THEN 1
            ELSE 0
        END) AS cancelled_orders

    FROM orders
");

$stats = $statsStmt->fetch(PDO::FETCH_ASSOC);

// =====================================
// FETCH ORDERS
// =====================================

$sql = "

    SELECT

        o.*,

        u.full_name,
        u.email,
        u.phone,

        a.city,

        (
            SELECT COUNT(*)
            FROM order_items oi
            WHERE oi.order_id = o.order_id

        ) AS total_items,

        (
            SELECT COALESCE(SUM(oi.quantity), 0)
            FROM order_items oi
            WHERE oi.order_id = o.order_id

        ) AS total_quantity,

        (
            SELECT p.payment_method
            FROM payments p
            WHERE p.order_id = o.order_id
            ORDER BY p.payment_id DESC
            LIMIT 1

        ) AS payment_method,

        (
            SELECT p.payment_status
            FROM payments p
            WHERE p.order_id = o.order_id
            ORDER BY p.payment_id DESC
            LIMIT 1

        ) AS payment_status

    FROM orders o

    LEFT JOIN users u
        ON o.user_id = u.user_id

    LEFT JOIN addresses a
        ON o.address_id = a.address_id

    WHERE 1=1

";

$params = [];

// Search

if ($search !== '') {

    $sql .= "

        AND (

            CAST(o.order_id AS CHAR) LIKE :order_search

            OR u.full_name LIKE :name_search

            OR u.email LIKE :email_search

            OR u.phone LIKE :phone_search

        )

    ";

    $params[':order_search'] = "%$search%";
    $params[':name_search'] = "%$search%";
    $params[':email_search'] = "%$search%";
    $params[':phone_search'] = "%$search%";
}

// Order status filter

if ($status !== '' && in_array($status, $statuses, true)) {

    $sql .= " AND o.order_status = :status";

    $params[':status'] = $status;
}

// Payment status filter

if (in_array($paymentFilter, ['pending', 'success', 'failed'], true)) {

    $sql .= "

        AND EXISTS (

            SELECT 1
            FROM payments pf

            WHERE pf.order_id = o.order_id

            AND pf.payment_id = (

                SELECT MAX(pf2.payment_id)
                FROM payments pf2
                WHERE pf2.order_id = o.order_id

            )

            AND pf.payment_status = :payment_status

        )

    ";

    $params[':payment_status'] = $paymentFilter;
}

$sql .= " ORDER BY o.order_id DESC";

$stmt = $pdo->prepare($sql);

$stmt->execute($params);

$orders = $stmt->fetchAll(PDO::FETCH_ASSOC);

$totalOrders = count($orders);

?>

<style>
    /* =====================================
   ORDER MANAGEMENT DESIGN
===================================== */

    .order-page {
        width: 100%;
    }

    .order-page .dashboard-heading {
        margin-bottom: 28px;
    }

    .order-page .dashboard-heading h2 {
        font-size: 30px;
        font-weight: 750;
        color: #202436;
        margin-bottom: 7px;
    }

    .order-page .dashboard-heading p {
        color: #858b99;
        margin: 0;
        font-size: 15px;
    }

    /* Statistics */

    .order-stats {
        display: grid;
        grid-template-columns: repeat(5, minmax(0, 1fr));
        gap: 18px;
        margin-bottom: 28px;
    }

    .order-stat-card {
        background: #fff;
        border-radius: 14px;
        padding: 22px 18px;
        display: flex;
        align-items: center;
        gap: 14px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, .035);
        border: 1px solid #f0f0f0;
        transition: .25s;
    }

    .order-stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 8px 25px rgba(0, 0, 0, .07);
    }

    .order-stat-icon {
        width: 48px;
        height: 48px;
        min-width: 48px;
        border-radius: 12px;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 19px;
    }

    .stat-total .order-stat-icon {
        background: #e9efff;
        color: #4263eb;
    }

    .stat-pending .order-stat-icon {
        background: #fff4d8;
        color: #e6a000;
    }

    .stat-preparing .order-stat-icon {
        background: #e4f5ff;
        color: #1696d2;
    }

    .stat-delivered .order-stat-icon {
        background: #e4f8ec;
        color: #159957;
    }

    .stat-cancelled .order-stat-icon {
        background: #ffe9e9;
        color: #e74c3c;
    }

    .order-stat-info h3 {
        font-size: 25px;
        font-weight: 750;
        color: #252a3b;
        margin: 0 0 4px;
    }

    .order-stat-info p {
        font-size: 12px;
        color: #8b909c;
        margin: 0;
        font-weight: 600;
    }

    /* Main card */

    .order-main-card {
        background: #fff;
        border-radius: 16px;
        padding: 25px;
        box-shadow: 0 4px 25px rgba(0, 0, 0, .035);
        border: 1px solid #f0f0f0;
    }

    .order-card-heading {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        flex-wrap: wrap;
        margin-bottom: 22px;
    }

    .order-card-heading h4 {
        font-size: 20px;
        font-weight: 750;
        margin-bottom: 5px;
        color: #252a3b;
    }

    .order-card-heading p {
        margin: 0;
        font-size: 13px;
        color: #858b99;
    }

    /* Filters */

    .order-filter-form {
        display: grid;
        grid-template-columns: minmax(180px, 1.5fr) minmax(140px, 1fr) minmax(140px, 1fr) auto auto;
        gap: 10px;
        margin-bottom: 25px;
    }

    .order-filter-form .form-control,
    .order-filter-form .form-select {
        height: 45px;
        border-radius: 8px;
        font-size: 13px;
        border: 1px solid #e5e7eb;
    }

    .order-filter-form .form-control:focus,
    .order-filter-form .form-select:focus {
        border-color: #ff624d;
        box-shadow: 0 0 0 3px rgba(255, 98, 77, .1);
    }

    .order-search-btn {
        background: #20242d;
        color: #fff;
        border: none;
        border-radius: 8px;
        padding: 0 19px;
    }

    .order-search-btn:hover {
        background: #ff6048;
        color: #fff;
    }

    .order-reset-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 0 15px;
        height: 45px;
        border: 1px solid #ddd;
        border-radius: 8px;
        text-decoration: none;
        color: #555;
        font-size: 13px;
    }

    /* Table */

    .order-table {
        min-width: 1050px;
    }

    .order-table thead th {
        background: #f8f9fc;
        color: #858b99;
        font-size: 11px;
        text-transform: uppercase;
        letter-spacing: .5px;
        font-weight: 750;
        padding: 17px 13px;
        border-bottom: 1px solid #eee;
        white-space: nowrap;
    }

    .order-table tbody td {
        padding: 17px 13px;
        border-bottom: 1px solid #f0f1f4;
        vertical-align: middle;
        font-size: 13px;
        color: #555d6d;
    }

    .order-table tbody tr:hover {
        background: #fafbff;
    }

    .order-id {
        font-weight: 750;
        color: #30374a;
        font-size: 14px;
    }

    .customer-name {
        color: #252a3b;
        font-weight: 700;
        display: block;
        margin-bottom: 4px;
    }

    .customer-email {
        font-size: 11px;
        color: #969ba7;
    }

    .item-count {
        background: #f0f3ff;
        color: #5268c8;
        padding: 6px 11px;
        border-radius: 7px;
        font-weight: 700;
    }

    .order-amount {
        font-size: 14px;
        color: #252a3b;
        font-weight: 750;
    }

    /* Status badges */

    .order-badge {
        display: inline-flex;
        align-items: center;
        padding: 6px 10px;
        border-radius: 30px;
        font-size: 10px;
        font-weight: 750;
        white-space: nowrap;
    }

    .status-pending {
        background: #fff2cc;
        color: #ad7900;
    }

    .status-confirmed {
        background: #e8edff;
        color: #4962cb;
    }

    .status-preparing {
        background: #e3f5ff;
        color: #1688bd;
    }

    .status-out_for_delivery {
        background: #f0e9ff;
        color: #8051c7;
    }

    .status-delivered {
        background: #e1f7e9;
        color: #18864d;
    }

    .status-cancelled {
        background: #ffe6e6;
        color: #d63d3d;
    }

    .payment-success {
        background: #e1f7e9;
        color: #18864d;
    }

    .payment-pending {
        background: #fff2cc;
        color: #ad7900;
    }

    .payment-failed {
        background: #ffe6e6;
        color: #d63d3d;
    }

    .payment-none {
        background: #eeeeee;
        color: #777;
    }

    /* Action buttons */

    .order-actions {
        display: flex;
        gap: 6px;
    }

    .order-actions .btn {
        width: 34px;
        height: 34px;
        display: flex;
        justify-content: center;
        align-items: center;
        border-radius: 7px;
        font-size: 12px;
    }

    /* Empty state */

    .order-empty {
        text-align: center;
        padding: 65px 20px !important;
    }

    .order-empty i {
        font-size: 45px;
        color: #c8ccd5;
        margin-bottom: 15px;
    }

    .order-empty h5 {
        font-weight: 750;
        color: #33394a;
    }

    .order-empty p {
        color: #9298a5;
        font-size: 13px;
    }

    /* Responsive */

    @media(max-width:1200px) {

        .order-stats {
            grid-template-columns: repeat(3, 1fr);
        }

        .order-filter-form {
            grid-template-columns: 1fr 1fr;
        }

    }

    @media(max-width:768px) {

        .order-stats {
            grid-template-columns: repeat(2, 1fr);
            gap: 10px;
        }

        .order-stat-card {
            padding: 15px 10px;
            gap: 9px;
        }

        .order-stat-icon {
            width: 38px;
            height: 38px;
            min-width: 38px;
            font-size: 15px;
        }

        .order-stat-info h3 {
            font-size: 20px;
        }

        .order-stat-info p {
            font-size: 10px;
        }

        .order-filter-form {
            grid-template-columns: 1fr;
        }

        .order-main-card {
            padding: 15px;
        }

        .order-page .dashboard-heading h2 {
            font-size: 23px;
        }

    }
</style>


<div class="order-page">

    <!-- PAGE HEADING -->

    <div class="dashboard-heading">

        <div>

            <h2>Order Management</h2>

            <p>
                Track, manage and monitor all FoodieHub customer orders.
            </p>

        </div>

    </div>


    <!-- STATISTICS -->

    <div class="order-stats">

        <div class="order-stat-card stat-total">

            <div class="order-stat-icon">
                <i class="fa-solid fa-box"></i>
            </div>

            <div class="order-stat-info">

                <h3>
                    <?= (int)($stats['total_orders'] ?? 0); ?>
                </h3>

                <p>Total Orders</p>

            </div>

        </div>


        <div class="order-stat-card stat-pending">

            <div class="order-stat-icon">
                <i class="fa-solid fa-clock"></i>
            </div>

            <div class="order-stat-info">

                <h3>
                    <?= (int)($stats['pending_orders'] ?? 0); ?>
                </h3>

                <p>Pending Orders</p>

            </div>

        </div>


        <div class="order-stat-card stat-preparing">

            <div class="order-stat-icon">
                <i class="fa-solid fa-fire-burner"></i>
            </div>

            <div class="order-stat-info">

                <h3>
                    <?= (int)($stats['preparing_orders'] ?? 0); ?>
                </h3>

                <p>Preparing</p>

            </div>

        </div>


        <div class="order-stat-card stat-delivered">

            <div class="order-stat-icon">
                <i class="fa-solid fa-circle-check"></i>
            </div>

            <div class="order-stat-info">

                <h3>
                    <?= (int)($stats['delivered_orders'] ?? 0); ?>
                </h3>

                <p>Delivered</p>

            </div>

        </div>


        <div class="order-stat-card stat-cancelled">

            <div class="order-stat-icon">
                <i class="fa-solid fa-circle-xmark"></i>
            </div>

            <div class="order-stat-info">

                <h3>
                    <?= (int)($stats['cancelled_orders'] ?? 0); ?>
                </h3>

                <p>Cancelled</p>

            </div>

        </div>

    </div>


    <!-- MAIN ORDERS CARD -->

    <div class="order-main-card">

        <div class="order-card-heading">

            <div>

                <h4>All Orders</h4>

                <p>
                    Showing <?= $totalOrders; ?> matching orders.
                </p>

            </div>

        </div>


        <!-- SEARCH AND FILTER -->

        <form method="GET" class="order-filter-form">

            <input
                type="text"
                name="search"
                class="form-control"
                placeholder="Search ID, customer, email..."
                value="<?= clean($search); ?>">


            <select name="status" class="form-select">

                <option value="">All Order Status</option>

                <?php foreach ($statuses as $itemStatus): ?>

                    <option
                        value="<?= clean($itemStatus); ?>"
                        <?= $status === $itemStatus ? 'selected' : ''; ?>>

                        <?= clean(ucwords(str_replace('_', ' ', $itemStatus))); ?>

                    </option>

                <?php endforeach; ?>

            </select>


            <select name="payment" class="form-select">

                <option value="">All Payment Status</option>

                <option
                    value="success"
                    <?= $paymentFilter === 'success' ? 'selected' : ''; ?>>
                    Success
                </option>

                <option
                    value="pending"
                    <?= $paymentFilter === 'pending' ? 'selected' : ''; ?>>
                    Pending
                </option>

                <option
                    value="failed"
                    <?= $paymentFilter === 'failed' ? 'selected' : ''; ?>>
                    Failed
                </option>

            </select>


            <button type="submit" class="order-search-btn">

                <i class="fa-solid fa-magnifying-glass"></i>

            </button>


            <a href="index.php" class="order-reset-btn">

                <i class="fa-solid fa-rotate-left me-2"></i>
                Reset

            </a>

        </form>


        <!-- ORDERS TABLE -->

        <div class="table-responsive">

            <table class="table order-table align-middle">

                <thead>

                    <tr>

                        <th>Order ID</th>

                        <th>Customer</th>

                        <th>Items</th>

                        <th>Total Amount</th>

                        <th>Payment</th>

                        <th>Order Status</th>

                        <th>Order Date</th>

                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody>

                    <?php if (empty($orders)): ?>

                        <tr>

                            <td colspan="8" class="order-empty">

                                <i class="fa-solid fa-box-open d-block"></i>

                                <h5>No Orders Found</h5>

                                <p>
                                    There are no orders matching your search.
                                </p>

                                <a
                                    href="index.php"
                                    class="btn btn-dark btn-sm mt-2">
                                    View All Orders
                                </a>

                            </td>

                        </tr>

                    <?php else: ?>


                        <?php foreach ($orders as $order): ?>

                            <?php

                            $orderStatus = $order['order_status'] ?? 'pending';

                            $paymentStatus = $order['payment_status'] ?? '';

                            $statusClass = 'status-' . $orderStatus;

                            $paymentClass = $paymentStatus !== ''
                                ? 'payment-' . $paymentStatus
                                : 'payment-none';

                            ?>

                            <tr>

                                <!-- ORDER ID -->

                                <td>

                                    <span class="order-id">

                                        #<?= (int)$order['order_id']; ?>

                                    </span>

                                </td>


                                <!-- CUSTOMER -->

                                <td>

                                    <span class="customer-name">

                                        <?= clean($order['full_name'] ?? 'Unknown Customer'); ?>

                                    </span>

                                    <span class="customer-email">

                                        <?= clean($order['email'] ?? 'N/A'); ?>

                                    </span>

                                </td>


                                <!-- ITEMS -->

                                <td>

                                    <span class="item-count">

                                        <?= (int)$order['total_quantity']; ?> Items

                                    </span>

                                </td>


                                <!-- AMOUNT -->

                                <td>

                                    <span class="order-amount">

                                        ₹<?= number_format(
                                                (float)$order['final_amount'],
                                                2
                                            ); ?>

                                    </span>

                                </td>


                                <!-- PAYMENT -->

                                <td>

                                    <?php if ($paymentStatus !== ''): ?>

                                        <span class="order-badge <?= clean($paymentClass); ?>">

                                            <?= clean(ucfirst($paymentStatus)); ?>

                                        </span>

                                    <?php else: ?>

                                        <span class="order-badge payment-none">

                                            No Payment

                                        </span>

                                    <?php endif; ?>

                                    <br>

                                    <small class="text-muted">

                                        <?= clean(
                                            strtoupper($order['payment_method'] ?? 'N/A')
                                        ); ?>

                                    </small>

                                </td>


                                <!-- ORDER STATUS -->

                                <td>

                                    <span class="order-badge <?= clean($statusClass); ?>">

                                        <?= clean(
                                            ucwords(
                                                str_replace('_', ' ', $orderStatus)
                                            )
                                        ); ?>

                                    </span>

                                </td>


                                <!-- DATE -->

                                <td>

                                    <strong>

                                        <?= !empty($order['created_at'])
                                            ? date(
                                                'd M Y',
                                                strtotime($order['created_at'])
                                            )
                                            : 'N/A'; ?>

                                    </strong>

                                    <br>

                                    <small class="text-muted">

                                        <?= !empty($order['created_at'])
                                            ? date(
                                                'h:i A',
                                                strtotime($order['created_at'])
                                            )
                                            : ''; ?>

                                    </small>

                                </td>


                                <!-- ACTIONS -->

                                <td>

                                    <div class="order-actions">

                                        <a
                                            href="details.php?id=<?= (int)$order['order_id']; ?>"
                                            class="btn btn-info text-white"
                                            title="View Order Details">

                                            <i class="fa-solid fa-eye"></i>

                                        </a>


                                        <a
                                            href="update-status.php?id=<?= (int)$order['order_id']; ?>"
                                            class="btn btn-primary"
                                            title="Update Order Status">

                                            <i class="fa-solid fa-pen"></i>

                                        </a>

                                    </div>

                                </td>

                            </tr>

                        <?php endforeach; ?>


                    <?php endif; ?>

                </tbody>

            </table>

        </div>

    </div>

</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>
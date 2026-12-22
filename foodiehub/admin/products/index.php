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

$pageTitle = "Food Product Management";

$search = trim($_GET['search'] ?? '');

if ($search !== '') {

    $stmt = $pdo->prepare("
        SELECT
            p.*,
            r.restaurant_name,
            c.category_name

        FROM products p

        INNER JOIN restaurants r
            ON p.restaurant_id = r.restaurant_id

        INNER JOIN categories c
            ON p.category_id = c.category_id

        WHERE p.product_name LIKE ?
        OR r.restaurant_name LIKE ?
        OR c.category_name LIKE ?

        ORDER BY p.product_id DESC
    ");

    $stmt->execute([
        "%$search%",
        "%$search%",
        "%$search%"
    ]);

} else {

    $stmt = $pdo->query("
        SELECT
            p.*,
            r.restaurant_name,
            c.category_name

        FROM products p

        INNER JOIN restaurants r
            ON p.restaurant_id = r.restaurant_id

        INNER JOIN categories c
            ON p.category_id = c.category_id

        ORDER BY p.product_id DESC
    ");

}

$products = $stmt->fetchAll(PDO::FETCH_ASSOC);

$totalProducts = count($products);

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>

        <h2>Food Product Management</h2>

        <p>
            Manage all food products available on FoodieHub.
        </p>

    </div>

    <a href="add.php" class="btn btn-danger">

        <i class="fa-solid fa-plus"></i>

        Add New Product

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

            <h5>All Food Products</h5>

            <p class="text-muted">

                Total Products: <?= $totalProducts; ?>

            </p>

        </div>


        <form method="GET" class="d-flex">

            <input
                type="text"
                name="search"
                class="form-control"
                placeholder="Search products..."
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

                    <th>Product Name</th>

                    <th>Restaurant</th>

                    <th>Category</th>

                    <th>Price</th>

                    <th>Discount</th>

                    <th>Availability</th>

                    <th>Actions</th>

                </tr>

            </thead>


            <tbody>

                <?php if (empty($products)): ?>

                    <tr>

                        <td colspan="9" class="text-center py-5">

                            <i class="fa-solid fa-burger fa-3x text-secondary"></i>

                            <h5 class="mt-3">

                                No Products Found

                            </h5>

                            <p class="text-muted">

                                Start adding your first food product.

                            </p>

                        </td>

                    </tr>

                <?php else: ?>


                    <?php foreach ($products as $product): ?>

                        <tr>

                            <td>

                                #<?= $product['product_id']; ?>

                            </td>


                            <td>

                                <?php if (!empty($product['product_image'])): ?>

                                    <img
                                        src="<?= clean(media_url($product['product_image'] ?? '', 'uploads/products')) ?>"
                                        width="60"
                                        height="60"
                                        style="object-fit:cover;border-radius:10px;"
                                        alt="Food Product"
                                    >

                                <?php else: ?>

                                    <i class="fa-solid fa-burger fa-2x text-secondary"></i>

                                <?php endif; ?>

                            </td>


                            <td>

                                <strong>

                                    <?= htmlspecialchars($product['product_name']); ?>

                                </strong>

                            </td>


                            <td>

                                <?= htmlspecialchars($product['restaurant_name']); ?>

                            </td>


                            <td>

                                <?= htmlspecialchars($product['category_name']); ?>

                            </td>


                            <td>

                                ₹<?= number_format($product['price'], 2); ?>

                            </td>


                            <td>

                                <?= number_format($product['discount'], 2); ?>%

                            </td>


                            <td>

                                <?php if ($product['is_available']): ?>

                                    <span class="badge bg-success">

                                        Available

                                    </span>

                                <?php else: ?>

                                    <span class="badge bg-danger">

                                        Unavailable

                                    </span>

                                <?php endif; ?>

                            </td>


                            <td>

                                <a
                                    href="view.php?id=<?= $product['product_id']; ?>"
                                    class="btn btn-sm btn-info text-white"
                                    title="View"
                                >

                                    <i class="fa-solid fa-eye"></i>

                                </a>


                                <a
                                    href="edit.php?id=<?= $product['product_id']; ?>"
                                    class="btn btn-sm btn-primary"
                                    title="Edit"
                                >

                                    <i class="fa-solid fa-pen"></i>

                                </a>


                                <a
                                    href="delete.php?id=<?= $product['product_id']; ?>"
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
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

    SELECT

        p.*,

        r.restaurant_name,

        c.category_name

    FROM products p

    INNER JOIN restaurants r
        ON p.restaurant_id = r.restaurant_id

    INNER JOIN categories c
        ON p.category_id = c.category_id

    WHERE p.product_id = ?

");


$stmt->execute([$id]);

$product = $stmt->fetch(PDO::FETCH_ASSOC);


if (!$product) {

    header("Location: index.php");

    exit;

}


$pageTitle = "Product Details";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>


<div class="dashboard-heading">

    <div>

        <h2>Food Product Details</h2>

        <p>Complete information about this food product.</p>

    </div>


    <a href="index.php" class="btn btn-secondary">

        Back to Products

    </a>

</div>


<div class="table-card">


    <div class="text-center mb-4">


        <?php if (!empty($product['product_image'])): ?>

            <img
                src="<?= clean(media_url($product['product_image'] ?? '', 'uploads/products')) ?>"
                width="180"
                height="180"
                style="object-fit:cover;border-radius:20px;"
                alt="Food Product"
            >

        <?php else: ?>

            <i class="fa-solid fa-burger fa-5x text-secondary"></i>

        <?php endif; ?>


        <h3 class="mt-3">

            <?= htmlspecialchars($product['product_name']); ?>

        </h3>


        <?php if ($product['is_available']): ?>

            <span class="badge bg-success">

                Available

            </span>

        <?php else: ?>

            <span class="badge bg-danger">

                Unavailable

            </span>

        <?php endif; ?>


    </div>


    <?php

    $finalPrice = $product['price']
        - ($product['price'] * $product['discount'] / 100);

    ?>


    <table class="table table-bordered">


        <tr>

            <th>Product ID</th>

            <td>

                #<?= $product['product_id']; ?>

            </td>

        </tr>


        <tr>

            <th>Product Name</th>

            <td>

                <?= htmlspecialchars($product['product_name']); ?>

            </td>

        </tr>


        <tr>

            <th>Restaurant</th>

            <td>

                <?= htmlspecialchars($product['restaurant_name']); ?>

            </td>

        </tr>


        <tr>

            <th>Category</th>

            <td>

                <?= htmlspecialchars($product['category_name']); ?>

            </td>

        </tr>


        <tr>

            <th>Description</th>

            <td>

                <?= htmlspecialchars($product['description'] ?? 'N/A'); ?>

            </td>

        </tr>


        <tr>

            <th>Original Price</th>

            <td>

                ₹<?= number_format($product['price'], 2); ?>

            </td>

        </tr>


        <tr>

            <th>Discount</th>

            <td>

                <?= number_format($product['discount'], 2); ?>%

            </td>

        </tr>


        <tr>

            <th>Final Price</th>

            <td>

                <strong class="text-success">

                    ₹<?= number_format($finalPrice, 2); ?>

                </strong>

            </td>

        </tr>


        <tr>

            <th>Created Date</th>

            <td>

                <?= htmlspecialchars($product['created_at']); ?>

            </td>

        </tr>


    </table>


    <a
        href="edit.php?id=<?= $product['product_id']; ?>"
        class="btn btn-primary"
    >

        <i class="fa-solid fa-pen"></i>

        Edit Product

    </a>


</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>
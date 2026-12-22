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
    SELECT * FROM products
    WHERE product_id = ?
");

$stmt->execute([$id]);

$product = $stmt->fetch(PDO::FETCH_ASSOC);


if (!$product) {

    $_SESSION['error'] = "Product not found.";

    header("Location: index.php");

    exit;

}


if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    try {

        $stmt = $pdo->prepare("
            DELETE FROM products
            WHERE product_id = ?
        ");

        $stmt->execute([$id]);


        if (!empty($product['product_image'])) {

            $file = __DIR__ . '/../../uploads/products/'
                . basename($product['product_image']);

            if (is_file($file)) {

                unlink($file);

            }

        }


        $_SESSION['success'] = "Product deleted successfully!";

        header("Location: index.php");

        exit;


    } catch (PDOException $e) {

        $_SESSION['error'] = "Product cannot be deleted because it may be linked to other records.";

        header("Location: index.php");

        exit;

    }

}


$pageTitle = "Delete Food Product";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>


<div class="dashboard-heading">

    <div>

        <h2>Delete Food Product</h2>

        <p>Review the product before deleting it.</p>

    </div>

</div>


<div class="table-card text-center mx-auto" style="max-width:750px;">


    <div class="mb-4">

        <i class="fa-solid fa-trash-can fa-4x text-danger"></i>

    </div>


    <h2>Are You Sure?</h2>


    <p class="text-muted mt-3">

        You are about to delete this product:

    </p>


    <h3 class="mb-4">

        <?= htmlspecialchars($product['product_name']); ?>

    </h3>


    <div class="alert alert-warning">

        This action cannot be undone.

    </div>


    <form method="POST">

        <button type="submit" class="btn btn-danger px-4">

            <i class="fa-solid fa-trash"></i>

            Yes, Delete Product

        </button>


        <a href="index.php" class="btn btn-secondary px-4">

            Cancel

        </a>

    </form>


</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>
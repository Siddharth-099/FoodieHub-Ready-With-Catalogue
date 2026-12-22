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

    header("Location: index.php");

    exit;

}


$pageTitle = "Edit Food Product";

$errors = [];


$restaurants = $pdo->query("
    SELECT restaurant_id, restaurant_name
    FROM restaurants
    ORDER BY restaurant_name
")->fetchAll(PDO::FETCH_ASSOC);


$categories = $pdo->query("
    SELECT category_id, category_name
    FROM categories
    ORDER BY category_name
")->fetchAll(PDO::FETCH_ASSOC);


if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name = trim($_POST['product_name'] ?? '');

    $restaurantId = filter_var(
        $_POST['restaurant_id'] ?? '',
        FILTER_VALIDATE_INT
    );

    $categoryId = filter_var(
        $_POST['category_id'] ?? '',
        FILTER_VALIDATE_INT
    );

    $description = trim($_POST['description'] ?? '');

    $price = $_POST['price'] ?? '';

    $discount = $_POST['discount'] ?? 0;

    $availability = $_POST['is_available'] ?? '1';


    if ($name === '') {
        $errors[] = "Product name is required.";
    }

    if (!$restaurantId) {
        $errors[] = "Select a restaurant.";
    }

    if (!$categoryId) {
        $errors[] = "Select a category.";
    }

    if (!is_numeric($price) || $price <= 0) {
        $errors[] = "Enter valid price.";
    }

    if (!is_numeric($discount) || $discount < 0 || $discount > 100) {
        $errors[] = "Discount must be between 0 and 100.";
    }

    if (!in_array((string)$availability, ['0', '1'], true)) {
        $errors[] = "Invalid availability status.";
    }


    $imageName = $product['product_image'];

    $newImage = null;


    if (
        isset($_FILES['product_image']) &&
        $_FILES['product_image']['error'] !== UPLOAD_ERR_NO_FILE
    ) {

        if ($_FILES['product_image']['error'] !== UPLOAD_ERR_OK) {

            $errors[] = "Image upload failed.";

        } elseif ($_FILES['product_image']['size'] > 5 * 1024 * 1024) {

            $errors[] = "Image must be below 5MB.";

        } else {

            $allowedTypes = [

                'image/jpeg' => 'jpg',

                'image/png' => 'png',

                'image/webp' => 'webp'

            ];

            $fileType = mime_content_type(
                $_FILES['product_image']['tmp_name']
            );


            if (!isset($allowedTypes[$fileType])) {

                $errors[] = "Invalid image format.";

            } else {

                $newImage = bin2hex(random_bytes(16))
                    . '.' . $allowedTypes[$fileType];

                $imageName = $newImage;

            }

        }

    }


    if (empty($errors)) {

        try {

            if ($newImage !== null) {

                $uploadPath = __DIR__ . '/../../uploads/products/';

                if (!is_dir($uploadPath)) {

                    mkdir($uploadPath, 0755, true);

                }

                if (!move_uploaded_file(
                    $_FILES['product_image']['tmp_name'],
                    $uploadPath . $newImage
                )) {

                    throw new RuntimeException("Image upload failed.");

                }

            }


            $stmt = $pdo->prepare("

                UPDATE products SET

                    restaurant_id = ?,
                    category_id = ?,
                    product_name = ?,
                    description = ?,
                    price = ?,
                    discount = ?,
                    product_image = ?,
                    is_available = ?

                WHERE product_id = ?

            ");


            $stmt->execute([

                $restaurantId,
                $categoryId,
                $name,
                $description,
                $price,
                $discount,
                $imageName,
                $availability,
                $id

            ]);


            if ($newImage !== null && !empty($product['product_image'])) {

                $oldFile = __DIR__ . '/../../uploads/products/'
                    . basename($product['product_image']);

                if (is_file($oldFile)) {

                    unlink($oldFile);

                }

            }


            $_SESSION['success'] = "Product updated successfully!";

            header("Location: index.php");

            exit;


        } catch (Throwable $e) {

            if ($newImage !== null) {

                $file = __DIR__ . '/../../uploads/products/' . $newImage;

                if (is_file($file)) {

                    unlink($file);

                }

            }

            $errors[] = "Unable to update product.";

        }

    }

}


require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>


<div class="dashboard-heading">

    <div>

        <h2>Edit Food Product</h2>

        <p>Update your food product information.</p>

    </div>


    <a href="index.php" class="btn btn-secondary">

        Back to Products

    </a>

</div>


<div class="table-card">


    <?php foreach ($errors as $error): ?>

        <div class="alert alert-danger">

            <?= htmlspecialchars($error); ?>

        </div>

    <?php endforeach; ?>


    <form method="POST" enctype="multipart/form-data">

        <div class="row g-4">


            <div class="col-md-6">

                <label class="form-label">Product Name *</label>

                <input
                    type="text"
                    name="product_name"
                    class="form-control"
                    required
                    value="<?= htmlspecialchars($_POST['product_name'] ?? $product['product_name']); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Restaurant *</label>

                <select name="restaurant_id" class="form-select" required>

                    <?php foreach ($restaurants as $restaurant): ?>

                        <option
                            value="<?= $restaurant['restaurant_id']; ?>"
                            <?= (($_POST['restaurant_id'] ?? $product['restaurant_id']) == $restaurant['restaurant_id']) ? 'selected' : ''; ?>
                        >

                            <?= htmlspecialchars($restaurant['restaurant_name']); ?>

                        </option>

                    <?php endforeach; ?>

                </select>

            </div>


            <div class="col-md-6">

                <label class="form-label">Category *</label>

                <select name="category_id" class="form-select" required>

                    <?php foreach ($categories as $category): ?>

                        <option
                            value="<?= $category['category_id']; ?>"
                            <?= (($_POST['category_id'] ?? $product['category_id']) == $category['category_id']) ? 'selected' : ''; ?>
                        >

                            <?= htmlspecialchars($category['category_name']); ?>

                        </option>

                    <?php endforeach; ?>

                </select>

            </div>


            <div class="col-md-6">

                <label class="form-label">Product Image</label>

                <div class="mb-3">

                    <?php if (!empty($product['product_image'])): ?>

                        <img
                            src="<?= clean(media_url($product['product_image'] ?? '', 'uploads/products')) ?>"
                            width="100"
                            height="100"
                            style="object-fit:cover;border-radius:10px;"
                            alt="Product"
                        >

                    <?php else: ?>

                        <p>No image available.</p>

                    <?php endif; ?>

                </div>


                <input
                    type="file"
                    name="product_image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

            </div>


            <div class="col-12">

                <label class="form-label">Description</label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="4"
                ><?= htmlspecialchars($_POST['description'] ?? $product['description'] ?? ''); ?></textarea>

            </div>


            <div class="col-md-6">

                <label class="form-label">Price (₹)</label>

                <input
                    type="number"
                    name="price"
                    class="form-control"
                    min="0.01"
                    step="0.01"
                    value="<?= htmlspecialchars($_POST['price'] ?? $product['price']); ?>"
                    required
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Discount (%)</label>

                <input
                    type="number"
                    name="discount"
                    class="form-control"
                    min="0"
                    max="100"
                    step="0.01"
                    value="<?= htmlspecialchars($_POST['discount'] ?? $product['discount']); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Availability</label>

                <select name="is_available" class="form-select">

                    <option
                        value="1"
                        <?= ((string)($product['is_available']) === '1') ? 'selected' : ''; ?>
                    >
                        Available
                    </option>

                    <option
                        value="0"
                        <?= ((string)($product['is_available']) === '0') ? 'selected' : ''; ?>
                    >
                        Unavailable
                    </option>

                </select>

            </div>


            <div class="col-12">

                <button class="btn btn-danger px-4">

                    <i class="fa-solid fa-save"></i>

                    Update Product

                </button>


                <a href="index.php" class="btn btn-secondary">

                    Cancel

                </a>

            </div>


        </div>

    </form>

</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>
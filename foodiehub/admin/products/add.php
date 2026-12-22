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

$pageTitle = "Add Food Product";

$errors = [];


$restaurants = $pdo->query("
    SELECT restaurant_id, restaurant_name
    FROM restaurants
    WHERE status = 'active'
    ORDER BY restaurant_name
")->fetchAll(PDO::FETCH_ASSOC);


$categories = $pdo->query("
    SELECT category_id, category_name
    FROM categories
    WHERE status = 'active'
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
        $errors[] = "Please select a restaurant.";
    }

    if (!$categoryId) {
        $errors[] = "Please select a category.";
    }

    if (!is_numeric($price) || $price <= 0) {
        $errors[] = "Enter a valid product price.";
    }

    if (!is_numeric($discount) || $discount < 0 || $discount > 100) {
        $errors[] = "Discount must be between 0 and 100.";
    }

    if (!in_array((string)$availability, ['0', '1'], true)) {
        $errors[] = "Invalid availability status.";
    }


    $imageName = null;


    if (
        isset($_FILES['product_image']) &&
        $_FILES['product_image']['error'] !== UPLOAD_ERR_NO_FILE
    ) {

        if ($_FILES['product_image']['error'] !== UPLOAD_ERR_OK) {

            $errors[] = "Image upload failed.";

        } elseif ($_FILES['product_image']['size'] > 5 * 1024 * 1024) {

            $errors[] = "Image size must be below 5MB.";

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

                $errors[] = "Only JPG, PNG and WEBP images are allowed.";

            } else {

                $imageName = bin2hex(random_bytes(16))
                    . '.' . $allowedTypes[$fileType];

            }

        }

    }


    if (empty($errors)) {

        try {

            if ($imageName !== null) {

                $uploadPath = __DIR__ . '/../../uploads/products/';

                if (!is_dir($uploadPath)) {

                    mkdir($uploadPath, 0755, true);

                }

                if (!move_uploaded_file(
                    $_FILES['product_image']['tmp_name'],
                    $uploadPath . $imageName
                )) {

                    throw new RuntimeException("Image upload failed.");

                }

            }


            $stmt = $pdo->prepare("

                INSERT INTO products

                (
                    restaurant_id,
                    category_id,
                    product_name,
                    description,
                    price,
                    discount,
                    product_image,
                    is_available
                )

                VALUES (?, ?, ?, ?, ?, ?, ?, ?)

            ");


            $stmt->execute([

                $restaurantId,
                $categoryId,
                $name,
                $description,
                $price,
                $discount,
                $imageName,
                $availability

            ]);


            $_SESSION['success'] = "Food product added successfully!";

            header("Location: index.php");

            exit;


        } catch (Throwable $e) {

            if ($imageName !== null) {

                $file = __DIR__ . '/../../uploads/products/' . $imageName;

                if (is_file($file)) {
                    unlink($file);
                }

            }

            $errors[] = "Unable to add product. Please check the selected restaurant and category.";

        }

    }

}


require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>


<div class="dashboard-heading">

    <div>

        <h2>Add New Food Product</h2>

        <p>Add delicious food products to FoodieHub.</p>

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

                <label class="form-label">

                    Product Name *

                </label>

                <input
                    type="text"
                    name="product_name"
                    class="form-control"
                    required
                    value="<?= htmlspecialchars($_POST['product_name'] ?? ''); ?>"
                    placeholder="Example: Margherita Pizza"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Select Restaurant *

                </label>

                <select
                    name="restaurant_id"
                    class="form-select"
                    required
                >

                    <option value="">Choose Restaurant</option>

                    <?php foreach ($restaurants as $restaurant): ?>

                        <option
                            value="<?= $restaurant['restaurant_id']; ?>"
                            <?= (($_POST['restaurant_id'] ?? '') == $restaurant['restaurant_id']) ? 'selected' : ''; ?>
                        >

                            <?= htmlspecialchars($restaurant['restaurant_name']); ?>

                        </option>

                    <?php endforeach; ?>

                </select>

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Select Category *

                </label>

                <select
                    name="category_id"
                    class="form-select"
                    required
                >

                    <option value="">Choose Category</option>

                    <?php foreach ($categories as $category): ?>

                        <option
                            value="<?= $category['category_id']; ?>"
                            <?= (($_POST['category_id'] ?? '') == $category['category_id']) ? 'selected' : ''; ?>
                        >

                            <?= htmlspecialchars($category['category_name']); ?>

                        </option>

                    <?php endforeach; ?>

                </select>

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Product Image

                </label>

                <input
                    type="file"
                    name="product_image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

                <small class="text-muted">

                    JPG, PNG, WEBP. Maximum 5MB.

                </small>

            </div>


            <div class="col-12">

                <label class="form-label">

                    Description

                </label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="4"
                    placeholder="Describe your food product..."
                ><?= htmlspecialchars($_POST['description'] ?? ''); ?></textarea>

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Product Price (₹) *

                </label>

                <input
                    type="number"
                    name="price"
                    class="form-control"
                    min="0.01"
                    step="0.01"
                    required
                    value="<?= htmlspecialchars($_POST['price'] ?? ''); ?>"
                    placeholder="Example: 299"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Discount (%)

                </label>

                <input
                    type="number"
                    name="discount"
                    class="form-control"
                    min="0"
                    max="100"
                    step="0.01"
                    value="<?= htmlspecialchars($_POST['discount'] ?? '0'); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">

                    Availability

                </label>

                <select
                    name="is_available"
                    class="form-select"
                >

                    <option value="1">Available</option>

                    <option value="0">Unavailable</option>

                </select>

            </div>


            <div class="col-12">

                <button type="submit" class="btn btn-danger px-4">

                    <i class="fa-solid fa-plus"></i>

                    Add Product

                </button>


                <a href="index.php" class="btn btn-secondary px-4">

                    Cancel

                </a>

            </div>


        </div>

    </form>

</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>
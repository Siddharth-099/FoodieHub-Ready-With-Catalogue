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

$pageTitle = "Add Restaurant";

$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name = trim($_POST['restaurant_name'] ?? '');

    $description = trim($_POST['description'] ?? '');

    $address = trim($_POST['address'] ?? '');

    $city = trim($_POST['city'] ?? '');

    $deliveryTime = trim($_POST['delivery_time'] ?? '');

    $rating = $_POST['rating'] ?? 0;

    $status = $_POST['status'] ?? 'active';

    if ($name === '') {
        $errors[] = "Restaurant name is required.";
    }

    if (!is_numeric($rating) || $rating < 0 || $rating > 5) {
        $errors[] = "Rating must be between 0 and 5.";
    }

    if (!in_array($status, ['active', 'inactive'], true)) {
        $errors[] = "Invalid restaurant status.";
    }

    $imageName = null;

    if (
        isset($_FILES['image']) &&
        $_FILES['image']['error'] !== UPLOAD_ERR_NO_FILE
    ) {

        if ($_FILES['image']['error'] !== UPLOAD_ERR_OK) {

            $errors[] = "Image upload failed.";

        } elseif ($_FILES['image']['size'] > 5 * 1024 * 1024) {

            $errors[] = "Image size must be below 5MB.";

        } else {

            $allowedTypes = [
                'image/jpeg' => 'jpg',
                'image/png' => 'png',
                'image/webp' => 'webp'
            ];

            $fileType = mime_content_type($_FILES['image']['tmp_name']);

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

                $uploadPath = __DIR__ . '/../../uploads/restaurants/logos/';

                if (!is_dir($uploadPath)) {
                    mkdir($uploadPath, 0755, true);
                }

                if (!move_uploaded_file(
                    $_FILES['image']['tmp_name'],
                    $uploadPath . $imageName
                )) {

                    throw new RuntimeException("Unable to save restaurant image.");

                }

            }

            $stmt = $pdo->prepare("
                INSERT INTO restaurants
                (
                    restaurant_name,
                    description,
                    address,
                    city,
                    image,
                    rating,
                    delivery_time,
                    status
                )
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            ");

            $stmt->execute([
                $name,
                $description,
                $address,
                $city,
                $imageName,
                $rating,
                $deliveryTime,
                $status
            ]);

            $_SESSION['success'] = "Restaurant added successfully!";

            header("Location: index.php");
            exit;

        } catch (Throwable $e) {

            if ($imageName !== null) {
                $file = __DIR__ . '/../../uploads/restaurants/logos/' . $imageName;

                if (is_file($file)) {
                    unlink($file);
                }
            }

            $errors[] = "Unable to add restaurant. Please check the database.";

        }

    }

}

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Add New Restaurant</h2>
        <p>Add restaurant details to FoodieHub.</p>
    </div>

    <a href="index.php" class="btn btn-secondary">
        Back to Restaurants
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

                <label class="form-label">Restaurant Name *</label>

                <input
                    type="text"
                    name="restaurant_name"
                    class="form-control"
                    required
                    value="<?= htmlspecialchars($_POST['restaurant_name'] ?? ''); ?>"
                    placeholder="Enter restaurant name"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">City</label>

                <input
                    type="text"
                    name="city"
                    class="form-control"
                    value="<?= htmlspecialchars($_POST['city'] ?? ''); ?>"
                    placeholder="Enter city"
                >

            </div>


            <div class="col-12">

                <label class="form-label">Description</label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="4"
                    placeholder="Enter restaurant description"
                ><?= htmlspecialchars($_POST['description'] ?? ''); ?></textarea>

            </div>


            <div class="col-12">

                <label class="form-label">Restaurant Address</label>

                <textarea
                    name="address"
                    class="form-control"
                    rows="3"
                    placeholder="Enter restaurant address"
                ><?= htmlspecialchars($_POST['address'] ?? ''); ?></textarea>

            </div>


            <div class="col-md-6">

                <label class="form-label">Restaurant Image</label>

                <input
                    type="file"
                    name="image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

                <small class="text-muted">
                    JPG, PNG, WEBP. Maximum 5MB.
                </small>

            </div>


            <div class="col-md-6">

                <label class="form-label">Rating</label>

                <input
                    type="number"
                    name="rating"
                    class="form-control"
                    min="0"
                    max="5"
                    step="0.1"
                    value="<?= htmlspecialchars($_POST['rating'] ?? '0'); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Delivery Time</label>

                <input
                    type="text"
                    name="delivery_time"
                    class="form-control"
                    placeholder="Example: 30-40 min"
                    value="<?= htmlspecialchars($_POST['delivery_time'] ?? ''); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Status</label>

                <select name="status" class="form-select">

                    <option value="active">Active</option>

                    <option value="inactive">Inactive</option>

                </select>

            </div>


            <div class="col-12">

                <button type="submit" class="btn btn-danger px-4">

                    <i class="fa-solid fa-plus"></i>
                    Add Restaurant

                </button>

                <a href="index.php" class="btn btn-secondary px-4">
                    Cancel
                </a>

            </div>

        </div>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
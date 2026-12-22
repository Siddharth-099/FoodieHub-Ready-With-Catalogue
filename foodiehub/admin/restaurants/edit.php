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
    SELECT * FROM restaurants
    WHERE restaurant_id = ?
");

$stmt->execute([$id]);

$restaurant = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$restaurant) {
    header("Location: index.php");
    exit;
}

$pageTitle = "Edit Restaurant";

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
        $errors[] = "Invalid status.";
    }

    $imageName = $restaurant['image'];

    $newImage = null;

    if (
        isset($_FILES['image']) &&
        $_FILES['image']['error'] !== UPLOAD_ERR_NO_FILE
    ) {

        if ($_FILES['image']['error'] !== UPLOAD_ERR_OK) {

            $errors[] = "Image upload failed.";

        } elseif ($_FILES['image']['size'] > 5 * 1024 * 1024) {

            $errors[] = "Image must be below 5MB.";

        } else {

            $allowedTypes = [
                'image/jpeg' => 'jpg',
                'image/png' => 'png',
                'image/webp' => 'webp'
            ];

            $fileType = mime_content_type($_FILES['image']['tmp_name']);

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

                $uploadPath = __DIR__ . '/../../uploads/restaurants/logos/';

                if (!is_dir($uploadPath)) {
                    mkdir($uploadPath, 0755, true);
                }

                if (!move_uploaded_file(
                    $_FILES['image']['tmp_name'],
                    $uploadPath . $newImage
                )) {

                    throw new RuntimeException("Image upload failed.");

                }

            }

            $stmt = $pdo->prepare("
                UPDATE restaurants SET

                    restaurant_name = ?,
                    description = ?,
                    address = ?,
                    city = ?,
                    image = ?,
                    rating = ?,
                    delivery_time = ?,
                    status = ?

                WHERE restaurant_id = ?
            ");

            $stmt->execute([
                $name,
                $description,
                $address,
                $city,
                $imageName,
                $rating,
                $deliveryTime,
                $status,
                $id
            ]);

            if ($newImage !== null && !empty($restaurant['image'])) {

                $oldFile = __DIR__ . '/../../uploads/restaurants/logos/'
                    . basename($restaurant['image']);

                if (is_file($oldFile)) {
                    unlink($oldFile);
                }

            }

            $_SESSION['success'] = "Restaurant updated successfully!";

            header("Location: index.php");
            exit;

        } catch (Throwable $e) {

            if ($newImage !== null) {

                $file = __DIR__ . '/../../uploads/restaurants/logos/' . $newImage;

                if (is_file($file)) {
                    unlink($file);
                }

            }

            $errors[] = "Unable to update restaurant.";

        }

    }

}

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Edit Restaurant</h2>
        <p>Update restaurant information.</p>
    </div>

    <a href="index.php" class="btn btn-secondary">
        Back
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
                    value="<?= htmlspecialchars($_POST['restaurant_name'] ?? $restaurant['restaurant_name']); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">City</label>

                <input
                    type="text"
                    name="city"
                    class="form-control"
                    value="<?= htmlspecialchars($_POST['city'] ?? $restaurant['city'] ?? ''); ?>"
                >

            </div>


            <div class="col-12">

                <label class="form-label">Description</label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="4"
                ><?= htmlspecialchars($_POST['description'] ?? $restaurant['description'] ?? ''); ?></textarea>

            </div>


            <div class="col-12">

                <label class="form-label">Address</label>

                <textarea
                    name="address"
                    class="form-control"
                    rows="3"
                ><?= htmlspecialchars($_POST['address'] ?? $restaurant['address'] ?? ''); ?></textarea>

            </div>


            <div class="col-md-6">

                <label class="form-label">Current Image</label>

                <div class="mb-2">

                    <?php if (!empty($restaurant['image'])): ?>

                        <img
                            src="<?= clean(media_url($restaurant['image'] ?? '', 'uploads/restaurants/logos')) ?>"
                            width="100"
                            height="100"
                            style="object-fit:cover;border-radius:10px;"
                            alt="Restaurant"
                        >

                    <?php else: ?>

                        <p>No image uploaded.</p>

                    <?php endif; ?>

                </div>

                <label class="form-label">Change Image</label>

                <input
                    type="file"
                    name="image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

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
                    value="<?= htmlspecialchars($_POST['rating'] ?? $restaurant['rating']); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Delivery Time</label>

                <input
                    type="text"
                    name="delivery_time"
                    class="form-control"
                    value="<?= htmlspecialchars($_POST['delivery_time'] ?? $restaurant['delivery_time'] ?? ''); ?>"
                >

            </div>


            <div class="col-md-6">

                <label class="form-label">Status</label>

                <select name="status" class="form-select">

                    <option value="active"
                        <?= ($restaurant['status'] === 'active') ? 'selected' : ''; ?>>
                        Active
                    </option>

                    <option value="inactive"
                        <?= ($restaurant['status'] === 'inactive') ? 'selected' : ''; ?>>
                        Inactive
                    </option>

                </select>

            </div>


            <div class="col-12">

                <button class="btn btn-danger px-4">

                    <i class="fa-solid fa-save"></i>
                    Update Restaurant

                </button>

                <a href="index.php" class="btn btn-secondary">
                    Cancel
                </a>

            </div>

        </div>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>  
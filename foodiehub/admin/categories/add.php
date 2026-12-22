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

$pageTitle = "Add Category";

$errors = [];

$categoryName = '';
$description = '';
$status = 'active';

if (empty($_SESSION['csrf_token'])) {
    generateCsrfToken();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if (!verifyCsrfToken($_POST['csrf_token'] ?? '')) {
        $errors[] = "Invalid form request. Please refresh and try again.";
    }

    $categoryName = trim($_POST['category_name'] ?? '');
    $description = trim($_POST['description'] ?? '');
    $status = $_POST['status'] ?? 'active';

    if ($categoryName === '') {
        $errors[] = "Category name is required.";
    } elseif (strlen($categoryName) > 100) {
        $errors[] = "Category name cannot exceed 100 characters.";
    }

    if (!in_array($status, ['active', 'inactive'], true)) {
        $errors[] = "Invalid category status.";
    }

    $imageName = null;

    if (
        isset($_FILES['category_image']) &&
        $_FILES['category_image']['error'] !== UPLOAD_ERR_NO_FILE
    ) {

        $file = $_FILES['category_image'];

        if ($file['error'] !== UPLOAD_ERR_OK) {

            $errors[] = "Image upload failed.";

        } elseif ($file['size'] > 2 * 1024 * 1024) {

            $errors[] = "Image size must be below 2 MB.";

        } else {

            $allowedTypes = [
                'image/jpeg' => 'jpg',
                'image/png' => 'png',
                'image/webp' => 'webp'
            ];

            $fileInfo = new finfo(FILEINFO_MIME_TYPE);
            $mimeType = $fileInfo->file($file['tmp_name']);

            if (!isset($allowedTypes[$mimeType])) {

                $errors[] = "Only JPG, PNG and WEBP images are allowed.";

            } else {

                $uploadDirectory = __DIR__ . '/../../uploads/categories/';

                if (!is_dir($uploadDirectory)) {
                    mkdir($uploadDirectory, 0755, true);
                }

                if (!is_writable($uploadDirectory)) {

                    $errors[] = "Category upload folder is not writable.";

                } else {

                    $imageName = bin2hex(random_bytes(16))
                        . '.' . $allowedTypes[$mimeType];

                }

            }

        }

    }

    if (empty($errors)) {

        try {

            $stmt = $pdo->prepare(
                "INSERT INTO categories
                (category_name, category_image, description, status)
                VALUES (:name, :image, :description, :status)"
            );

            $stmt->execute([
                ':name' => $categoryName,
                ':image' => $imageName,
                ':description' => $description,
                ':status' => $status
            ]);

            if ($imageName !== null) {

                $destination = __DIR__ . '/../../uploads/categories/' . $imageName;

                if (!move_uploaded_file($_FILES['category_image']['tmp_name'], $destination)) {

                    $pdo->prepare(
                        "DELETE FROM categories WHERE category_id = ?"
                    )->execute([$pdo->lastInsertId()]);

                    $errors[] = "Could not save the uploaded image.";

                }

            }

            if (empty($errors)) {
                header("Location: index.php?success=added");
                exit;
            }

        } catch (PDOException $e) {

            if ($imageName !== null && file_exists(
                __DIR__ . '/../../uploads/categories/' . $imageName
            )) {
                unlink(__DIR__ . '/../../uploads/categories/' . $imageName);
            }

            $errors[] = "Unable to add category. Please try again.";

        }

    }

}

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<style>

.category-form-card {
    background: #fff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 5px 25px rgba(0,0,0,.04);
}

.category-form-card label {
    font-weight: 600;
    margin-bottom: 9px;
}

.category-form-card .form-control,
.category-form-card .form-select {
    min-height: 48px;
    border-radius: 8px;
}

.category-form-card textarea.form-control {
    min-height: 130px;
}

.form-heading {
    margin-bottom: 25px;
}

.btn-save {
    background: linear-gradient(135deg,#ff6048,#ed3434);
    color: #fff;
    border: none;
    padding: 11px 25px;
    border-radius: 8px;
    font-weight: 600;
}

.btn-save:hover {
    color: #fff;
    opacity: .9;
}

</style>

<div class="mb-4">

    <h2 class="fw-bold">Add New Category</h2>

    <p class="text-muted">
        Create a new food category for FoodieHub.
    </p>

</div>

<div class="category-form-card">

    <?php if (!empty($errors)): ?>

        <div class="alert alert-danger">

            <?php foreach ($errors as $error): ?>

                <div><?= clean($error); ?></div>

            <?php endforeach; ?>

        </div>

    <?php endif; ?>

    <form method="POST" enctype="multipart/form-data">

        <input
            type="hidden"
            name="csrf_token"
            value="<?= clean(generateCsrfToken()); ?>"
        >

        <div class="row">

            <div class="col-md-6 mb-4">

                <label>Category Name *</label>

                <input
                    type="text"
                    name="category_name"
                    class="form-control"
                    placeholder="Example: Pizza"
                    value="<?= clean($categoryName); ?>"
                    maxlength="100"
                    required
                >

            </div>

            <div class="col-md-6 mb-4">

                <label>Category Status *</label>

                <select name="status" class="form-select">

                    <option value="active" <?= $status === 'active' ? 'selected' : ''; ?>>
                        Active
                    </option>

                    <option value="inactive" <?= $status === 'inactive' ? 'selected' : ''; ?>>
                        Inactive
                    </option>

                </select>

            </div>

            <div class="col-12 mb-4">

                <label>Category Description</label>

                <textarea
                    name="description"
                    class="form-control"
                    placeholder="Enter category description..."
                ><?= clean($description); ?></textarea>

            </div>

            <div class="col-md-6 mb-4">

                <label>Category Image</label>

                <input
                    type="file"
                    name="category_image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

                <small class="text-muted">
                    JPG, PNG or WEBP. Maximum size: 2 MB.
                </small>

            </div>

        </div>

        <hr>

        <div class="d-flex gap-3">

            <button type="submit" class="btn-save">

                <i class="fa-solid fa-floppy-disk me-2"></i>
                Save Category

            </button>

            <a href="index.php" class="btn btn-secondary">
                Cancel
            </a>

        </div>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
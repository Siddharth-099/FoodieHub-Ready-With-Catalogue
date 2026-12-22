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

$pageTitle = "Edit Category";

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$id || $id < 1) {
    header("Location: index.php");
    exit;
}

$stmt = $pdo->prepare(
    "SELECT * FROM categories WHERE category_id = ?"
);

$stmt->execute([$id]);

$category = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$category) {
    header("Location: index.php?error=notfound");
    exit;
}

$errors = [];

$categoryName = $category['category_name'];
$description = $category['description'] ?? '';
$status = $category['status'];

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

    $newImage = null;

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

                    $newImage = bin2hex(random_bytes(16))
                        . '.' . $allowedTypes[$mimeType];

                }

            }

        }

    }

    if (empty($errors)) {

        try {

            $finalImage = $newImage ?? $category['category_image'];

            $stmt = $pdo->prepare(
                "UPDATE categories
                 SET category_name = :name,
                     category_image = :image,
                     description = :description,
                     status = :status
                 WHERE category_id = :id"
            );

            $stmt->execute([
                ':name' => $categoryName,
                ':image' => $finalImage,
                ':description' => $description,
                ':status' => $status,
                ':id' => $id
            ]);

            if ($newImage !== null) {

                $destination = __DIR__ . '/../../uploads/categories/' . $newImage;

                if (!move_uploaded_file($_FILES['category_image']['tmp_name'], $destination)) {

                    $rollback = $pdo->prepare(
                        "UPDATE categories
                         SET category_image = ?
                         WHERE category_id = ?"
                    );

                    $rollback->execute([
                        $category['category_image'],
                        $id
                    ]);

                    $errors[] = "Could not save the new image.";

                } else {

                    if (!empty($category['category_image'])) {

                        $oldImage = basename($category['category_image']);

                        $oldPath = __DIR__ . '/../../uploads/categories/' . $oldImage;

                        if (is_file($oldPath)) {
                            unlink($oldPath);
                        }

                    }

                }

            }

            if (empty($errors)) {
                header("Location: index.php?success=updated");
                exit;
            }

        } catch (PDOException $e) {

            $errors[] = "Unable to update category. Please try again.";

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

.current-image {
    width: 100px;
    height: 100px;
    object-fit: cover;
    border-radius: 10px;
    border: 1px solid #ddd;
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

    <h2 class="fw-bold">Edit Category</h2>

    <p class="text-muted">
        Update your existing food category.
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
                ><?= clean($description); ?></textarea>

            </div>

            <div class="col-md-6 mb-4">

                <label>Current Category Image</label>

                <div class="mt-2">

                    <?php if (!empty($category['category_image'])): ?>

                        <?php
                        $currentImage = media_url($category['category_image'] ?? '', 'uploads/categories');
                        ?>

                        <img
                            src="<?= clean($currentImage); ?>"
                            class="current-image"
                            alt="Current category image"
                        >

                    <?php else: ?>

                        <p class="text-muted">No image uploaded.</p>

                    <?php endif; ?>

                </div>

            </div>

            <div class="col-md-6 mb-4">

                <label>Upload New Image</label>

                <input
                    type="file"
                    name="category_image"
                    class="form-control"
                    accept=".jpg,.jpeg,.png,.webp"
                >

                <small class="text-muted">
                    Leave empty to keep the current image.
                    Maximum size: 2 MB.
                </small>

            </div>

        </div>

        <hr>

        <div class="d-flex gap-3">

            <button type="submit" class="btn-save">

                <i class="fa-solid fa-floppy-disk me-2"></i>
                Update Category

            </button>

            <a href="index.php" class="btn btn-secondary">
                Cancel
            </a>

        </div>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
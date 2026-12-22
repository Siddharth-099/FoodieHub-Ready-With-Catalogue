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

$pageTitle = "Delete Category";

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

$error = '';

if (empty($_SESSION['csrf_token'])) {
    generateCsrfToken();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if (!verifyCsrfToken($_POST['csrf_token'] ?? '')) {

        $error = "Invalid form request. Please refresh and try again.";

    } else {

        try {

            $stmt = $pdo->prepare(
                "DELETE FROM categories WHERE category_id = ?"
            );

            $stmt->execute([$id]);

            if (!empty($category['category_image'])) {

                $imageName = basename($category['category_image']);

                $imagePath = __DIR__ .
                    '/../../uploads/categories/' . $imageName;

                if (is_file($imagePath)) {
                    unlink($imagePath);
                }

            }

            header("Location: index.php?success=deleted");
            exit;

        } catch (PDOException $e) {

            $error = "This category cannot be deleted because it may be linked to food products. Remove or reassign those products first.";

        }

    }

}

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<style>

.delete-card {
    background: #fff;
    padding: 40px;
    border-radius: 15px;
    text-align: center;
    max-width: 650px;
    margin: 30px auto;
    box-shadow: 0 5px 25px rgba(0,0,0,.04);
}

.delete-icon {
    width: 75px;
    height: 75px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #ffeaea;
    color: #e74c3c;
    border-radius: 50%;
    font-size: 30px;
    margin: 0 auto 20px;
}

.delete-btn {
    background: #e74c3c;
    color: #fff;
    border: none;
    padding: 11px 25px;
    border-radius: 8px;
    font-weight: 600;
}

.delete-btn:hover {
    background: #c0392b;
}

</style>

<div class="mb-4">

    <h2 class="fw-bold">Delete Category</h2>

    <p class="text-muted">
        Review the category before deleting it.
    </p>

</div>

<div class="delete-card">

    <div class="delete-icon">

        <i class="fa-solid fa-trash"></i>

    </div>

    <h3 class="fw-bold mb-3">Are You Sure?</h3>

    <p class="text-muted">
        You are about to delete this category:
    </p>

    <h4 class="mb-3">
        <?= clean($category['category_name']); ?>
    </h4>

    <div class="alert alert-warning">

        This action cannot be undone.

    </div>

    <?php if ($error !== ''): ?>

        <div class="alert alert-danger">
            <?= clean($error); ?>
        </div>

    <?php endif; ?>

    <form method="POST">

        <input
            type="hidden"
            name="csrf_token"
            value="<?= clean(generateCsrfToken()); ?>"
        >

        <div class="d-flex justify-content-center gap-3">

            <button type="submit" class="delete-btn">

                <i class="fa-solid fa-trash me-2"></i>
                Yes, Delete Category

            </button>

            <a href="index.php" class="btn btn-secondary">
                Cancel
            </a>

        </div>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
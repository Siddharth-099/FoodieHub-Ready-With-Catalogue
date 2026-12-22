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
    SELECT * FROM restaurants
    WHERE restaurant_id = ?
");

$stmt->execute([$id]);

$restaurant = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$restaurant) {

    $_SESSION['error'] = "Restaurant not found.";

    header("Location: index.php");
    exit;

}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    try {

        $stmt = $pdo->prepare("
            DELETE FROM restaurants
            WHERE restaurant_id = ?
        ");

        $stmt->execute([$id]);

        if (!empty($restaurant['image'])) {

            $file = __DIR__ . '/../../uploads/restaurants/logos/'
                . basename($restaurant['image']);

            if (is_file($file)) {
                unlink($file);
            }

        }

        $_SESSION['success'] = "Restaurant deleted successfully!";

        header("Location: index.php");
        exit;

    } catch (PDOException $e) {

        $_SESSION['error'] = "Restaurant cannot be deleted because it may be linked to other records.";

        header("Location: index.php");
        exit;

    }

}

$pageTitle = "Delete Restaurant";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Delete Restaurant</h2>
        <p>Review before deleting.</p>
    </div>

</div>


<div class="table-card text-center mx-auto" style="max-width:750px;">

    <div class="mb-4">

        <i class="fa-solid fa-trash-can fa-4x text-danger"></i>

    </div>

    <h2>Are You Sure?</h2>

    <p class="text-muted mt-3">
        You are about to delete this restaurant:
    </p>

    <h3 class="mb-4">
        <?= htmlspecialchars($restaurant['restaurant_name']); ?>
    </h3>

    <div class="alert alert-warning">
        This action cannot be undone.
    </div>

    <form method="POST">

        <button type="submit" class="btn btn-danger px-4">

            <i class="fa-solid fa-trash"></i>
            Yes, Delete Restaurant

        </button>

        <a href="index.php" class="btn btn-secondary px-4">
            Cancel
        </a>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
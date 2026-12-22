<?php

session_start();

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/functions.php';

if (!isset($_SESSION['admin_id'])) {
    redirect(app_url('admin/login.php'));
    exit;
}

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    header("Location: index.php");
    exit;
}

$userId = (int) $_GET['id'];

$stmt = $pdo->prepare(
    "SELECT user_id, full_name, email
     FROM users
     WHERE user_id = ?"
);

$stmt->execute([$userId]);

$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user) {
    header("Location: index.php");
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    try {

        $stmt = $pdo->prepare(
            "DELETE FROM users WHERE user_id = ?"
        );

        $stmt->execute([$userId]);

        header("Location: index.php?success=deleted");
        exit;

    } catch (PDOException $e) {

        $error = "Customer cannot be deleted because related records exist.";

    }

}

$pageTitle = "Delete Customer";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <h2>Delete Customer</h2>

</div>

<div class="table-card text-center">

    <div class="mb-4">

        <i class="fa-solid fa-trash-can text-danger fa-4x"></i>

    </div>

    <h3>Are You Sure?</h3>

    <p class="mt-3">
        You are about to delete this customer:
    </p>

    <h4><?= clean($user['full_name']); ?></h4>

    <p><?= clean($user['email']); ?></p>

    <div class="alert alert-warning">
        This action cannot be undone.
    </div>

    <?php if (!empty($error)): ?>

        <div class="alert alert-danger">
            <?= clean($error); ?>
        </div>

    <?php endif; ?>

    <form method="POST">

        <button type="submit" class="btn btn-danger">
            <i class="fa-solid fa-trash"></i>
            Yes, Delete Customer
        </button>

        <a href="index.php" class="btn btn-secondary">
            Cancel
        </a>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
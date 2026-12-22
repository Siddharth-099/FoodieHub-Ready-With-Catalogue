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

$stmt = $pdo->prepare("SELECT * FROM users WHERE user_id = ?");
$stmt->execute([$userId]);

$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user) {
    die("Customer not found!");
}

$error = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $fullName = trim($_POST['full_name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $phone = trim($_POST['phone'] ?? '');
    $status = $_POST['status'] ?? '';

    if ($fullName === '' || $email === '') {

        $error = "Name and email are required.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $error = "Please enter a valid email.";

    } elseif (!in_array($status, ['active', 'blocked'], true)) {

        $error = "Invalid customer status.";

    } else {

        try {

            $stmt = $pdo->prepare(
                "UPDATE users
                 SET full_name = ?,
                     email = ?,
                     phone = ?,
                     status = ?
                 WHERE user_id = ?"
            );

            $stmt->execute([
                $fullName,
                $email,
                $phone !== '' ? $phone : null,
                $status,
                $userId
            ]);

            header("Location: index.php?success=updated");
            exit;

        } catch (PDOException $e) {

            if ($e->getCode() === '23000') {
                $error = "This email address is already registered.";
            } else {
                $error = "Unable to update customer.";
            }

        }

    }

}

$pageTitle = "Edit Customer";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

?>

<div class="dashboard-heading">

    <div>
        <h2>Edit Customer</h2>
        <p>Update customer information.</p>
    </div>

</div>

<div class="table-card">

    <?php if ($error): ?>

        <div class="alert alert-danger">
            <?= clean($error); ?>
        </div>

    <?php endif; ?>

    <form method="POST">

        <div class="mb-3">

            <label class="form-label">Full Name</label>

            <input type="text"
                   name="full_name"
                   class="form-control"
                   value="<?= clean($user['full_name']); ?>"
                   required>

        </div>

        <div class="mb-3">

            <label class="form-label">Email Address</label>

            <input type="email"
                   name="email"
                   class="form-control"
                   value="<?= clean($user['email']); ?>"
                   required>

        </div>

        <div class="mb-3">

            <label class="form-label">Phone Number</label>

            <input type="text"
                   name="phone"
                   class="form-control"
                   value="<?= clean($user['phone'] ?? ''); ?>">

        </div>

        <div class="mb-3">

            <label class="form-label">Customer Status</label>

            <select name="status" class="form-select">

                <option value="active"
                    <?= $user['status'] === 'active' ? 'selected' : ''; ?>>
                    Active
                </option>

                <option value="blocked"
                    <?= $user['status'] === 'blocked' ? 'selected' : ''; ?>>
                    Blocked
                </option>

            </select>

        </div>

        <button type="submit" class="btn btn-primary">
            Update Customer
        </button>

        <a href="index.php" class="btn btn-secondary">
            Cancel
        </a>

    </form>

</div>

<?php require_once __DIR__ . '/../includes/footer.php'; ?>
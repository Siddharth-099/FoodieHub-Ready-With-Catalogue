<?php
if (session_status() === PHP_SESSION_NONE) session_start();
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/functions.php';
if (isAdminLoggedIn()) redirect(app_url('admin/dashboard.php'));
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) $error = 'Session expired. Refresh and try again.';
    else {
        $email = strtolower(trim($_POST['email'] ?? ''));
        $password = $_POST['password'] ?? '';
        $s = $pdo->prepare('SELECT * FROM admins WHERE email=? LIMIT 1');
        $s->execute([$email]);
        $admin = $s->fetch();
        if ($admin && password_verify($password, $admin['password'])) {
            session_regenerate_id(true);
            $_SESSION['admin_id'] = (int)$admin['admin_id'];
            $_SESSION['admin_name'] = $admin['name'];
            redirect(app_url('admin/dashboard.php'));
        }
        $error = 'Invalid email or password.';
    }
}
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Admin Login | FoodieHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<?= app_url('assets/css/admin.css') ?>">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        .admin-login-body {
            font-family: 'DM Sans', sans-serif;
            background: linear-gradient(135deg, #fff0e8, #ffe2d9)
        }

        .login-card {
            border: 1px solid #f3e7df;
            border-radius: 24px
        }

        .login-card h2 {
            font-size: 36px
        }

        .login-card h2 span {
            color: #f15b3d
        }
    </style>
</head>

<body class="admin-login-body">
    <div class="login-container">
        <div class="login-card">
            <h2 class="text-center fw-bold">Foodie<span>Hub</span></h2>
            <p class="text-center text-muted mb-4">Administrator sign in</p><?php if ($error): ?><div class="alert alert-danger"><?= clean($error) ?></div><?php endif; ?><form method="post"><?= csrf_field() ?><div class="mb-3"><label class="form-label">Email address</label><input type="email" name="email" class="form-control" autocomplete="username" required></div>
                <div class="mb-4"><label class="form-label">Password</label><input type="password" name="password" class="form-control" autocomplete="current-password" required></div><button class="btn btn-danger w-100">Login to Dashboard</button>
            </form>
            <p class="text-center mt-4 mb-0"><a href="<?= app_url('index.php') ?>">Back to FoodieHub</a></p>
        </div>
    </div>
</body>

</html>
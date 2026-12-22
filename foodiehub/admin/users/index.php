
<?php

$pageTitle = "Customer Management";

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';

// Search functionality
$search = trim($_GET['search'] ?? '');

// Fetch customers
if ($search !== '') {

    $sql = "SELECT *
            FROM users
            WHERE full_name LIKE :search
            OR email LIKE :search
            OR phone LIKE :search
            ORDER BY user_id DESC";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        ':search' => "%$search%"
    ]);

} else {

    $stmt = $pdo->query(
        "SELECT * FROM users ORDER BY user_id DESC"
    );

}

$users = $stmt->fetchAll(PDO::FETCH_ASSOC);

$totalUsers = count($users);

?>

<div class="dashboard-heading">

    <div>

        <h2>Customer Management</h2>

        <p>
            Manage all registered customers of FoodieHub.
        </p>

    </div>

</div>


<div class="table-card">

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>

            <h5>All Customers</h5>

            <p class="text-muted mb-0">
                Total Customers: <?= $totalUsers; ?>
            </p>

        </div>


        <form method="GET" class="d-flex">

            <input
                type="text"
                name="search"
                class="form-control"
                placeholder="Search customer..."
                value="<?= clean($search); ?>"
            >

            <button class="btn btn-dark ms-2" type="submit">

                <i class="fa-solid fa-search"></i>

            </button>

            <?php if ($search !== ''): ?>

                <a href="index.php" class="btn btn-secondary ms-2">
                    Reset
                </a>

            <?php endif; ?>

        </form>

    </div>


    <div class="table-responsive">

        <table class="table align-middle">

            <thead>

                <tr>

                    <th>ID</th>
                    <th>Profile</th>
                    <th>Customer Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Status</th>
                    <th>Registered</th>
                    <th>Actions</th>

                </tr>

            </thead>


            <tbody>

                <?php if (empty($users)): ?>

                    <tr>

                        <td colspan="8" class="text-center py-5">

                            <i class="fa-solid fa-users fa-3x text-muted mb-3"></i>

                            <h5>No Customers Found</h5>

                            <p class="text-muted">
                                No registered customers available.
                            </p>

                        </td>

                    </tr>

                <?php else: ?>

                    <?php foreach ($users as $user): ?>

                        <tr>

                            <td>
                                #<?= (int)$user['user_id']; ?>
                            </td>


                            <td>

                                <?php if (!empty($user['profile_image'])): ?>

                                    <img
                                        src="/uploads/users/<?= rawurlencode(basename($user['profile_image'])); ?>"
                                        width="45"
                                        height="45"
                                        style="object-fit:cover;border-radius:50%;"
                                        alt="Customer"
                                    >

                                <?php else: ?>

                                    <div
                                        class="rounded-circle bg-light d-flex align-items-center justify-content-center"
                                        style="width:45px;height:45px;"
                                    >

                                        <i class="fa-solid fa-user text-secondary"></i>

                                    </div>

                                <?php endif; ?>

                            </td>


                            <td>

                                <strong>
                                    <?= clean($user['full_name']); ?>
                                </strong>

                            </td>


                            <td>
                                <?= clean($user['email']); ?>
                            </td>


                            <td>
                                <?= clean($user['phone'] ?? 'N/A'); ?>
                            </td>


                            <td>

                                <?php if ($user['status'] === 'active'): ?>

                                    <span class="badge bg-success">
                                        Active
                                    </span>

                                <?php else: ?>

                                    <span class="badge bg-danger">
                                        Blocked
                                    </span>

                                <?php endif; ?>

                            </td>


                            <td>

                                <?= date(
                                    'd M Y',
                                    strtotime($user['created_at'])
                                ); ?>

                            </td>


                            <td>

                                <div class="d-flex gap-2">

                                    <!-- View Customer -->

                                    <a
                                        href="details.php?id=<?= (int)$user['user_id']; ?>"
                                        class="btn btn-info btn-sm text-white"
                                        title="View Customer"
                                    >

                                        <i class="fa-solid fa-eye"></i>

                                    </a>


                                    <!-- Edit Customer -->

                                    <a
                                        href="edit.php?id=<?= (int)$user['user_id']; ?>"
                                        class="btn btn-primary btn-sm"
                                        title="Edit Customer"
                                    >

                                        <i class="fa-solid fa-pen"></i>

                                    </a>


                                    <!-- Delete Customer -->

                                    <a
                                        href="delete.php?id=<?= (int)$user['user_id']; ?>"
                                        class="btn btn-danger btn-sm"
                                        title="Delete Customer"
                                    >

                                        <i class="fa-solid fa-trash"></i>

                                    </a>

                                </div>

                            </td>

                        </tr>

                    <?php endforeach; ?>

                <?php endif; ?>

            </tbody>

        </table>

    </div>

</div>


<?php require_once __DIR__ . '/../includes/footer.php'; ?>

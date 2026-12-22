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

$pageTitle = "Manage Categories";

// Search
$search = trim($_GET['search'] ?? '');

// Pagination
$limit = 8;
$page = max(1, (int)($_GET['page'] ?? 1));
$offset = ($page - 1) * $limit;

// Total Categories
$countSql = "SELECT COUNT(*) FROM categories WHERE category_name LIKE :search";

$countStmt = $pdo->prepare($countSql);
$countStmt->execute([
    ':search' => '%' . $search . '%'
]);

$totalCategories = (int)$countStmt->fetchColumn();

$totalPages = (int)ceil($totalCategories / $limit);

// Fetch Categories
$sql = "SELECT category_id, category_name, category_image,
               description, status, created_at
        FROM categories
        WHERE category_name LIKE :search
        ORDER BY category_id DESC
        LIMIT :limit OFFSET :offset";

$stmt = $pdo->prepare($sql);

$stmt->bindValue(':search', '%' . $search . '%', PDO::PARAM_STR);
$stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
$stmt->bindValue(':offset', $offset, PDO::PARAM_INT);

$stmt->execute();

$categories = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Header
require_once __DIR__ . '/../includes/header.php';

// Sidebar
require_once __DIR__ . '/../includes/sidebar.php';

?>

<style>
    .category-heading {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        flex-wrap: wrap;
        gap: 15px;
    }

    .category-heading h2 {
        font-weight: 700;
        margin-bottom: 5px;
        color: #20212d;
    }

    .category-heading p {
        color: #858895;
        margin: 0;
    }

    .category-card {
        background: #ffffff;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 5px 25px rgba(0, 0, 0, 0.04);
    }

    .category-search {
        max-width: 350px;
    }

    .category-search .form-control {
        min-height: 44px;
        border-radius: 8px;
    }

    .category-table th {
        color: #858895;
        font-size: 13px;
        font-weight: 600;
        white-space: nowrap;
        padding: 16px 12px;
    }

    .category-table td {
        padding: 15px 12px;
        vertical-align: middle;
        color: #424451;
    }

    .category-image {
        width: 55px;
        height: 55px;
        object-fit: cover;
        border-radius: 10px;
        border: 1px solid #eeeeee;
    }

    .category-placeholder {
        width: 55px;
        height: 55px;
        background: #fff0ec;
        color: #ff6048;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 10px;
        font-size: 22px;
    }

    .status-active {
        background: #e5f8ed;
        color: #219653;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
    }

    .status-inactive {
        background: #fff0e5;
        color: #e67e22;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
    }

    .action-btn {
        width: 34px;
        height: 34px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 7px;
        text-decoration: none;
        margin-right: 4px;
    }

    .edit-btn {
        background: #eaf1ff;
        color: #3767d5;
    }

    .delete-btn {
        background: #ffeaea;
        color: #e74c3c;
    }

    .add-category-btn {
        background: linear-gradient(135deg, #ff6048, #ed3434);
        color: white;
        padding: 11px 18px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 600;
    }

    .add-category-btn:hover {
        color: white;
        opacity: 0.9;
    }

    .pagination .page-link {
        color: #ff6048;
    }

    .pagination .active .page-link {
        background: #ff6048;
        border-color: #ff6048;
        color: white;
    }

    .empty-message {
        padding: 45px 15px;
        text-align: center;
        color: #858895;
    }
</style>

<?php if (($_GET['success'] ?? '') === 'added'): ?>

    <div class="alert alert-success">
        Category added successfully!
    </div>

<?php elseif (($_GET['success'] ?? '') === 'updated'): ?>

    <div class="alert alert-success">
        Category updated successfully!
    </div>

<?php elseif (($_GET['success'] ?? '') === 'deleted'): ?>

    <div class="alert alert-success">
        Category deleted successfully!
    </div>

<?php elseif (($_GET['error'] ?? '') === 'notfound'): ?>

    <div class="alert alert-warning">
        Category not found.
    </div>

<?php endif; ?>

<!-- Page Heading -->

<div class="category-heading">

    <div>
        <h2>Category Management</h2>
        <p>Manage all food categories of FoodieHub.</p>
    </div>

    <a href="add.php" class="add-category-btn">
        <i class="fa-solid fa-plus me-2"></i>
        Add New Category
    </a>

</div>

<!-- Category Card -->

<div class="category-card">

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>
            <h5 class="fw-bold mb-1">All Categories</h5>

            <small class="text-muted">
                Total Categories: <?= $totalCategories; ?>
            </small>
        </div>

        <!-- Search Form -->

        <form method="GET" action="index.php" class="category-search">

            <div class="input-group">

                <input
                    type="search"
                    name="search"
                    class="form-control"
                    placeholder="Search category..."
                    value="<?= clean($search); ?>"
                >

                <button type="submit" class="btn btn-dark">
                    <i class="fa-solid fa-magnifying-glass"></i>
                </button>

            </div>

        </form>

    </div>

    <!-- Table -->

    <div class="table-responsive">

        <table class="table category-table">

            <thead>

                <tr>
                    <th>ID</th>
                    <th>IMAGE</th>
                    <th>CATEGORY NAME</th>
                    <th>DESCRIPTION</th>
                    <th>STATUS</th>
                    <th>CREATED DATE</th>
                    <th>ACTIONS</th>
                </tr>

            </thead>

            <tbody>

                <?php if (!empty($categories)): ?>

                    <?php foreach ($categories as $category): ?>

                        <?php
                        $imagePath = media_url(
                            $category['category_image'] ?? '',
                            'uploads/categories'
                        );
                        ?>

                        <tr>

                            <td>
                                #<?= (int)$category['category_id']; ?>
                            </td>

                            <td>

                                <?php if (!empty($category['category_image'])): ?>

                                    <img
                                        src="<?= clean($imagePath); ?>"
                                        class="category-image"
                                        alt="<?= clean($category['category_name']); ?>"
                                    >

                                <?php else: ?>

                                    <div class="category-placeholder">
                                        <i class="fa-solid fa-utensils"></i>
                                    </div>

                                <?php endif; ?>

                            </td>

                            <td class="fw-semibold">
                                <?= clean($category['category_name']); ?>
                            </td>

                            <td>
                                <?= clean(
                                    strlen($category['description'] ?? '') > 45
                                        ? substr($category['description'], 0, 45) . '...'
                                        : ($category['description'] ?? 'No description')
                                ); ?>
                            </td>

                            <td>

                                <?php if ($category['status'] === 'active'): ?>

                                    <span class="status-active">
                                        Active
                                    </span>

                                <?php else: ?>

                                    <span class="status-inactive">
                                        Inactive
                                    </span>

                                <?php endif; ?>

                            </td>

                            <td>
                                <?= date('d M Y', strtotime($category['created_at'])); ?>
                            </td>

                            <td>

                                <a
                                    href="edit.php?id=<?= (int)$category['category_id']; ?>"
                                    class="action-btn edit-btn"
                                    title="Edit Category"
                                >
                                    <i class="fa-solid fa-pen"></i>
                                </a>

                                <a
                                    href="delete.php?id=<?= (int)$category['category_id']; ?>"
                                    class="action-btn delete-btn"
                                    title="Delete Category"
                                >
                                    <i class="fa-solid fa-trash"></i>
                                </a>

                            </td>

                        </tr>

                    <?php endforeach; ?>

                <?php else: ?>

                    <tr>

                        <td colspan="7">

                            <div class="empty-message">

                                <i class="fa-solid fa-folder-open fa-3x mb-3"></i>

                                <h5>No Categories Found</h5>

                                <p class="mb-0">
                                    Start by adding your first food category.
                                </p>

                            </div>

                        </td>

                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>

    <!-- Pagination -->

    <?php if ($totalPages > 1): ?>

        <nav class="mt-4">

            <ul class="pagination justify-content-end">

                <?php for ($i = 1; $i <= $totalPages; $i++): ?>

                    <li class="page-item <?= $page === $i ? 'active' : ''; ?>">

                        <a
                            class="page-link"
                            href="?page=<?= $i; ?>&search=<?= urlencode($search); ?>"
                        >
                            <?= $i; ?>
                        </a>

                    </li>

                <?php endfor; ?>

            </ul>

        </nav>

    <?php endif; ?>

</div>

<?php

require_once __DIR__ . '/../includes/footer.php';

?>
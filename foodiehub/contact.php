<?php require_once __DIR__ . '/includes/functions.php';
$sent = false;
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $msg = trim($_POST['message'] ?? '');
    if ($name && filter_var($email, FILTER_VALIDATE_EMAIL) && $msg) {
        $sent = true;
    }
}
$pageTitle = 'Contact FoodieHub';
require __DIR__ . '/includes/header.php'; ?><section class="page-hero">
    <div class="container">
        <div class="eyebrow">We're listening</div>
        <h1>How can we help?</h1>
        <p class="text-secondary mb-0">Questions about an order or just want to say hello?</p>
    </div>
</section>
<section class="section-space">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-5">
                <h2 class="section-title">Get in touch</h2>
                <p class="text-secondary">Send us a message and our support team will get back to you. This demo form displays a confirmation locally; connect an email service before launch.</p>
                <p><i class="fa-regular fa-clock text-danger me-2"></i> Daily, 9 AM – 10 PM</p>
                <p><i class="fa-solid fa-envelope text-danger me-2"></i> support@foodiehub.example</p>
            </div>
            <div class="col-lg-7">
                <div class="content-card p-4 p-lg-5"><?php if ($sent): ?><div class="alert alert-success">Thanks, <?= clean($name) ?>. Your message has been received in this demo.</div><?php endif; ?><form method="post"><?= csrf_field() ?><label class="form-label">Your name</label><input class="form-control mb-3" name="name" required><label class="form-label">Email address</label><input class="form-control mb-3" type="email" name="email" required><label class="form-label">Message</label><textarea class="form-control mb-3" name="message" rows="5" required></textarea><button class="btn btn-brand">Send message</button></form>
                </div>
            </div>
        </div>
    </div>
</section><?php require __DIR__ . '/includes/footer.php'; ?>
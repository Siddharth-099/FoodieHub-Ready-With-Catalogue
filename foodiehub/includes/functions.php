<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Application URL
if (!defined('APP_BASE_URL')) {

    $script = str_replace(
        '\\',
        '/',
        $_SERVER['SCRIPT_NAME'] ?? ''
    );

    define(
        'APP_BASE_URL',
        (
            strpos($script, '/foodiehub/') === 0 ||
            $script === '/foodiehub'
        ) ? '/foodiehub' : ''
    );
}

// URL helper
function app_url(string $path = ''): string
{

    return APP_BASE_URL . '/' . ltrim($path, '/');
}

// Secure output
function clean($value): string
{

    return htmlspecialchars(
        (string)($value ?? ''),
        ENT_QUOTES,
        'UTF-8'
    );
}

// Redirect
function redirect(string $url): never
{

    header('Location: ' . $url);
    exit;
}

// Authentication
function isUserLoggedIn(): bool
{

    return !empty($_SESSION['user_id']) ||
        !empty($_SESSION['customer_id']);
}

function isAdminLoggedIn(): bool
{

    return !empty($_SESSION['admin_id']);
}

function getUserId(): ?int
{

    if (isset($_SESSION['user_id'])) {
        return (int) $_SESSION['user_id'];
    }

    if (isset($_SESSION['customer_id'])) {
        return (int) $_SESSION['customer_id'];
    }

    return null;
}

// Price formatting
function formatPrice($amount): string
{

    return '₹' . number_format((float)$amount, 2);
}

// CSRF Token
function csrf_token(): string
{

    if (empty($_SESSION['csrf_token'])) {

        $_SESSION['csrf_token'] = bin2hex(
            random_bytes(32)
        );
    }

    return $_SESSION['csrf_token'];
}

// Compatibility with existing category files
function generateCsrfToken(): string
{

    return csrf_token();
}

function verify_csrf(): bool
{

    return isset(
        $_POST['csrf_token'],
        $_SESSION['csrf_token']
    ) && hash_equals(
        $_SESSION['csrf_token'],
        (string) $_POST['csrf_token']
    );
}

function verifyCsrfToken($token): bool
{

    return isset($_SESSION['csrf_token']) &&
        is_string($token) &&
        hash_equals(
            $_SESSION['csrf_token'],
            $token
        );
}

// CSRF Form Field
function csrf_field(): string
{

    return '<input type="hidden" name="csrf_token" value="' .
        clean(csrf_token()) .
        '">';
}

// User authentication
function require_user(): void
{

    if (!isUserLoggedIn()) {

        redirect(
            app_url(
                'auth/login.php?next=' .
                    rawurlencode(
                        $_SERVER['REQUEST_URI'] ??
                            app_url('user/profile.php')
                    )
            )
        );
    }
}

// Image URL
function image_url(
    ?string $path,
    string $fallback = 'assets/images/food/placeholder.svg'
): string {

    $path = trim((string)$path);

    if ($path === '') {
        return app_url($fallback);
    }

    if (preg_match('~^https?://~i', $path)) {
        return $path;
    }

    return app_url(ltrim($path, '/'));
}

// Media URL
function media_url(
    ?string $path,
    string $folder,
    string $fallback = 'assets/images/food/placeholder.svg'
): string {

    $path = trim((string)$path);

    if ($path === '') {
        return app_url($fallback);
    }

    if (preg_match('~^https?://~i', $path)) {
        return $path;
    }

    if (str_starts_with($path, 'uploads/')) {
        return app_url($path);
    }

    return app_url(
        trim($folder, '/') .
            '/' .
            rawurlencode(basename($path))
    );
}

// Cart count
function cart_count(): int
{

    $cart = $_SESSION['cart'] ?? [];

    return array_sum(
        array_map(
            'intval',
            is_array($cart) ? $cart : []
        )
    );
}

// Flash messages
function flash(
    string $key,
    ?string $message = null
): ?string {

    if ($message !== null) {

        $_SESSION['_flash'][$key] = $message;

        return null;
    }

    $value = $_SESSION['_flash'][$key] ?? null;

    unset($_SESSION['_flash'][$key]);

    return $value;
}

?>
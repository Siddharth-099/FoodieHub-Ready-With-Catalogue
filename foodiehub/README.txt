FOODIEHUB - PHP + MySQL FOOD DELIVERY DEMO

RUN LOCALLY
1. Extract this folder into your PHP server document root (for example htdocs/foodiehub).
2. Open MySQL and import database/foodiehub.sql into your database server. If the foodiehub database already exists, do not import the CREATE DATABASE statements again; back it up first.
3. Open config/database.php and set your local MySQL username/password.
4. Ensure the PHP extensions PDO and pdo_mysql are enabled.
5. Start Apache/PHP and open http://localhost/foodiehub/ (or your configured local port).

FEATURES
- Customer registration/login, profile and addresses
- Restaurant and menu browsing, search, product detail
- Session cart, checkout, orders and order tracking
- Wishlist
- Admin dashboard, category/restaurant/product/customer/order/payment/coupon management

IMPORTANT BEFORE PUBLIC LAUNCH
- UPI and Card are DEMO-only payment records. No real payment gateway is connected. Integrate a provider such as Razorpay/Stripe and verify server-side webhooks before accepting real payments.
- Password reset email delivery and contact form email delivery are not configured.
- Configure HTTPS, production database credentials, secure backups, error logging, rate limiting and CSRF/session settings before deployment.
- Keep uploads writable and restrict uploaded file types on the server.

DEMO CATALOGUE
Run database/seed-demo-data.sql in MySQL Workbench to add 18 categories, 15 sample restaurants and 180 sample food products (10 per category). These are fictional demo listings for development, not verified businesses.

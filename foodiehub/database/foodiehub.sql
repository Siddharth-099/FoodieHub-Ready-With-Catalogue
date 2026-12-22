CREATE DATABASE foodiehub;

USE foodiehub;

USE foodiehub;

CREATE TABLE users (

    user_id INT AUTO_INCREMENT PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    phone VARCHAR(15) UNIQUE,

    password VARCHAR(255) NOT NULL,

    profile_image VARCHAR(255),

    status ENUM('active', 'blocked') DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE admins (

    admin_id INT AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    password VARCHAR(255) NOT NULL,

    role ENUM('super_admin', 'admin') DEFAULT 'admin',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);


CREATE TABLE categories (

    category_id INT AUTO_INCREMENT PRIMARY KEY,

    category_name VARCHAR(100) NOT NULL,

    category_image VARCHAR(255),

    description TEXT,

    status ENUM('active', 'inactive') DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE restaurants (

    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,

    restaurant_name VARCHAR(150) NOT NULL,

    description TEXT,

    address TEXT,

    city VARCHAR(100),

    image VARCHAR(255),

    rating DECIMAL(2,1) DEFAULT 0,

    delivery_time VARCHAR(50),

    status ENUM('active', 'inactive') DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE products (

    product_id INT AUTO_INCREMENT PRIMARY KEY,

    restaurant_id INT NOT NULL,

    category_id INT NOT NULL,

    product_name VARCHAR(150) NOT NULL,

    description TEXT,

    price DECIMAL(10,2) NOT NULL,

    discount DECIMAL(5,2) DEFAULT 0,

    product_image VARCHAR(255),

    is_available BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)

);

CREATE TABLE addresses (

    address_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    full_address TEXT NOT NULL,

    city VARCHAR(100),

    pincode VARCHAR(10),

    landmark VARCHAR(150),

    is_default BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

CREATE TABLE orders (

    order_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    address_id INT NOT NULL,

    total_amount DECIMAL(10,2) NOT NULL,

    discount_amount DECIMAL(10,2) DEFAULT 0,

    delivery_charge DECIMAL(10,2) DEFAULT 0,

    final_amount DECIMAL(10,2) NOT NULL,

    order_status ENUM(
        'pending',
        'confirmed',
        'preparing',
        'out_for_delivery',
        'delivered',
        'cancelled'
    ) DEFAULT 'pending',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (address_id)
    REFERENCES addresses(address_id)

);



CREATE TABLE order_items (

    order_item_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT NOT NULL,

    price DECIMAL(10,2) NOT NULL,

    subtotal DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)

);

CREATE TABLE payments (

    payment_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT NOT NULL,

    payment_method ENUM(
        'cod',
        'upi',
        'card'
    ) NOT NULL,

    transaction_id VARCHAR(150),

    amount DECIMAL(10,2) NOT NULL,

    payment_status ENUM(
        'pending',
        'success',
        'failed'
    ) DEFAULT 'pending',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)

);


CREATE TABLE coupons (

    coupon_id INT AUTO_INCREMENT PRIMARY KEY,

    coupon_code VARCHAR(50) NOT NULL UNIQUE,

    discount_type ENUM('percentage', 'fixed') NOT NULL,

    discount_value DECIMAL(10,2) NOT NULL,

    minimum_order DECIMAL(10,2) DEFAULT 0,

    expiry_date DATE,

    status ENUM('active', 'inactive') DEFAULT 'active'

);

CREATE TABLE reviews (

    review_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    product_id INT NOT NULL,

    rating INT NOT NULL,

    comment TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)

);

CREATE TABLE wishlist (

    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    product_id INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE(user_id, product_id),

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)

);

USE foodiehub;

SHOW TABLES;
-- FoodieHub demo catalogue seed data
-- Adds 18 categories, 15 restaurants total (reuses Pizza Palace if present), and 180 menu items.
-- Safe to run more than once: existing names/products are skipped or updated.
USE foodiehub;

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Pizza',
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=82',
    'Oven-baked favourites, loaded with cheese and fresh toppings.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Pizza'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=82',
    description = 'Oven-baked favourites, loaded with cheese and fresh toppings.',
    status = 'active'
WHERE
    category_name = 'Pizza';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Burgers',
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=82',
    'Juicy burgers, toasted buns and crave-worthy sauces.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Burgers'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=82',
    description = 'Juicy burgers, toasted buns and crave-worthy sauces.',
    status = 'active'
WHERE
    category_name = 'Burgers';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Pasta',
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=600&q=82',
    'Comforting Italian pasta tossed in delicious sauces.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Pasta'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=600&q=82',
    description = 'Comforting Italian pasta tossed in delicious sauces.',
    status = 'active'
WHERE
    category_name = 'Pasta';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Sandwiches & Wraps',
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=600&q=82',
    'Freshly made sandwiches, rolls and wraps.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Sandwiches & Wraps'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=600&q=82',
    description = 'Freshly made sandwiches, rolls and wraps.',
    status = 'active'
WHERE
    category_name = 'Sandwiches & Wraps';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Gujarati',
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=82',
    'Homestyle Gujarati favourites and regional snacks.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Gujarati'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=82',
    description = 'Homestyle Gujarati favourites and regional snacks.',
    status = 'active'
WHERE
    category_name = 'Gujarati';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'South Indian',
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=600&q=82',
    'Crispy dosas, fluffy idlis and comforting classics.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'South Indian'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=600&q=82',
    description = 'Crispy dosas, fluffy idlis and comforting classics.',
    status = 'active'
WHERE
    category_name = 'South Indian';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Chinese',
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=600&q=82',
    'Indo-Chinese noodles, rice and wok favourites.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Chinese'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=600&q=82',
    description = 'Indo-Chinese noodles, rice and wok favourites.',
    status = 'active'
WHERE
    category_name = 'Chinese';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Biryani',
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=600&q=82',
    'Aromatic rice, slow-cooked spices and rich flavours.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Biryani'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=600&q=82',
    description = 'Aromatic rice, slow-cooked spices and rich flavours.',
    status = 'active'
WHERE
    category_name = 'Biryani';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Thalis',
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=600&q=82',
    'Balanced Indian meals with a variety of sides.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Thalis'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=600&q=82',
    description = 'Balanced Indian meals with a variety of sides.',
    status = 'active'
WHERE
    category_name = 'Thalis';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'North Indian',
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=600&q=82',
    'Rich curries, paneer specials and tandoori plates.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'North Indian'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=600&q=82',
    description = 'Rich curries, paneer specials and tandoori plates.',
    status = 'active'
WHERE
    category_name = 'North Indian';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Street Food',
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=82',
    'Popular Indian street-food snacks and chaat.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Street Food'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=82',
    description = 'Popular Indian street-food snacks and chaat.',
    status = 'active'
WHERE
    category_name = 'Street Food';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Healthy Bowls',
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=600&q=82',
    'Fresh bowls, salads and wholesome meals.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Healthy Bowls'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=600&q=82',
    description = 'Fresh bowls, salads and wholesome meals.',
    status = 'active'
WHERE
    category_name = 'Healthy Bowls';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Desserts',
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=600&q=82',
    'Cakes, brownies and sweet treats.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Desserts'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=600&q=82',
    description = 'Cakes, brownies and sweet treats.',
    status = 'active'
WHERE
    category_name = 'Desserts';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Ice Cream',
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=600&q=82',
    'Cool scoops, sundaes and frozen desserts.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Ice Cream'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=600&q=82',
    description = 'Cool scoops, sundaes and frozen desserts.',
    status = 'active'
WHERE
    category_name = 'Ice Cream';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Beverages',
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=600&q=82',
    'Refreshing coolers, shakes and coffees.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Beverages'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=600&q=82',
    description = 'Refreshing coolers, shakes and coffees.',
    status = 'active'
WHERE
    category_name = 'Beverages';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Momos',
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=600&q=82',
    'Steamed and crispy momos with flavourful dips.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Momos'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=600&q=82',
    description = 'Steamed and crispy momos with flavourful dips.',
    status = 'active'
WHERE
    category_name = 'Momos';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Kebabs & Tandoor',
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=600&q=82',
    'Smoky tandoori starters and grilled favourites.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Kebabs & Tandoor'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=600&q=82',
    description = 'Smoky tandoori starters and grilled favourites.',
    status = 'active'
WHERE
    category_name = 'Kebabs & Tandoor';

INSERT INTO
    categories (
        category_name,
        category_image,
        description,
        status
    )
SELECT
    'Breakfast',
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=600&q=82',
    'Morning favourites, light bites and hearty plates.',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            categories
        WHERE
            category_name = 'Breakfast'
    );

UPDATE categories
SET
    category_image = 'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=600&q=82',
    description = 'Morning favourites, light bites and hearty plates.',
    status = 'active'
WHERE
    category_name = 'Breakfast';

UPDATE restaurants
SET
    description = 'Italian-style pizzas, baked fresh with premium cheese and seasonal toppings.',
    address = 'C.G. Road, Navrangpura',
    city = 'Ahmedabad',
    image = 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    rating = 4.6,
    delivery_time = '30-35 min',
    status = 'active'
WHERE
    restaurant_name = 'Pizza Palace';

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Pizza Palace',
    'Italian-style pizzas, baked fresh with premium cheese and seasonal toppings.',
    'C.G. Road, Navrangpura',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    4.6,
    '30-35 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Pizza Palace'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'The Burger District',
    'Big, juicy burgers, crispy fries and house-made sauces.',
    'Prahlad Nagar',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    4.5,
    '25-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'The Burger District'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Pasta & Co.',
    'Fresh pasta bowls and comforting Italian classics.',
    'Satellite',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    4.4,
    '30-40 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Pasta & Co.'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Wrap House',
    'Fresh wraps, grilled sandwiches and quick bites.',
    'Bodakdev',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    4.3,
    '20-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Wrap House'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Kathiyawad Kitchen',
    'Gujarati thalis and Kathiyawadi favourites.',
    'Maninagar',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    4.7,
    '35-40 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Kathiyawad Kitchen'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Dosa Junction',
    'Crispy dosas, idlis and South Indian filter coffee.',
    'Vastrapur',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    4.5,
    '25-35 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Dosa Junction'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Wok This Way',
    'Indo-Chinese classics straight from the wok.',
    'Thaltej',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    4.2,
    '30-35 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Wok This Way'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Royal Dum Biryani',
    'Fragrant dum biryani and slow-cooked rice specials.',
    'Chandkheda',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    4.6,
    '35-45 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Royal Dum Biryani'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Tandoori Tales',
    'North Indian curries, kebabs and tandoor breads.',
    'Bopal',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    4.4,
    '30-40 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Tandoori Tales'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Chaat & Chutney',
    'Street-style chaat, pav bhaji and snack favourites.',
    'Law Garden',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    4.3,
    '20-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Chaat & Chutney'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Green Bowl Studio',
    'Fresh salads, protein bowls and wholesome meals.',
    'S.G. Highway',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    4.5,
    '25-35 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Green Bowl Studio'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'The Dessert Room',
    'Brownies, cakes and freshly made desserts.',
    'Sindhu Bhavan Road',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    4.7,
    '25-35 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'The Dessert Room'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Scoop Society',
    'Ice creams, sundaes and thick shakes.',
    'Gota',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    4.4,
    '20-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Scoop Society'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Momo Station',
    'Steamed, fried and tandoori momos with dips.',
    'Naranpura',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    4.2,
    '25-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Momo Station'
    );

INSERT INTO
    restaurants (
        restaurant_name,
        description,
        address,
        city,
        image,
        rating,
        delivery_time,
        status
    )
SELECT
    'Morning Mood Cafe',
    'Breakfast plates, coffee and bakery treats.',
    'Paldi',
    'Ahmedabad',
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    4.5,
    '20-30 min',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            restaurants
        WHERE
            restaurant_name = 'Morning Mood Cafe'
    );

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Margherita',
    'Freshly prepared classic margherita made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    99,
    0,
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Margherita'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Farmhouse Veg Pizza',
    'Freshly prepared farmhouse veg pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    128,
    5,
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Farmhouse Veg Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Four Cheese Pizza',
    'Freshly prepared four cheese pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    157,
    10,
    'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Four Cheese Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Tikka Pizza',
    'Freshly prepared paneer tikka pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    186,
    15,
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Tikka Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Spicy Mexican Pizza',
    'Freshly prepared spicy mexican pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    215,
    0,
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Spicy Mexican Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Garden Fresh Pizza',
    'Freshly prepared garden fresh pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    244,
    5,
    'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Garden Fresh Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Peri Peri Paneer Pizza',
    'Freshly prepared peri peri paneer pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    273,
    10,
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Peri Peri Paneer Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheesy Corn Pizza',
    'Freshly prepared cheesy corn pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    302,
    15,
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheesy Corn Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Smoky BBQ Veg Pizza',
    'Freshly prepared smoky bbq veg pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    331,
    0,
    'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Smoky BBQ Veg Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Loaded Supreme Pizza',
    'Freshly prepared loaded supreme pizza made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    360,
    5,
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Pizza'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Loaded Supreme Pizza'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Veg Burger',
    'Freshly prepared classic veg burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    136,
    5,
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Veg Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Crispy Aloo Tikki Burger',
    'Freshly prepared crispy aloo tikki burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    165,
    10,
    'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Crispy Aloo Tikki Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Double Cheese Burger',
    'Freshly prepared double cheese burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    194,
    15,
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Double Cheese Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Crunch Burger',
    'Freshly prepared paneer crunch burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    223,
    0,
    'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Crunch Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Peri Peri Veg Burger',
    'Freshly prepared peri peri veg burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    252,
    5,
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Peri Peri Veg Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mushroom Swiss Burger',
    'Freshly prepared mushroom swiss burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    281,
    10,
    'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mushroom Swiss Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Smoky BBQ Burger',
    'Freshly prepared smoky bbq burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    310,
    15,
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Smoky BBQ Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mexican Salsa Burger',
    'Freshly prepared mexican salsa burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    339,
    0,
    'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mexican Salsa Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Crispy Corn Burger',
    'Freshly prepared crispy corn burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    368,
    5,
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Crispy Corn Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chef Special Loaded Burger',
    'Freshly prepared chef special loaded burger made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    397,
    10,
    'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Burgers'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chef Special Loaded Burger'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Penne Arrabbiata',
    'Freshly prepared penne arrabbiata made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    173,
    10,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Penne Arrabbiata'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Alfredo White Sauce Pasta',
    'Freshly prepared alfredo white sauce pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    202,
    15,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Alfredo White Sauce Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Creamy Pink Sauce Pasta',
    'Freshly prepared creamy pink sauce pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    231,
    0,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Creamy Pink Sauce Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Pesto Basil Pasta',
    'Freshly prepared pesto basil pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    260,
    5,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Pesto Basil Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mac and Cheese',
    'Freshly prepared mac and cheese made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    289,
    10,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mac and Cheese'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Spicy Tomato Fusilli',
    'Freshly prepared spicy tomato fusilli made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    318,
    15,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Spicy Tomato Fusilli'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mushroom Cream Pasta',
    'Freshly prepared mushroom cream pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    347,
    0,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mushroom Cream Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheesy Baked Pasta',
    'Freshly prepared cheesy baked pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    376,
    5,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheesy Baked Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veggie Primavera Pasta',
    'Freshly prepared veggie primavera pasta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    405,
    10,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veggie Primavera Pasta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Four Cheese Penne',
    'Freshly prepared four cheese penne made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    434,
    15,
    'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Pasta'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Four Cheese Penne'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Grilled Veg Sandwich',
    'Freshly prepared grilled veg sandwich made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    210,
    15,
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Grilled Veg Sandwich'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheese Corn Sandwich',
    'Freshly prepared cheese corn sandwich made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    239,
    0,
    'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheese Corn Sandwich'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Tikka Wrap',
    'Freshly prepared paneer tikka wrap made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    268,
    5,
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Tikka Wrap'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mexican Bean Wrap',
    'Freshly prepared mexican bean wrap made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    297,
    10,
    'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mexican Bean Wrap'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Club Veg Sandwich',
    'Freshly prepared club veg sandwich made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    326,
    15,
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Club Veg Sandwich'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Peri Peri Paneer Roll',
    'Freshly prepared peri peri paneer roll made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    355,
    0,
    'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Peri Peri Paneer Roll'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Bombay Sandwich',
    'Freshly prepared classic bombay sandwich made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    384,
    5,
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Bombay Sandwich'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mushroom Melt Sandwich',
    'Freshly prepared mushroom melt sandwich made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    413,
    10,
    'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mushroom Melt Sandwich'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Falafel Hummus Wrap',
    'Freshly prepared falafel hummus wrap made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    442,
    15,
    'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Falafel Hummus Wrap'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Garden Fresh Sub',
    'Freshly prepared garden fresh sub made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    471,
    0,
    'https://images.unsplash.com/photo-1553909489-cd47e0ef937f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Sandwiches & Wraps'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Garden Fresh Sub'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Gujarati Special Thali',
    'Freshly prepared gujarati special thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    247,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Gujarati Special Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Kathiyawadi Thali',
    'Freshly prepared kathiyawadi thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    276,
    5,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Kathiyawadi Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Sev Tameta Shaak with Rotli',
    'Freshly prepared sev tameta shaak with rotli made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    305,
    10,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Sev Tameta Shaak with Rotli'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Bajra Rotla and Ringan Bharta',
    'Freshly prepared bajra rotla and ringan bharta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    334,
    15,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Bajra Rotla and Ringan Bharta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Gujarati Dal Dhokli',
    'Freshly prepared gujarati dal dhokli made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    363,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Gujarati Dal Dhokli'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Handvo with Chutney',
    'Freshly prepared handvo with chutney made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    392,
    5,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Handvo with Chutney'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Khaman Dhokla Plate',
    'Freshly prepared khaman dhokla plate made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    421,
    10,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Khaman Dhokla Plate'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Thepla and Chhundo Combo',
    'Freshly prepared thepla and chhundo combo made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    450,
    15,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Thepla and Chhundo Combo'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Undhiyu Puri Combo',
    'Freshly prepared undhiyu puri combo made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    479,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Undhiyu Puri Combo'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Fafda Jalebi Breakfast',
    'Freshly prepared fafda jalebi breakfast made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    508,
    5,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Gujarati'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Fafda Jalebi Breakfast'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Masala Dosa',
    'Freshly prepared masala dosa made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    284,
    5,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Masala Dosa'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mysore Masala Dosa',
    'Freshly prepared mysore masala dosa made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    313,
    10,
    'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mysore Masala Dosa'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Rava Onion Dosa',
    'Freshly prepared rava onion dosa made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    342,
    15,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Rava Onion Dosa'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Plain Dosa',
    'Freshly prepared plain dosa made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    371,
    0,
    'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Plain Dosa'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Idli Sambar',
    'Freshly prepared idli sambar made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    400,
    5,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Idli Sambar'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Medu Vada Plate',
    'Freshly prepared medu vada plate made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    429,
    10,
    'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Medu Vada Plate'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Ghee Roast Dosa',
    'Freshly prepared ghee roast dosa made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    458,
    15,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Ghee Roast Dosa'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Uttapam',
    'Freshly prepared paneer uttapam made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    487,
    0,
    'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Uttapam'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mini Idli Podi',
    'Freshly prepared mini idli podi made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    516,
    5,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mini Idli Podi'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'South Indian Meal',
    'Freshly prepared south indian meal made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    545,
    10,
    'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'South Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'South Indian Meal'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veg Hakka Noodles',
    'Freshly prepared veg hakka noodles made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    321,
    10,
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veg Hakka Noodles'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Schezwan Noodles',
    'Freshly prepared schezwan noodles made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    350,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Schezwan Noodles'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veg Fried Rice',
    'Freshly prepared veg fried rice made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    379,
    0,
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veg Fried Rice'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Schezwan Fried Rice',
    'Freshly prepared schezwan fried rice made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    408,
    5,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Schezwan Fried Rice'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chilli Paneer Dry',
    'Freshly prepared chilli paneer dry made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    437,
    10,
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chilli Paneer Dry'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veg Manchurian Gravy',
    'Freshly prepared veg manchurian gravy made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    466,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veg Manchurian Gravy'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Crispy Honey Chilli Potato',
    'Freshly prepared crispy honey chilli potato made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    495,
    0,
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Crispy Honey Chilli Potato'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Spring Rolls',
    'Freshly prepared spring rolls made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    524,
    5,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Spring Rolls'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chilli Garlic Noodles',
    'Freshly prepared chilli garlic noodles made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    553,
    10,
    'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chilli Garlic Noodles'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Triple Schezwan Rice',
    'Freshly prepared triple schezwan rice made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    582,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Chinese'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Triple Schezwan Rice'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Hyderabadi Veg Dum Biryani',
    'Freshly prepared hyderabadi veg dum biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    358,
    15,
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Hyderabadi Veg Dum Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Tikka Biryani',
    'Freshly prepared paneer tikka biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    387,
    0,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Tikka Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Lucknowi Veg Biryani',
    'Freshly prepared lucknowi veg biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    416,
    5,
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Lucknowi Veg Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mushroom Dum Biryani',
    'Freshly prepared mushroom dum biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    445,
    10,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mushroom Dum Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Handi Veg Biryani',
    'Freshly prepared handi veg biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    474,
    15,
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Handi Veg Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Soya Chaap Biryani',
    'Freshly prepared soya chaap biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    503,
    0,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Soya Chaap Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Kolkata Aloo Biryani',
    'Freshly prepared kolkata aloo biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    532,
    5,
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Kolkata Aloo Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chef Special Biryani',
    'Freshly prepared chef special biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    561,
    10,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chef Special Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Makhani Biryani',
    'Freshly prepared paneer makhani biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    590,
    15,
    'https://images.unsplash.com/photo-1563379091339-03246963d96c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Makhani Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mini Veg Biryani',
    'Freshly prepared mini veg biryani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    99,
    0,
    'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Biryani'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mini Veg Biryani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Gujarati Deluxe Thali',
    'Freshly prepared gujarati deluxe thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    395,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Gujarati Deluxe Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Punjabi Deluxe Thali',
    'Freshly prepared punjabi deluxe thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    424,
    5,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Punjabi Deluxe Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Rajasthani Thali',
    'Freshly prepared rajasthani thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    453,
    10,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Rajasthani Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Kathiyawadi Meal',
    'Freshly prepared kathiyawadi meal made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    482,
    15,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Kathiyawadi Meal'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'South Indian Mini Thali',
    'Freshly prepared south indian mini thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    511,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'South Indian Mini Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    ' Jain Special Thali',
    'Freshly prepared  jain special thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    540,
    5,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = ' Jain Special Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Executive Veg Thali',
    'Freshly prepared executive veg thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    569,
    10,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Executive Veg Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Special Thali',
    'Freshly prepared paneer special thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    598,
    15,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Special Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Festive Grand Thali',
    'Freshly prepared festive grand thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    107,
    0,
    'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Festive Grand Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Homestyle Daily Thali',
    'Freshly prepared homestyle daily thali made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    136,
    5,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Thalis'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Homestyle Daily Thali'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Butter Masala',
    'Freshly prepared paneer butter masala made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    432,
    5,
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Butter Masala'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Dal Makhani',
    'Freshly prepared dal makhani made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    461,
    10,
    'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Dal Makhani'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Shahi Paneer',
    'Freshly prepared shahi paneer made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    490,
    15,
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Shahi Paneer'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chole Bhature',
    'Freshly prepared chole bhature made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    519,
    0,
    'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chole Bhature'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Kadai Paneer',
    'Freshly prepared kadai paneer made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    548,
    5,
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Kadai Paneer'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Malai Kofta',
    'Freshly prepared malai kofta made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    577,
    10,
    'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Malai Kofta'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Amritsari Chole Kulche',
    'Freshly prepared amritsari chole kulche made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    606,
    15,
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Amritsari Chole Kulche'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veg Kolhapuri',
    'Freshly prepared veg kolhapuri made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    115,
    0,
    'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veg Kolhapuri'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tandoori Roti Basket',
    'Freshly prepared tandoori roti basket made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    144,
    5,
    'https://images.unsplash.com/photo-1545247181-516773cae754?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tandoori Roti Basket'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Lababdar',
    'Freshly prepared paneer lababdar made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    173,
    10,
    'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'North Indian'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Lababdar'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mumbai Pav Bhaji',
    'Freshly prepared mumbai pav bhaji made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    469,
    10,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mumbai Pav Bhaji'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Dahi Puri',
    'Freshly prepared dahi puri made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    498,
    15,
    'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Dahi Puri'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Sev Puri',
    'Freshly prepared sev puri made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    527,
    0,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Sev Puri'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Pani Puri Platter',
    'Freshly prepared pani puri platter made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    556,
    5,
    'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Pani Puri Platter'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Aloo Tikki Chaat',
    'Freshly prepared aloo tikki chaat made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    585,
    10,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Aloo Tikki Chaat'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Ragda Pattice',
    'Freshly prepared ragda pattice made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    614,
    15,
    'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Ragda Pattice'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Dabeli Duo',
    'Freshly prepared dabeli duo made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    123,
    0,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Dabeli Duo'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheese Masala Pav',
    'Freshly prepared cheese masala pav made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    152,
    5,
    'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheese Masala Pav'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Samosa Chaat',
    'Freshly prepared samosa chaat made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    181,
    10,
    'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Samosa Chaat'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chole Kulche Street Plate',
    'Freshly prepared chole kulche street plate made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    210,
    15,
    'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Street Food'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chole Kulche Street Plate'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mediterranean Chickpea Bowl',
    'Freshly prepared mediterranean chickpea bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    506,
    15,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mediterranean Chickpea Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Protein Bowl',
    'Freshly prepared paneer protein bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    535,
    0,
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Protein Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Avocado Garden Bowl',
    'Freshly prepared avocado garden bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    564,
    5,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Avocado Garden Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Quinoa Veggie Bowl',
    'Freshly prepared quinoa veggie bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    593,
    10,
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Quinoa Veggie Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Sprout Power Bowl',
    'Freshly prepared sprout power bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    102,
    15,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Sprout Power Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Asian Sesame Bowl',
    'Freshly prepared asian sesame bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    131,
    0,
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Asian Sesame Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Roasted Veg Buddha Bowl',
    'Freshly prepared roasted veg buddha bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    160,
    5,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Roasted Veg Buddha Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Millet Khichdi Bowl',
    'Freshly prepared millet khichdi bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    189,
    10,
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Millet Khichdi Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tofu Teriyaki Bowl',
    'Freshly prepared tofu teriyaki bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    218,
    15,
    'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tofu Teriyaki Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Caesar Veg Bowl',
    'Freshly prepared classic caesar veg bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    247,
    0,
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Healthy Bowls'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Caesar Veg Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Belgian Chocolate Brownie',
    'Freshly prepared belgian chocolate brownie made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    543,
    0,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Belgian Chocolate Brownie'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chocolate Truffle Cake',
    'Freshly prepared chocolate truffle cake made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    572,
    5,
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chocolate Truffle Cake'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Red Velvet Pastry',
    'Freshly prepared red velvet pastry made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    601,
    10,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Red Velvet Pastry'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Biscoff Cheesecake',
    'Freshly prepared biscoff cheesecake made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    110,
    15,
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Biscoff Cheesecake'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Gulab Jamun',
    'Freshly prepared gulab jamun made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    139,
    0,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Gulab Jamun'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Rasmalai Cup',
    'Freshly prepared rasmalai cup made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    168,
    5,
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Rasmalai Cup'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Choco Lava Cake',
    'Freshly prepared choco lava cake made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    197,
    10,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Choco Lava Cake'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tiramisu Jar',
    'Freshly prepared tiramisu jar made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    226,
    15,
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tiramisu Jar'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Caramel Custard',
    'Freshly prepared caramel custard made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    255,
    0,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Caramel Custard'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Walnut Fudge Brownie',
    'Freshly prepared walnut fudge brownie made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    284,
    5,
    'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Desserts'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Walnut Fudge Brownie'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Belgian Chocolate Scoop',
    'Freshly prepared belgian chocolate scoop made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    580,
    5,
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Belgian Chocolate Scoop'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mango Sorbet',
    'Freshly prepared mango sorbet made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    609,
    10,
    'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mango Sorbet'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cookies and Cream',
    'Freshly prepared cookies and cream made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    118,
    15,
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cookies and Cream'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Strawberry Cheesecake Scoop',
    'Freshly prepared strawberry cheesecake scoop made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    147,
    0,
    'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Strawberry Cheesecake Scoop'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Pistachio Kulfi',
    'Freshly prepared pistachio kulfi made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    176,
    5,
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Pistachio Kulfi'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Rajbhog Ice Cream',
    'Freshly prepared rajbhog ice cream made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    205,
    10,
    'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Rajbhog Ice Cream'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tender Coconut Scoop',
    'Freshly prepared tender coconut scoop made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    234,
    15,
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tender Coconut Scoop'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Dark Chocolate Sundae',
    'Freshly prepared dark chocolate sundae made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    263,
    0,
    'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Dark Chocolate Sundae'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Brownie Fudge Sundae',
    'Freshly prepared brownie fudge sundae made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    292,
    5,
    'https://images.unsplash.com/photo-1501446529957-6226bd447c46?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Brownie Fudge Sundae'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Vanilla Bean Scoop',
    'Freshly prepared vanilla bean scoop made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    321,
    10,
    'https://images.unsplash.com/photo-1497034825429-c343d7c6a68f?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Ice Cream'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Vanilla Bean Scoop'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cold Coffee',
    'Freshly prepared cold coffee made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    617,
    10,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cold Coffee'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Masala Chai',
    'Freshly prepared classic masala chai made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    126,
    15,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Masala Chai'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mango Lassi',
    'Freshly prepared mango lassi made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    155,
    0,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mango Lassi'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Fresh Lime Soda',
    'Freshly prepared fresh lime soda made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    184,
    5,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Fresh Lime Soda'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Watermelon Cooler',
    'Freshly prepared watermelon cooler made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    213,
    10,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Watermelon Cooler'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Oreo Thick Shake',
    'Freshly prepared oreo thick shake made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    242,
    15,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Oreo Thick Shake'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mango Smoothie',
    'Freshly prepared mango smoothie made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    271,
    0,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mango Smoothie'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Iced Americano',
    'Freshly prepared iced americano made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    300,
    5,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Iced Americano'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Rose Falooda',
    'Freshly prepared rose falooda made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    329,
    10,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Rose Falooda'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Mint Mojito Cooler',
    'Freshly prepared mint mojito cooler made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    358,
    15,
    'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Beverages'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Mint Mojito Cooler'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Steamed Veg Momos',
    'Freshly prepared classic steamed veg momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    134,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Steamed Veg Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Tandoori Momos',
    'Freshly prepared paneer tandoori momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    163,
    0,
    'https://images.unsplash.com/photo-1562802378-063ec186a863?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Burger District'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Tandoori Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Crispy Fried Momos',
    'Freshly prepared crispy fried momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    192,
    5,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pasta & Co.'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Crispy Fried Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Schezwan Momos',
    'Freshly prepared schezwan momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    221,
    10,
    'https://images.unsplash.com/photo-1562802378-063ec186a863?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Schezwan Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Afghani Cream Momos',
    'Freshly prepared afghani cream momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    250,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Afghani Cream Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Kurkure Momos',
    'Freshly prepared kurkure momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    279,
    0,
    'https://images.unsplash.com/photo-1562802378-063ec186a863?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Kurkure Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheese Corn Momos',
    'Freshly prepared cheese corn momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    308,
    5,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheese Corn Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chilli Garlic Momos',
    'Freshly prepared chilli garlic momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    337,
    10,
    'https://images.unsplash.com/photo-1562802378-063ec186a863?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chilli Garlic Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Whole Wheat Veg Momos',
    'Freshly prepared whole wheat veg momos made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    366,
    15,
    'https://images.unsplash.com/photo-1563245372-f21724e3856d?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Whole Wheat Veg Momos'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Momo Platter',
    'Freshly prepared momo platter made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    395,
    0,
    'https://images.unsplash.com/photo-1562802378-063ec186a863?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Momos'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Momo Platter'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Paneer Tikka',
    'Freshly prepared paneer tikka made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    171,
    0,
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wrap House'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Paneer Tikka'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Malai Paneer Tikka',
    'Freshly prepared malai paneer tikka made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    200,
    5,
    'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Kathiyawad Kitchen'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Malai Paneer Tikka'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tandoori Mushroom',
    'Freshly prepared tandoori mushroom made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    229,
    10,
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Dosa Junction'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tandoori Mushroom'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Hara Bhara Kebab',
    'Freshly prepared hara bhara kebab made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    258,
    15,
    'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Hara Bhara Kebab'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Dahi ke Kebab',
    'Freshly prepared dahi ke kebab made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    287,
    0,
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Dahi ke Kebab'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Achari Soya Chaap',
    'Freshly prepared achari soya chaap made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    316,
    5,
    'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Achari Soya Chaap'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tandoori Aloo',
    'Freshly prepared tandoori aloo made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    345,
    10,
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tandoori Aloo'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Afghani Chaap',
    'Freshly prepared afghani chaap made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    374,
    15,
    'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Afghani Chaap'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Stuffed Tangdi-style Soya',
    'Freshly prepared stuffed tangdi-style soya made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    403,
    0,
    'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Stuffed Tangdi-style Soya'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Tandoori Platter',
    'Freshly prepared tandoori platter made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    432,
    5,
    'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Kebabs & Tandoor'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Tandoori Platter'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Masala Poha',
    'Freshly prepared masala poha made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    208,
    5,
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Wok This Way'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Masala Poha'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Aloo Paratha with Curd',
    'Freshly prepared aloo paratha with curd made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    237,
    10,
    'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Royal Dum Biryani'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Aloo Paratha with Curd'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Classic Pancake Stack',
    'Freshly prepared classic pancake stack made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    266,
    15,
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Tandoori Tales'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Classic Pancake Stack'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Idli Sambar Breakfast',
    'Freshly prepared idli sambar breakfast made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    295,
    0,
    'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Chaat & Chutney'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Idli Sambar Breakfast'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Cheese Masala Toast',
    'Freshly prepared cheese masala toast made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    324,
    5,
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Green Bowl Studio'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Cheese Masala Toast'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Overnight Oats Bowl',
    'Freshly prepared overnight oats bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    353,
    10,
    'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'The Dessert Room'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Overnight Oats Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Veg Upma',
    'Freshly prepared veg upma made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    382,
    15,
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Scoop Society'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Veg Upma'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Chole Kulcha Breakfast',
    'Freshly prepared chole kulcha breakfast made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    411,
    0,
    'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Momo Station'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Chole Kulcha Breakfast'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Fruit and Yogurt Bowl',
    'Freshly prepared fruit and yogurt bowl made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    440,
    5,
    'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Morning Mood Cafe'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Fruit and Yogurt Bowl'
    )
LIMIT
    1;

INSERT INTO
    products (
        restaurant_id,
        category_id,
        product_name,
        description,
        price,
        discount,
        product_image,
        is_available
    )
SELECT
    r.restaurant_id,
    c.category_id,
    'Eggless French Toast',
    'Freshly prepared eggless french toast made with quality ingredients. A FoodieHub favourite, served hot and packed with flavour.',
    469,
    10,
    'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=82',
    1
FROM
    restaurants r
    CROSS JOIN categories c
WHERE
    r.restaurant_name = 'Pizza Palace'
    AND c.category_name = 'Breakfast'
    AND NOT EXISTS (
        SELECT
            1
        FROM
            products p
        WHERE
            p.restaurant_id = r.restaurant_id
            AND p.category_id = c.category_id
            AND p.product_name = 'Eggless French Toast'
    )
LIMIT
    1;

UPDATE products p
JOIN restaurants r ON r.restaurant_id = p.restaurant_id
SET
    p.product_image = 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=82',
    p.description = 'Classic stone-baked Margherita pizza with tomato, mozzarella and fresh basil.'
WHERE
    p.product_name = 'Margherita Pizza'
    AND r.restaurant_name = 'Pizza Palace';

-- Keep the sample coupon set available for checkout testing.
INSERT INTO
    coupons (
        coupon_code,
        discount_type,
        discount_value,
        minimum_order,
        expiry_date,
        status
    )
SELECT
    'WELCOME10',
    'percentage',
    10,
    199,
    '2027-12-31',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            coupons
        WHERE
            coupon_code = 'WELCOME10'
    );

INSERT INTO
    coupons (
        coupon_code,
        discount_type,
        discount_value,
        minimum_order,
        expiry_date,
        status
    )
SELECT
    'FOOD50',
    'fixed',
    50,
    399,
    '2027-12-31',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            coupons
        WHERE
            coupon_code = 'FOOD50'
    );

INSERT INTO
    coupons (
        coupon_code,
        discount_type,
        discount_value,
        minimum_order,
        expiry_date,
        status
    )
SELECT
    'TASTY15',
    'percentage',
    15,
    299,
    '2027-12-31',
    'active'
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            coupons
        WHERE
            coupon_code = 'TASTY15'
    );

-- Verification
SELECT
    COUNT(*) AS total_categories
FROM
    categories
WHERE
    status = 'active';

SELECT
    COUNT(*) AS total_restaurants
FROM
    restaurants
WHERE
    status = 'active';

SELECT
    COUNT(*) AS total_products
FROM
    products
WHERE
    is_available = 1;
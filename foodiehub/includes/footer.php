</main>
<footer class="fh-footer">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-4"><a class="fh-brand footer-brand" href="<?= app_url('index.php') ?>">Foodie<span>Hub</span></a>
                <p class="mt-3">Good food brings people together. Discover local favourites and get them delivered fresh to your door.</p>
            </div>
            <div class="col-6 col-lg-2">
                <h6>Explore</h6><a href="<?= app_url('restaurants/index.php') ?>">Restaurants</a><a href="<?= app_url('search.php') ?>">Find food</a><a href="<?= app_url('about.php') ?>">Our story</a>
            </div>
            <div class="col-6 col-lg-3">
                <h6>Account</h6><a href="<?= app_url('user/my-orders.php') ?>">My orders</a><a href="<?= app_url('user/addresses.php') ?>">Delivery addresses</a><a href="<?= app_url('user/wishlist.php') ?>">Wishlist</a>
            </div>
            <div class="col-lg-3">
                <h6>Need a hand?</h6><a href="<?= app_url('contact.php') ?>">Contact support</a>
                <p class="small mt-3">Mon–Sun · 9:00 AM–10:00 PM</p>
            </div>
        </div>
        <div class="footer-bottom">© <?= date('Y') ?> FoodieHub. Made for food lovers.</div>
    </div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<?= app_url('assets/js/app.js') ?>"></script>
</body>

</html>
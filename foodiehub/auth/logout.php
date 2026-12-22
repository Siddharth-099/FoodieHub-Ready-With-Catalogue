<?php
if(session_status()===PHP_SESSION_NONE)session_start();unset($_SESSION['user_id'],$_SESSION['customer_id'],$_SESSION['customer_name'],$_SESSION['customer_email'],$_SESSION['cart']);session_regenerate_id(true);require_once __DIR__.'/../includes/functions.php';redirect(app_url('index.php'));

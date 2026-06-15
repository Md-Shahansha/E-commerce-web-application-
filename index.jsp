
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MyShop - E-Commerce Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        body{
            background:#f8f9fa;
        }

        .hero{
            background:linear-gradient(135deg,#ff9800,#ff5722);
            color:white;
            padding:100px 0;
            text-align:center;
        }

        .hero h1{
            font-size:55px;
            font-weight:bold;
        }

        .category-card{
            transition:0.3s;
        }

        .category-card:hover{
            transform:translateY(-5px);
        }

        footer{
            background:#212529;
            color:white;
            padding:20px;
            margin-top:50px;
        }

    </style>

</head>
<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

<div class="container">

<a class="navbar-brand fw-bold">
MyShop
</a>

<button class="navbar-toggler"
        data-bs-toggle="collapse"
        data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse"
     id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="index.jsp">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="products.jsp">Products</a>
</li>

<li class="nav-item">
<a class="nav-link" href="login.jsp">Login</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- HERO SECTION -->

<section class="hero">

<div class="container">

<h1>Welcome To MyShop</h1>

<p class="lead">
Best Deals, Best Products, Best Prices
</p>

<a href="products.jsp"
   class="btn btn-light btn-lg">

Shop Now

</a>

</div>

</section>

<!-- FEATURES -->

<div class="container mt-5">

<div class="row text-center">

<div class="col-md-4">

<div class="card shadow p-4">

<h2>🚚</h2>

<h4>Fast Delivery</h4>

<p>
Get your products quickly.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4">

<h2>💳</h2>

<h4>Secure Payment</h4>

<p>
100% secure transactions.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4">

<h2>🎁</h2>

<h4>Special Offers</h4>

<p>
Daily discounts available.
</p>

</div>

</div>

</div>

</div>

<!-- CATEGORIES -->

<div class="container mt-5">

<h2 class="text-center mb-4">
Popular Categories
</h2>

<div class="row">

<div class="col-md-3">

<div class="card category-card shadow text-center p-4">

<h3>📱</h3>

<h5>Mobiles</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card shadow text-center p-4">

<h3>💻</h3>

<h5>Laptops</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card shadow text-center p-4">

<h3>⌚</h3>

<h5>Watches</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card shadow text-center p-4">

<h3>🎧</h3>

<h5>Accessories</h5>

</div>

</div>

</div>

</div>

<!-- CTA -->

<div class="container mt-5">

<div class="bg-warning p-5 rounded text-center">

<h2>
Start Shopping Today
</h2>

<p>
Thousands of products waiting for you.
</p>

<a href="products.jsp"
   class="btn btn-dark">

Browse Products

</a>

</div>

</div>

<!-- FOOTER -->

<footer class="text-center">

<h5>MyShop E-Commerce Project</h5>

<p>
Developed using JSP, Servlet, JDBC & MySQL
</p>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
```

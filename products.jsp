
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String user = (String) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>User Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

body{
    background:#f5f5f5;
}

.sidebar{
    min-height:100vh;
    background:#212529;
    color:white;
    padding-top:20px;
}

.sidebar a{
    color:white;
    text-decoration:none;
    display:block;
    padding:12px;
}

.sidebar a:hover{
    background:#343a40;
}

.card{
    border:none;
    border-radius:15px;
}

.welcome-box{
    background:linear-gradient(135deg,#ff9800,#ff5722);
    color:white;
}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<!-- SIDEBAR -->

<div class="col-md-2 sidebar">

<h3 class="text-center">
🛒 MyShop
</h3>

<hr>

<a href="userDashboard.jsp">🏠 Dashboard</a>

<a href="products.jsp">🛍 Products</a>

<a href="cart.jsp">🛒 My Cart</a>

<a href="#">📦 My Orders</a>

<a href="#">❤️ Wishlist</a>

<a href="#">👤 Profile</a>

<a href="LogoutServlet">🚪 Logout</a>

</div>

<!-- MAIN CONTENT -->

<div class="col-md-10 p-4">

<!-- WELCOME -->

<div class="card welcome-box p-4 mb-4">

<h2>
Welcome, <%= user %>
</h2>

<p>
Enjoy shopping with MyShop
</p>

</div>

<!-- STATS -->

<div class="row">

<div class="col-md-4">

<div class="card bg-primary text-white text-center p-4">

<h2>120+</h2>

<p>Total Products</p>

</div>

</div>

<div class="col-md-4">

<div class="card bg-success text-white text-center p-4">

<h2>15</h2>

<p>Categories</p>

</div>

</div>

<div class="col-md-4">

<div class="card bg-warning text-dark text-center p-4">

<h2>24/7</h2>

<p>Support</p>

</div>

</div>

</div>

<!-- CATEGORY SECTION -->

<div class="mt-5">

<h3>
Shop By Category
</h3>

<div class="row mt-3">

<div class="col-md-3">

<div class="card shadow text-center p-4">

<h1>📱</h1>

<h5>Mobiles</h5>

<a href="products.jsp"
   class="btn btn-warning">

View

</a>

</div>

</div>

<div class="col-md-3">

<div class="card shadow text-center p-4">

<h1>💻</h1>

<h5>Laptops</h5>

<a href="products.jsp"
   class="btn btn-warning">

View

</a>

</div>

</div>

<div class="col-md-3">

<div class="card shadow text-center p-4">

<h1>⌚</h1>

<h5>Watches</h5>

<a href="products.jsp"
   class="btn btn-warning">

View

</a>

</div>

</div>

<div class="col-md-3">

<div class="card shadow text-center p-4">

<h1>🎧</h1>

<h5>Accessories</h5>

<a href="products.jsp"
   class="btn btn-warning">

View

</a>

</div>

</div>

</div>

</div>

<!-- QUICK ACTIONS -->

<div class="mt-5">

<h3>
Quick Actions
</h3>

<div class="row mt-3">

<div class="col-md-4">

<a href="products.jsp"
   class="btn btn-primary w-100 p-3">

🛍 Browse Products

</a>

</div>

<div class="col-md-4">

<a href="cart.jsp"
   class="btn btn-success w-100 p-3">

🛒 My Cart

</a>

</div>

<div class="col-md-4">

<a href="LogoutServlet"
   class="btn btn-danger w-100 p-3">

🚪 Logout

</a>

</div>

</div>

</div>

<!-- RECENT PRODUCTS -->

<div class="mt-5">

<h3>
Featured Products
</h3>

<div class="row">

<div class="col-md-3">

<div class="card shadow">

<img src="https://via.placeholder.com/250x200"
     class="card-img-top">

<div class="card-body">

<h5>Smart Phone</h5>

<p class="text-danger">
৳ 15000
</p>

</div>

</div>

</div>

<div class="col-md-3">

<div class="card shadow">

<img src="https://via.placeholder.com/250x200"
     class="card-img-top">

<div class="card-body">

<h5>Laptop</h5>

<p class="text-danger">
৳ 55000
</p>

</div>

</div>

</div>

<div class="col-md-3">

<div class="card shadow">

<img src="https://via.placeholder.com/250x200"
     class="card-img-top">

<div class="card-body">

<h5>Watch</h5>

<p class="text-danger">
৳ 2500
</p>

</div>

</div>

</div>

<div class="col-md-3">

<div class="card shadow">

<img src="https://via.placeholder.com/250x200"
     class="card-img-top">

<div class="card-body">

<h5>Headphone</h5>

<p class="text-danger">
৳ 1200
</p>

</div>

</div>

</div>

</div>

</div>

</div>

</div>

</div>

</body>
</html>
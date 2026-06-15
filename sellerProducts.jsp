<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%@ page import="model.Seller" %>

<%
Seller currentSeller = (Seller) session.getAttribute("seller");

if(currentSeller == null){
    response.sendRedirect("login.jsp");
    return;
}

List<Product> productList =
(List<Product>) request.getAttribute("productList");

if(productList == null){
    response.sendRedirect(
        request.getContextPath()
        + "/SellerProductServlet");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Seller Products</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
      rel="stylesheet">

<style>

body{
    background:#f4f6f9;
}

.sidebar{
    min-height:100vh;
    background:#212529;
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

.logo{
    background:#f57224;
    color:white;
    font-size:22px;
    font-weight:bold;
    padding:15px;
    text-align:center;
}

.product-img{
    width:70px;
    height:70px;
    object-fit:cover;
    border-radius:8px;
}

.card{
    border:none;
}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<!-- SIDEBAR -->

<div class="col-md-2 sidebar p-0">

<div class="logo">
🛒 MyShop Seller
</div>

<a href="sellerDashboard.jsp">
<i class="fa fa-chart-line"></i>
 Dashboard
</a>

<a href="SellerProductServlet">
<i class="fa fa-box"></i>
 Products
</a>

<a href="#">
<i class="fa fa-cart-shopping"></i>
 Orders
</a>

<a href="#">
<i class="fa fa-wallet"></i>
 Earnings
</a>

<a href="SellerLogoutServlet"
   class="text-danger">

<i class="fa fa-sign-out-alt"></i>
 Logout

</a>

</div>

<!-- CONTENT -->

<div class="col-md-10 p-4">

<div class="d-flex justify-content-between mb-4">

<div>

<h2>Seller Product Panel</h2>

<p class="text-muted">
Manage your products
</p>

</div>

<button class="btn btn-warning"
        data-bs-toggle="modal"
        data-bs-target="#addProductModal">

+ Add Product

</button>

</div>

<!-- PRODUCT TABLE -->

<div class="card shadow">

<div class="card-body">

<h5 class="mb-3">
Your Products
</h5>

<table class="table table-bordered table-hover">

<tr>

<th>ID</th>
<th>Image</th>
<th>Name</th>
<th>Price</th>
<th>Action</th>
</tr>

<%

if(productList.size()==0){

%>

<tr>

<td colspan="4"
    class="text-center">

No Product Found

</td>

</tr>

<%

}else{

for(Product p : productList){

%>

<tr>

<td>
<%= p.getId() %>
</td>

<td>
<img src="images/<%= p.getImage() %>"
     class="product-img">
</td>

<td>
<%= p.getName() %>
</td>

<td class="text-success">
৳ <%= p.getPrice() %>
</td>

<td>

<form action="SellerProductServlet"
      method="post">

```
<input type="hidden"
       name="action"
       value="delete">

<input type="hidden"
       name="id"
       value="<%= p.getId() %>">

<button type="submit"
        class="btn btn-danger btn-sm"
        onclick="return confirm('Delete this product?')">

    Delete

</button>
```

</form>

</td>

</tr>

<%

}
}
%>

</table>

</div>

</div>

</div>

</div>

</div>

<!-- ADD PRODUCT MODAL -->

<div class="modal fade"
     id="addProductModal">

<div class="modal-dialog">

<div class="modal-content">

<form action="SellerProductServlet"
      method="post"
      enctype="multipart/form-data">

<div class="modal-header">

<h5>Add Product</h5>

<button type="button"
        class="btn-close"
        data-bs-dismiss="modal">
</button>

</div>

<div class="modal-body">

<input type="text"
       name="name"
       class="form-control mb-3"
       placeholder="Product Name"
       required>

<input type="number"
       step="0.01"
       name="price"
       class="form-control mb-3"
       placeholder="Price"
       required>

<input type="file"
       name="image"
       class="form-control"
       required>

</div>

<div class="modal-footer">

<button type="submit"
        class="btn btn-success">

Upload Product

</button>

</div>

</form>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
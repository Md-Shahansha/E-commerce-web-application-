<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<%@ page import="model.Product" %>

<%@ page import="dao.ProductDAO" %>

<%

    // ১. ডাটাবেজ থেকে সরাসরি প্রোডাক্ট লিস্ট তুলে আনা (সার্ভলেটের doGet এর ওপর নির্ভরতা শেষ)

    ProductDAO productDAO = new ProductDAO();

    List<Product> productList = productDAO.getAllProducts();

%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <title>Seller Dashboard - My Products</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

    <style>

        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

        .navbar-seller { background-color: #2c3e50; color: white; }

        .card-header-custom { background-color: #1abc9c; color: white; fw-bold: 700; }

        .table img { width: 50px; height: 50px; object-fit: cover; border-radius: 4px; }

    </style>

</head>

<body>



<nav class="navbar navbar-expand-lg navbar-seller shadow-sm mb-4">

    <div class="container">

        <a class="navbar-brand text-white fw-bold" href="#"><i class="fa-solid fa-shop me-2"></i>Seller Center</a>

        <div class="d-flex align-items-center gap-3">

            <a href="userDashboard.jsp" class="btn btn-sm btn-outline-light"><i class="fa-solid fa-gauge me-1"></i>User Dashboard</a>

            <a href="LogoutServlet" class="btn btn-sm btn-danger"><i class="fa-solid fa-right-from-bracket"></i></a>
            
            
            
            
            
            
            
            
            
            <a href="<%= request.getContextPath() %>/SellerPaymentServlet" class="btn btn-primary">
    <i class="fa-solid fa-money-check-dollar me-2"></i> bKash Verification
</a>

        </div>

    </div>

</nav>



<div class="container pb-5">

    <div class="row g-4">

        

        <div class="col-lg-4">

            <div class="card shadow-sm border-0">

                <div class="card-header card-header-custom p-3">

                    <h5 class="card-title mb-0 fw-bold"><i class="fa-solid fa-plus-circle me-2"></i>Add New Product</h5>

                </div>

                <div class="card-body p-4">

                    <form action="SellerProductServlet" method="post" enctype="multipart/form-data">

                        <div class="mb-3">

                            <label class="form-label fw-bold">Product Name</label>

                            <input type="text" name="name" class="form-control" required placeholder="e.g. iPhone 15 Pro">

                        </div>

                        <div class="mb-3">

                            <label class="form-label fw-bold">Price (৳)</label>

                            <input type="number" step="0.01" name="price" class="form-control" required placeholder="0.00">

                        </div>

                        <div class="mb-3">

                            <label class="form-label fw-bold">Product Image</label>

                            <input type="file" name="image" class="form-control" accept="image/*" required>

                        </div>

                        <button type="submit" class="btn btn-success w-100 fw-bold py-2 mt-2">

                            <i class="fa-solid fa-cloud-arrow-up me-2"></i>Upload Product

                        </button>

                    </form>

                </div>

            </div>

        </div>



        <div class="col-lg-8">

            <div class="card shadow-sm border-0">

                <div class="card-header bg-white p-3 border-bottom">

                    <h5 class="card-title mb-0 fw-bold text-dark"><i class="fa-solid fa-boxes-stacked me-2"></i>My Uploaded Products</h5>

                </div>

                <div class="card-body p-0">

                    <div class="table-responsive">

                        <table class="table table-hover align-middle mb-0">

                            <thead class="table-light">

                                <tr>

                                    <th class="ps-3">ID</th>

                                    <th>Image</th>

                                    <th>Product Name</th>

                                    <th>Price</th>

                                    <th class="text-center">Actions</th>

                                </tr>

                            </thead>

                            <tbody>

                                <%

                                    if (productList == null || productList.isEmpty()) {

                                %>

                                    <tr>

                                        <td colspan="5" class="text-center py-4 text-muted">

                                            <i class="fa-solid fa-info-circle me-1"></i> No products uploaded yet.

                                        </td>

                                    </tr>

                                <%

                                    } else {

                                        for (Product p : productList) {

                                %>

                                    <tr>

                                        <td class="ps-3 fw-bold text-secondary">#<%= p.getId() %></td>

                                        <td>

                                            <img src="<%= request.getContextPath() %>/images/<%= (p.getImage() != null && !p.getImage().isEmpty()) ? p.getImage() : "default.jpg" %>" alt="product">

                                        </td>

                                        <td class="fw-bold text-dark"><%= p.getName() %></td>

                                        <td class="text-success fw-bold">৳ <%= String.format("%,.2f", p.getPrice()) %></td>

                                        <td class="text-center">

                                            <button class="btn btn-sm btn-outline-primary me-1"><i class="fa-solid fa-pen"></i></button>

                                            <button class="btn btn-sm btn-outline-danger"><i class="fa-solid fa-trash"></i></button>

                                        </td>

                                    </tr>

                                <%

                                        }

                                    }

                                %>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

        </div>



    </div>

</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html> 


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="model.Product" %>

<%
    // সেশন ভ্যালিডেশন
    String user = (String) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // ড্যাশবোর্ড থেকে সরাসরি 'cart.jsp?productId=XX' আকারে আসলে সেটাকে সারভলেটে রিডাইরেক্ট করা
    String directProductId = request.getParameter("productId");
    if (directProductId != null && !directProductId.isEmpty()) {
        response.sendRedirect("CartServlet?action=add&productId=" + directProductId);
        return;
    }

    // সেশন থেকে কার্ট ডাটা নেওয়া
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    ProductDAO productDAO = new ProductDAO();
    double grandTotal = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .cart-card { border: none; border-radius: 15px; }
        .product-img { width: 70px; height: 70px; object-fit: cover; border-radius: 8px; }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa-solid fa-cart-shopping text-warning me-2"></i>Shopping Cart</h2>
        <a href="userDashboard.jsp" class="btn btn-outline-secondary btn-sm fw-bold">
            <i class="fa-solid fa-arrow-left me-1"></i> Continue Shopping
        </a>
    </div>

    <div class="row g-4">
        <!-- কার্ট প্রোডাক্ট লিস্ট সেকশন -->
        <div class="col-md-8">
            <div class="card shadow-sm cart-card p-4">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th class="text-center">Quantity</th>
                                <th>Total</th>
                                <th class="text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (cart == null || cart.isEmpty()) {
                            %>
                                <tr>
                                    <td colspan="5" class="text-center py-5 text-muted">
                                        <i class="fa-solid fa-basket-shopping d-block fs-1 mb-3 text-secondary"></i>
                                        Your cart is currently empty!
                                    </td>
                                </tr>
                            <%
                                } else {
                                    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                                        int pId = entry.getKey();
                                        int qty = entry.getValue();
                                        
                                        // ডাটাবেজ থেকে আইডি দিয়ে প্রোডাক্টের ডিটেইলস আনা
                                        Product product = productDAO.getProductById(pId); 
                                        if (product != null) {
                                            double itemTotal = product.getPrice() * qty;
                                            grandTotal += itemTotal;
                            %>
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center gap-3">
                                                        <img src="<%= request.getContextPath() %>/images/<%= (product.getImage() != null && !product.getImage().isEmpty()) ? product.getImage() : "default.jpg" %>" class="product-img" alt="product">
                                                        <div>
                                                            <span class="fw-semibold text-dark d-block"><%= product.getName() %></span>
                                                            <small class="text-muted">ID: #<%= product.getId() %></small>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td class="fw-bold text-secondary">৳ <%= String.format("%,.2f", product.getPrice()) %></td>
                                                <td>
                                                    <!-- Quantity +/- কন্ট্রোল বাটন -->
                                                    <div class="d-flex justify-content-center align-items-center gap-2">
                                                        <a href="CartServlet?action=decrease&productId=<%= pId %>" class="btn btn-sm btn-light border px-2 py-1">-</a>
                                                        <span class="fw-bold px-2"><%= qty %></span>
                                                        <a href="CartServlet?action=add&productId=<%= pId %>" class="btn btn-sm btn-light border px-2 py-1">+</a>
                                                    </div>
                                                </td>
                                                <td class="fw-bold text-dark">৳ <%= String.format("%,.2f", itemTotal) %></td>
                                                <td class="text-center">
                                                    <!-- ডিলিট বাটন -->
                                                    <a href="CartServlet?action=remove&productId=<%= pId %>" class="btn btn-sm btn-outline-danger border-0">
                                                        <i class="fa-solid fa-trash-can"></i>
                                                    </a>
                                                </td>
                                            </tr>
                            <%
                                        }
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- অর্ডার সামারি ও চেকআউট কার্ড -->
        <div class="col-md-4">
            <div class="card shadow-sm cart-card p-4 bg-white">
                <h4 class="fw-bold mb-4">Order Summary</h4>
                <div class="d-flex justify-content-between mb-3 border-bottom pb-2">
                    <span class="text-muted">Subtotal</span>
                    <span class="fw-bold text-dark">৳ <%= String.format("%,.2f", grandTotal) %></span>
                </div>
                <div class="d-flex justify-content-between mb-3 border-bottom pb-2">
                    <span class="text-muted">Shipping</span>
                    <span class="text-success fw-bold"><%= grandTotal > 0 ? "FREE" : "৳ 0.00" %></span>
                </div>
                <div class="d-flex justify-content-between mb-4">
                    <span class="fs-5 fw-bold">Total Amount</span>
                    <span class="fs-5 fw-bold text-primary">৳ <%= String.format("%,.2f", grandTotal) %></span>
                </div>

                <% if (grandTotal > 0) { %>
                    <!-- কাস্টম চেকআউট প্রসেস লিংক -->
                    <a href="checkoutAllCart.jsp" class="btn btn-warning btn-lg w-100 fw-bold text-dark rounded-3 shadow-sm py-3">
                        <i class="fa-solid fa-credit-card me-2"></i> Proceed to Checkout
                    </a>
                <% } else { %>
                    <button class="btn btn-secondary btn-lg w-100 fw-bold rounded-3 py-3" disabled>Cart is Empty</button>
                <% } %>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
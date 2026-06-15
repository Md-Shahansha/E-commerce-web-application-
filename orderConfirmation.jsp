<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="model.Order" %>

<%
    String userEmail = (String) session.getAttribute("user");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String orderIdStr = request.getParameter("orderId");
    if (orderIdStr == null) {
        response.sendRedirect("userDashboard.jsp");
        return;
    }

    int orderId = Integer.parseInt(orderIdStr);
    OrderDAO orderDAO = new OrderDAO();
    Order order = orderDAO.getOrderById(orderId);

    if (order == null || !order.getUserEmail().equals(userEmail)) {
        response.sendRedirect("userDashboard.jsp");
        return;
    }

    // Online payment demo: paid=1 এলে status আপডেট করো
    if ("1".equals(request.getParameter("paid")) && "online".equals(order.getPaymentMethod())) {
        orderDAO.updatePaymentStatus(orderId, "Paid");
        order.setPaymentStatus("Paid");
    }

    boolean isCOD    = "cod".equals(order.getPaymentMethod());
    boolean isPaid   = "Paid".equals(order.getPaymentStatus());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Confirmed - MyShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .confirm-card { border: none; border-radius: 20px; max-width: 560px; margin: auto; }
        .tick-circle {
            width: 90px; height: 90px; border-radius: 50%;
            background: linear-gradient(135deg,#22c55e,#16a34a);
            display: flex; align-items: center; justify-content: center;
            margin: auto; font-size: 42px; color: white;
        }
        .info-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #f3f4f6; }
        .info-label { color: #6b7280; font-size: 14px; }
        .info-value { font-weight: 600; font-size: 14px; }
        .badge-cod    { background: #dcfce7; color: #15803d; padding: 4px 12px; border-radius: 20px; font-size: 12px; }
        .badge-online { background: #dbeafe; color: #1d4ed8; padding: 4px 12px; border-radius: 20px; font-size: 12px; }
        .badge-paid   { background: #22c55e; color: white; padding: 4px 12px; border-radius: 20px; font-size: 12px; }
        .total-row { background: #fff7f0; border-radius: 10px; padding: 12px 16px; }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="card confirm-card shadow p-4 p-md-5">

        <!-- Success Icon -->
        <div class="tick-circle mb-4">✓</div>
        <h4 class="text-center fw-bold">Order Confirmed!</h4>
        <p class="text-center text-muted mb-4">
            <% if (isCOD) { %>
                আপনার অর্ডার সফলভাবে placed হয়েছে। Delivery-র সময় টাকা দিন।
            <% } else { %>
                পেমেন্ট সফল হয়েছে। আপনার অর্ডার প্রক্রিয়াধীন।
            <% } %>
        </p>

        <!-- Order Details -->
        <div class="mb-4">
            <div class="info-row">
                <span class="info-label">Order ID</span>
                <span class="info-value text-primary">#<%= order.getId() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Product</span>
                <span class="info-value"><%= order.getProductName() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Quantity</span>
                <span class="info-value"><%= order.getQuantity() %> টি</span>
            </div>
            <div class="info-row">
                <span class="info-label">Delivery To</span>
                <span class="info-value"><%= order.getDeliveryName() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Phone</span>
                <span class="info-value"><%= order.getDeliveryPhone() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Address</span>
                <span class="info-value" style="max-width:55%; text-align:right;"><%= order.getDeliveryAddress() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Payment</span>
                <span class="info-value">
                    <% if (isCOD) { %>
                        <span class="badge-cod"><i class="fa-solid fa-money-bill-wave me-1"></i>Cash on Delivery</span>
                    <% } else if (isPaid) { %>
                        <span class="badge-paid"><i class="fa-solid fa-circle-check me-1"></i>Paid Online</span>
                    <% } else { %>
                        <span class="badge-online"><i class="fa-solid fa-credit-card me-1"></i>Online</span>
                    <% } %>
                </span>
            </div>
            <div class="info-row">
                <span class="info-label">Status</span>
                <span class="info-value text-warning fw-bold"><%= order.getOrderStatus() %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Order Date</span>
                <span class="info-value"><%= order.getOrderDate() %></span>
            </div>
        </div>

        <!-- Total -->
        <div class="total-row d-flex justify-content-between align-items-center mb-4">
            <span class="fw-bold fs-5">Total Amount</span>
            <span class="fw-bold fs-4 text-danger">৳ <%= String.format("%,.2f", order.getTotalAmount()) %></span>
        </div>

        <!-- COD reminder -->
        <% if (isCOD) { %>
        <div class="alert alert-warning rounded-3 text-center mb-4" style="font-size:13px;">
            <i class="fa-solid fa-truck-fast me-1"></i>
            Delivery agent আসলে <strong>৳ <%= String.format("%,.2f", order.getTotalAmount()) %></strong> প্রস্তুত রাখুন।
        </div>
        <% } %>

        <!-- Buttons -->
        <div class="d-grid gap-2">
            <a href="userDashboard.jsp" class="btn fw-bold text-white py-3"
               style="background: linear-gradient(135deg,#ff6a00,#ff9800); border:none; border-radius:12px;">
                <i class="fa-solid fa-house me-2"></i> Dashboard-এ ফিরুন
            </a>
            <a href="userDashboard.jsp" class="btn btn-outline-secondary fw-semibold py-2 rounded-3">
                <i class="fa-solid fa-bag-shopping me-1"></i> আরও কেনাকাটা করুন
            </a>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
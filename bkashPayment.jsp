<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Order" %>
<%
    // প্যারামিটার থেকে orderId নেওয়া, যদি না থাকে তবে ব্যাকআপ হিসেবে ০ বা সেশন থেকে চেক করা
    String orderIdStr = request.getParameter("orderId");
    int orderId = 0;
    if (orderIdStr != null && !orderIdStr.isEmpty()) {
        try {
            orderId = Integer.parseInt(orderIdStr);
        } catch(NumberFormatException e) {
            orderId = 0;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>bKash Payment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', sans-serif; }
        .bkash-card { border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .bkash-header { background-color: #e2136e; color: white; border-top-left-radius: 15px; border-top-right-radius: 15px; text-align: center; padding: 20px; }
        .btn-bkash { background-color: #e2136e; color: white; font-weight: bold; width: 100%; padding: 12px; border: none; border-radius: 8px; transition: 0.3s; }
        .btn-bkash:hover { background-color: #b80c56; color: white; }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card bkash-card">
                <div class="bkash-header">
                    <h3><i class="fa-solid fa-wallet me-2"></i>bKash Payment</h3>
                    <p class="mb-0 text-white-50">Order ID: #<%= orderId %></p>
                </div>
                <div class="card-body p-4">
                    
                    <form action="BkashPaymentServlet" method="post">
                        
                        <input type="hidden" name="orderId" value="<%= orderId %>">

                        <div class="mb-3">
                            <label class="form-label fw-bold text-secondary">bKash Personal/Agent Number</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                                <input type="text" name="bkashNumber" required class="form-control" placeholder="017XXXXXXXX">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold text-secondary">Transaction ID (TrxID)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-solid fa-key"></i></span>
                                <input type="text" name="trxId" required class="form-control" placeholder="9K28XBLZ99">
                            </div>
                        </div>

                        <div class="mt-4">
                            <button type="submit" class="btn btn-bkash shadow-sm">
                                <i class="fa-solid fa-circle-check me-2"></i>Confirm Payment
                            </button>
                        </div>
                    </form>
                    
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
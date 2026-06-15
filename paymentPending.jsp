<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // সেশন চেক (নিরাপত্তার জন্য)
    String userEmail = (String) session.getAttribute("user");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // সার্ভলেট বা ইউআরএল থেকে পাঠানো অর্ডার আইডি রিসিভ করা
    String orderIdStr = request.getParameter("orderId");
    if (orderIdStr == null || orderIdStr.isEmpty()) {
        orderIdStr = "N/A";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Verification Pending - MyShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: #f4f6f9;
            height: 100vh;
        }
        .pending-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            background: #ffffff;
            max-width: 550px;
            width: 100%;
        }
        .status-icon-box {
            position: relative;
            display: inline-block;
        }
        .pulse-effect {
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            border-radius: 50%;
            background: rgba(255, 193, 7, 0.2);
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(255, 193, 7, 0.5); }
            70% { transform: scale(1); box-shadow: 0 0 0 15px rgba(255, 193, 7, 0); }
            100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(255, 193, 7, 0); }
        }
        .order-id-badge {
            background: #fff0f5;
            color: #e2136e;
            font-weight: 700;
            padding: 6px 16px;
            border-radius: 30px;
            border: 1px dashed #e2136e;
            display: inline-block;
        }
        .btn-dashboard {
            background: linear-gradient(135deg, #1e88e5, #1565c0);
            border: none;
            color: white;
            font-weight: 600;
            padding: 12px 30px;
            border-radius: 10px;
            transition: 0.3s;
        }
        .btn-dashboard:hover {
            background: linear-gradient(135deg, #1565c0, #0d47a1);
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center p-3">

<div class="card pending-card p-5 text-center">
    
    <div class="status-icon-box mb-4">
        <div class="pulse-effect"></div>
        <i class="fa-solid fa-clock-rotate-left text-warning" style="font-size: 70px; position: relative; z-index: 2;"></i>
    </div>

    <h3 class="fw-bold text-dark mb-2">Payment Verification Pending</h3>
    <p class="text-muted px-3">আপনার বিকাশ পেমেন্ট তথ্যটি সফলভাবে জমা হয়েছে। আমাদের অ্যাডমিন প্যানেল ট্রানজেকশন আইডিটি যাচাই করছে।</p>
    
    <div class="my-4">
        <span class="order-id-badge fs-6">
            <i class="fa-solid fa-hashtag me-1"></i> Order ID: <%= orderIdStr %>
        </span>
    </div>

    <div class="alert alert-light text-start border rounded-3 p-3 mb-4 small text-secondary">
        <div class="d-flex gap-2 mb-2">
            <i class="fa-solid fa-circle-info text-info mt-1"></i>
            <span>ভেরিফিকেশন সম্পন্ন হতে সাধারণত <b>৫ থেকে ১৫ মিনিট</b> সময় লাগতে পারে।</span>
        </div>
        <div class="d-flex gap-2">
            <i class="fa-solid fa-shield-halved text-success mt-1"></i>
            <span>নিশ্চিতকরণ শেষ হলে আপনার ড্যাশবোর্ডে অর্ডারের স্ট্যাটাসটি <b>"Paid"</b> বা <b>"Confirmed"</b> দেখাবে।</span>
        </div>
    </div>

    <hr class="text-muted opacity-25">

    <div class="mt-3">
        <a href="userDashboard.jsp" class="btn btn-dashboard shadow-sm w-100">
            <i class="fa-solid fa-house-user me-2"></i> Back to Dashboard
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
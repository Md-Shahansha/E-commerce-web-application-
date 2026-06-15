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
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Online Payment - MyShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f0f2f5; }

        .pay-card {
            border: none;
            border-radius: 20px;
            max-width: 500px;
            margin: auto;
        }

        .order-summary-bar {
            background: linear-gradient(135deg, #ff6a00, #ff9800);
            border-radius: 14px;
            color: white;
            padding: 16px 20px;
        }

        .method-btn {
            border: 2px solid #e5e7eb;
            border-radius: 14px;
            padding: 14px 18px;
            background: white;
            width: 100%;
            text-align: left;
            font-weight: 600;
            transition: all .2s;
            cursor: pointer;
            position: relative;
        }
        .method-btn:hover { border-color: #cbd5e1; box-shadow: 0 2px 8px rgba(0,0,0,.08); }
        .method-btn.selected { border-color: #ff6a00 !important; box-shadow: 0 0 0 3px rgba(255,106,0,.15); }

        .method-btn.selected .check-icon { display: flex !important; }

        .check-icon {
            display: none;
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            width: 22px; height: 22px;
            background: #ff6a00;
            border-radius: 50%;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 11px;
        }

        /* Brand logo boxes */
        .logo-box {
            width: 48px; height: 48px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-weight: 900; font-size: 13px; flex-shrink: 0;
            overflow: hidden;
        }
        .logo-bkash  { background: #E2136E; color: white; }
        .logo-nagad  { background: #F05829; color: white; }
        .logo-rocket { background: #8B1FA8; color: white; }
        .logo-card   { background: #1a56db; color: white; }

        .method-name { font-size: 15px; font-weight: 700; color: #111827; }
        .method-sub  { font-size: 12px; color: #6b7280; font-weight: 400; margin-top: 2px; }

        /* number badge inside logo */
        .logo-img {
            width: 100%; height: 100%;
            object-fit: contain; padding: 6px;
        }

        #payBtn {
            background: linear-gradient(135deg, #ff6a00, #ff9800);
            border: none; border-radius: 14px;
            font-size: 16px; font-weight: 700;
            padding: 15px;
            transition: opacity .2s;
        }
        #payBtn:disabled { opacity: .5; cursor: not-allowed; }
        #payBtn:not(:disabled):hover { opacity: .9; }
    </style>
</head>
<body>

<div class="container py-5">
<div class="card pay-card shadow-lg p-4">

    <!-- Back -->
    <div class="mb-3">
        <a href="javascript:history.back()" class="text-muted text-decoration-none" style="font-size:14px;">
            <i class="fa-solid fa-arrow-left me-1"></i> Back
        </a>
    </div>

    <!-- Order Summary Bar -->
    <div class="order-summary-bar mb-4 d-flex justify-content-between align-items-center">
        <div>
            <div style="font-size:12px; opacity:.85;">Order</div>
            <div class="fw-bold fs-6">#<%= orderId %> &nbsp;·&nbsp; <%= order.getProductName() %></div>
        </div>
        <div class="text-end">
            <div style="font-size:12px; opacity:.85;">Total</div>
            <div class="fw-bold fs-5">৳ <%= String.format("%,.2f", order.getTotalAmount()) %></div>
        </div>
    </div>

    <p class="fw-semibold mb-3" style="font-size:14px; color:#374151;">পেমেন্ট মেথড বেছে নিন</p>

    <!-- Payment Options -->
    <div class="d-grid gap-3 mb-4">

        <!-- bKash -->
        <button class="method-btn" onclick="selectMethod(this, 'bkash')">
            <div class="d-flex align-items-center gap-3">
                <div class="logo-box logo-bkash">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/BKash_Logo.svg/200px-BKash_Logo.svg.png"
                         class="logo-img" alt="bKash"
                         onerror="this.style.display='none'; this.parentElement.innerHTML='bK';">
                </div>
                <div>
                    <div class="method-name">bKash</div>
                    <div class="method-sub">Mobile Banking · সহজে পেমেন্ট করুন</div>
                </div>
            </div>
            <span class="check-icon"><i class="fa-solid fa-check"></i></span>
        </button>

        <!-- Nagad -->
        <button class="method-btn" onclick="selectMethod(this, 'nagad')">
            <div class="d-flex align-items-center gap-3">
                <div class="logo-box logo-nagad">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/8/80/Nagad_Logo.svg/200px-Nagad_Logo.svg.png"
                         class="logo-img" alt="Nagad"
                         onerror="this.style.display='none'; this.parentElement.innerHTML='NG';">
                </div>
                <div>
                    <div class="method-name">Nagad</div>
                    <div class="method-sub">Mobile Banking · দ্রুত ও সহজ</div>
                </div>
            </div>
            <span class="check-icon"><i class="fa-solid fa-check"></i></span>
        </button>

        <!-- Rocket -->
        <button class="method-btn" onclick="selectMethod(this, 'rocket')">
            <div class="d-flex align-items-center gap-3">
                <div class="logo-box logo-rocket">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Rocket_logo_%28DBBL%29.png/200px-Rocket_logo_%28DBBL%29.png"
                         class="logo-img" alt="Rocket"
                         onerror="this.style.display='none'; this.parentElement.innerHTML='🚀';">
                </div>
                <div>
                    <div class="method-name">Rocket</div>
                    <div class="method-sub">Dutch-Bangla Mobile Banking</div>
                </div>
            </div>
            <span class="check-icon"><i class="fa-solid fa-check"></i></span>
        </button>

        <!-- Card -->
        <button class="method-btn" onclick="selectMethod(this, 'card')">
            <div class="d-flex align-items-center gap-3">
                <div class="logo-box logo-card">
                    <i class="fa-solid fa-credit-card" style="font-size:20px;"></i>
                </div>
                <div>
                    <div class="method-name">Credit / Debit Card</div>
                    <div class="method-sub">Visa &nbsp;·&nbsp; Mastercard &nbsp;·&nbsp; AMEX</div>
                </div>
            </div>
            <span class="check-icon"><i class="fa-solid fa-check"></i></span>
        </button>

    </div>

    <!-- Pay Button -->
    <button id="payBtn" class="btn w-100 text-white" disabled onclick="simulatePayment()">
        <i class="fa-solid fa-lock me-2"></i>
        Pay &nbsp;৳ <%= String.format("%,.2f", order.getTotalAmount()) %>
    </button>

    <!-- Demo Notice -->
    <div class="alert alert-warning mt-3 mb-0 py-2 rounded-3 text-center" style="font-size:12px;">
        ⚠️ Demo Page — Real gateway (SSLCommerz / bKash API) পরে integrate করতে হবে।
    </div>

    <div class="text-center mt-3">
        <a href="orderConfirmation.jsp?orderId=<%= orderId %>" class="text-muted" style="font-size:12px;">
            Skip &amp; View Confirmation →
        </a>
    </div>

</div>
</div>

<!-- Loading Overlay -->
<div id="loadingOverlay" style="display:none; position:fixed; inset:0; background:rgba(0,0,0,.6); z-index:9999; justify-content:center; align-items:center; flex-direction:column; color:white;">
    <div class="spinner-border mb-3" style="width:60px; height:60px; color:#ff9800;"></div>
    <h5 class="fw-bold">Payment Processing...</h5>
    <p style="opacity:.8;" id="processingMethod"></p>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    let selectedMethod = null;

    const methodLabels = {
        bkash:  'bKash দিয়ে পেমেন্ট হচ্ছে...',
        nagad:  'Nagad দিয়ে পেমেন্ট হচ্ছে...',
        rocket: 'Rocket দিয়ে পেমেন্ট হচ্ছে...',
        card:   'Card দিয়ে পেমেন্ট হচ্ছে...'
    };

    function selectMethod(btn, method) {
        document.querySelectorAll('.method-btn').forEach(b => b.classList.remove('selected'));
        btn.classList.add('selected');
        selectedMethod = method;
        document.getElementById('payBtn').disabled = false;
    }

    function simulatePayment() {
        if (!selectedMethod) return;
        document.getElementById('processingMethod').textContent = methodLabels[selectedMethod] || '';
        document.getElementById('loadingOverlay').style.display = 'flex';
        setTimeout(() => {
            window.location.href = 'orderConfirmation.jsp?orderId=<%= orderId %>&paid=1';
        }, 2500);
    }
</script>

</body>
</html>

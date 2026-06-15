<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%
    List<String[]> pendingPayments = (List<String[]>) request.getAttribute("pendingPayments");
    String status = request.getParameter("status");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Seller - Verify bKash Payments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark"><i class="fa-solid fa-shield-heart text-danger me-2"></i>bKash Payment Verification Panel</h2>
        <a href="sellerDashboard.jsp" class="btn btn-outline-secondary"><i class="fa-solid fa-arrow-left me-1"></i> Dashboard</a>
    </div>

    <% if ("success".equals(status)) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> পেমেন্ট স্ট্যাটাস সফলভাবে আপডেট করা হয়েছে!
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } else if ("failed".equals(status) || "error".equals(status)) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fa-solid fa-circle-exclamation me-2"></i> কোনো একটি সমস্যা হয়েছে। আবার চেষ্টা করুন।
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <div class="card border-0 shadow-sm rounded-3">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th class="ps-3">Order ID</th>
                            <th>Customer Name</th>
                            <th>Phone Number</th>
                            <th>bKash Number</th>
                            <th>Transaction ID (TrxID)</th>
                            <th>Amount</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (pendingPayments == null || pendingPayments.isEmpty()) { %>
                            <tr>
                                <td colspan="7" class="text-center py-5 text-muted">
                                    <i class="fa-solid fa-box-open d-block fs-1 mb-2"></i>
                                    কোনো পেন্ডিং বিকাশ পেমেন্ট পাওয়া যায়নি।
                                </td>
                            </tr>
                        <% } else { 
                            for (String[] payment : pendingPayments) { %>
                            <tr>
                                <td class="ps-3 fw-bold">#<%= payment[0] %></td>
                                <td><%= payment[4] %></td>
                                <td><%= payment[5] %></td>
                                <td class="text-primary fw-semibold"><%= payment[1] %></td>
                                <td><span class="badge bg-light text-dark border fs-6"><%= payment[2] %></span></td>
                                <td class="fw-bold text-success">৳ <%= payment[3] %></td>
                                <td class="text-center">
                                    <div class="d-inline-flex gap-2">
                                        <form action="<%= request.getContextPath() %>/SellerPaymentServlet" method="post" onsubmit="return confirm('আপনি কি এই পেমেন্টটি Approve করতে চান?');">
                                            <input type="hidden" name="orderId" value="<%= payment[0] %>">
                                            <input type="hidden" name="action" value="approve">
                                            <button type="submit" class="btn btn-sm btn-success px-3">
                                                <i class="fa-solid fa-check me-1"></i> Approve
                                            </button>
                                        </form>

                                        <form action="<%= request.getContextPath() %>/SellerPaymentServlet" method="post" onsubmit="return confirm('আপনি কি এই পেমেন্টটি Reject করতে চান?');">
                                            <input type="hidden" name="orderId" value="<%= payment[0] %>">
                                            <input type="hidden" name="action" value="reject">
                                            <button type="submit" class="btn btn-sm btn-danger px-3">
                                                <i class="fa-solid fa-xmark me-1"></i> Reject
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <%     }
                           } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
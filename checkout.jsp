<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Product" %>

<%
    // Session চেক
    String userEmail = (String) session.getAttribute("user");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Product product     = (Product) request.getAttribute("product");
    String payMethod    = (String)  request.getAttribute("paymentMethod");
    String errorMsg     = (String)  request.getAttribute("error");

    // CheckoutServlet থেকে পাঠানো বিকাশ ফর্ম দেখানোর ফ্ল্যাগ এবং তৈরি হওয়া অর্ডার আইডি
    Boolean showBkash   = (Boolean) request.getAttribute("showBkash");
    Integer generatedOrderId = (Integer) request.getAttribute("generatedOrderId");

    if (product == null) {
        response.sendRedirect("userDashboard.jsp");
        return;
    }

    boolean isOnline = "online".equals(payMethod);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout - MyShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .checkout-card { border: none; border-radius: 16px; }
        .section-title { font-size: 14px; font-weight: 700; color: #6b7280; text-transform: uppercase; letter-spacing: .5px; }
        .product-price { color: #ff6a00; font-weight: 700; font-size: 20px; }
        .payment-badge-online {
            background: linear-gradient(135deg,#1565c0,#1e88e5);
            color: white; padding: 6px 14px; border-radius: 20px; font-size: 13px;
        }
        .payment-badge-cod {
            background: #dcfce7; color: #15803d;
            padding: 6px 14px; border-radius: 20px; font-size: 13px; font-weight: 600;
        }
        .btn-place-order {
            background: linear-gradient(135deg,#ff6a00,#ff9800);
            border: none; color: white; font-weight: 700; font-size: 16px;
            padding: 14px; border-radius: 12px;
        }
        .btn-place-order:hover { background: linear-gradient(135deg,#e55f00,#e68900); color: white; }
        .form-control:focus { border-color: #ff6a00; box-shadow: 0 0 0 .2rem rgba(255,106,0,.2); }
        .summary-img { width: 80px; height: 80px; object-fit: cover; border-radius: 10px; }
        .qty-btn { width: 34px; height: 34px; border: 1px solid #dee2e6; background: white; border-radius: 8px; font-weight: 700; }
        .qty-btn:hover { background: #f3f4f6; }
        
        /* bKash Styles */
        .bkash-box {
            border: 2px solid #e2136e;
            background: #fff0f5;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(226, 19, 110, 0.2);
        }
        .btn-bkash {
            background: #e2136e;
            color: white;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            padding: 14px;
            transition: 0.3s;
        }
        .btn-bkash:hover {
            background: #b80c56;
            color: white;
        }
    </style>
</head>
<body>

<div class="container py-5" style="max-width: 860px;">

    <div class="d-flex align-items-center mb-4 gap-3">
        <a href="userDashboard.jsp" class="btn btn-sm btn-outline-secondary rounded-pill">
            <i class="fa-solid fa-arrow-left me-1"></i> Back
        </a>
        <h4 class="mb-0 fw-bold">🛒 Checkout</h4>
    </div>

    <% if (errorMsg != null) { %>
        <div class="alert alert-danger rounded-3"><i class="fa-solid fa-circle-exclamation me-2"></i><%= errorMsg %></div>
    <% } %>

    <div class="row g-4">

        <div class="col-lg-7">
            
            <% if (showBkash != null && showBkash && generatedOrderId != null) { %>
                
                <div class="card checkout-card bkash-box p-4 text-center">
                    <img src="https://www.logo.wine/a/logo/BKash/BKash-Icon-Logo.wine.svg" alt="bKash" style="height: 60px;">
                    <h4 class="mt-2 fw-bold" style="color: #e2136e;">bKash Payment</h4>
                    <p class="text-muted small">আপনার পেমেন্টটি সম্পন্ন করতে বিকাশ তথ্য দিয়ে নিশ্চিত করুন।</p>
                    
                    <div class="alert alert-dark py-2 text-start small mb-3">
                        <strong>Order ID:</strong> #<%= generatedOrderId %><br>
                        <strong>Payment Status:</strong> Pending Until Verification
                    </div>

                    <form action="<%= request.getContextPath() %>/BkashPaymentServlet" method="post" class="text-start">
                        
                        <input type="hidden" name="orderId" value="<%= generatedOrderId %>">

                        <div class="mb-3">
                            <label class="form-label small fw-bold text-secondary">bKash Number</label>
                            <input type="text" name="bkashNumber" class="form-control form-control-lg" placeholder="01XXXXXXXXX" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-bold text-secondary">Transaction ID (TrxID)</label>
                            <input type="text" name="trxId" class="form-control form-control-lg" placeholder="9K28XBLZ99" required>
                        </div>

                        <button type="submit" class="btn btn-lg btn-bkash w-100 shadow-sm">
                            <i class="fa-solid fa-circle-check me-2"></i> Confirm Payment
                        </button>
                    </form>
                </div>

            <% } else { %>
                
                <div class="card checkout-card shadow-sm p-4">
                    <p class="section-title mb-3"><i class="fa-solid fa-location-dot me-1"></i> Delivery Information</p>

                    <form action="<%= request.getContextPath() %>/CheckoutServlet" method="post">
                        <input type="hidden" name="productId"     value="<%= product.getId() %>">
                        <input type="hidden" name="paymentMethod" value="<%= payMethod %>">
                        <input type="hidden" name="quantity"      id="quantityInput" value="1">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Full Name <span class="text-danger">*</span></label>
                            <input type="text" name="deliveryName" class="form-control" placeholder="আপনার পুরো নাম" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Phone Number <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text">🇧🇩 +880</span>
                                <input type="tel" name="deliveryPhone" class="form-control" placeholder="01XXXXXXXXX" pattern="0[0-9]{10}" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Delivery Address <span class="text-danger">*</span></label>
                            <textarea name="deliveryAddress" class="form-control" rows="3" placeholder="বাড়ি নম্বর, রাস্তা, এলাকা, জেলা" required></textarea>
                        </div>

                        <button type="submit" class="btn btn-place-order w-100 mt-2">
                            <% if (isOnline) { %>
                                <i class="fa-solid fa-credit-card me-2"></i> Proceed to bKash Gateway
                            <% } else { %>
                                <i class="fa-solid fa-check-circle me-2"></i> Place Order (Cash on Delivery)
                            <% } %>
                        </button>
                    </form>
                </div>

            <% } %>
            
        </div>

        <div class="col-lg-5">
            <div class="card checkout-card shadow-sm p-4">
                <p class="section-title mb-3"><i class="fa-solid fa-receipt me-1"></i> Order Summary</p>

                <div class="d-flex gap-3 mb-3 align-items-center">
                    <img src="<%= request.getContextPath() %>/images/<%= (product.getImage() != null && !product.getImage().isEmpty()) ? product.getImage() : "default.jpg" %>"
                         class="summary-img shadow-sm" alt="product">
                    <div>
                        <div class="fw-semibold" style="font-size:15px;"><%= product.getName() %></div>
                        <div class="product-price mt-1">৳ <%= String.format("%,.2f", product.getPrice()) %></div>
                    </div>
                </div>

                <hr>

                <div class="d-flex justify-content-between align-items-center mb-3">
                    <span class="fw-semibold">Quantity</span>
                    <div class="d-flex align-items-center gap-2">
                        <% if (showBkash == null || !showBkash) { %>
                            <button type="button" class="qty-btn" onclick="changeQty(-1)">−</button>
                            <span id="qtyDisplay" class="fw-bold fs-5">1</span>
                            <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
                        <% } else { %>
                            <span class="badge bg-secondary fs-6">Locked</span>
                        <% } %>
                    </div>
                </div>

                <hr>

                <div class="d-flex justify-content-between mb-2 text-muted">
                    <span>Subtotal</span>
                    <span id="subtotal">৳ <%= String.format("%,.2f", product.getPrice()) %></span>
                </div>
                <div class="d-flex justify-content-between mb-2 text-muted">
                    <span>Delivery</span>
                    <span class="text-success fw-semibold">Free</span>
                </div>
                <hr>
                <div class="d-flex justify-content-between fw-bold fs-5">
                    <span>Total</span>
                    <span id="total" class="text-danger">৳ <%= String.format("%,.2f", product.getPrice()) %></span>
                </div>

                <hr>

                <div class="d-flex justify-content-between align-items-center">
                    <span class="fw-semibold">Payment</span>
                    <% if (isOnline) { %>
                        <span class="payment-badge-online"><i class="fa-solid fa-credit-card me-1"></i> Pay Online</span>
                    <% } else { %>
                        <span class="payment-badge-cod"><i class="fa-solid fa-money-bill-wave me-1"></i> Cash on Delivery</span>
                    <% } %>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const unitPrice = <%= product.getPrice() %>;
    let qty = 1;

    function changeQty(delta) {
        qty = Math.max(1, qty + delta);
        document.getElementById('qtyDisplay').textContent = qty;
        document.getElementById('quantityInput').value = qty;

        const total = (unitPrice * qty).toLocaleString('en-IN', { minimumFractionDigits: 2 });
        document.getElementById('subtotal').textContent = '৳ ' + total;
        document.getElementById('total').textContent    = '৳ ' + total;
    }
</script>

</body>
</html>
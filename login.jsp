<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - MyShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f5f5f5; }
        .login-box { margin-top: 80px; }
        .card { border: none; border-radius: 15px; }
        .logo { color: #f57224; font-size: 35px; font-weight: bold; }
        .nav-tabs { border-bottom: none; margin-bottom: 20px; }
        .nav-tabs .nav-link { border: none; color: #666; font-weight: 500; padding: 10px 20px; }
        .nav-tabs .nav-link.active { color: #f57224; background: none; border-bottom: 2px solid #f57224; }
        .btn-warning { background: #f57224; border: none; color: white; }
        .btn-warning:hover { background: #e5671a; color: white; }
        .seller-note { background: #fff3e0; padding: 10px; border-radius: 5px; margin-top: 15px; font-size: 12px; color: #f57224; }
    </style>
</head>
<body>

<div class="container login-box">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow p-4">
                <div class="text-center mb-4">
                    <div class="logo">MyShop</div>
                    <p>Welcome Back</p>
                </div>
                
                <ul class="nav nav-tabs justify-content-center" id="loginTab" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="customer-tab" data-bs-toggle="tab" data-bs-target="#customer" type="button" role="tab">Customer Login</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="seller-tab" data-bs-toggle="tab" data-bs-target="#seller" type="button" role="tab">Seller Login</button>
                    </li>
                </ul>
                
                <div class="tab-content mt-3">
                    <div class="tab-pane fade show active" id="customer" role="tabpanel">
                        <form action="<%= request.getContextPath() %>/LoginServlet" method="post">
                            <input type="hidden" name="role" value="customer">
                            <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
                            <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
                            <button class="btn btn-warning w-100" type="submit">Login as Customer</button>
                        </form>
                    </div>
                    
                    <div class="tab-pane fade" id="seller" role="tabpanel">
                        <form action="<%= request.getContextPath() %>/SellerLoginServlet" method="post">
                            <input type="email" name="email" class="form-control mb-3" placeholder="Seller Email" required>
                            <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
                            <button class="btn btn-warning w-100" type="submit">Login as Seller</button>
                        </form>
                        <div class="seller-note text-center">
                            <span>Grow your business with MyShop Seller Center.</span>
                        </div>
                    </div>
                </div>
                
                <div class="text-center mt-3">
                    <a href="signup.jsp">Create New Account</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<%
    if(request.getParameter("error") != null) {
        out.println("<script>alert('Invalid email or password!');</script>");
    }
%>

</body>
</html>
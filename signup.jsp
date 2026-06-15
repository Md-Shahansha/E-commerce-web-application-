


<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Sign Up - MyShop</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

body{
    background:#f5f5f5;
}

.signup-box{
    margin-top:80px;
}

.logo{
    color:#f57224;
    font-size:35px;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="container signup-box">

<div class="row justify-content-center">

<div class="col-md-5">

<div class="card shadow p-4">

<div class="text-center mb-4">

<div class="logo">
MyShop
</div>

<h3>Create Account</h3>

</div>

<form action="SignupServlet" method="post">

<input type="email"
       name="email"
       class="form-control mb-3"
       placeholder="Email"
       required>
<input type="password"
       name="password"
       class="form-control mb-3"
       placeholder="Password"
       required>

<select name="role"
        class="form-control mb-3">

    <option value="customer">
        Customer
    </option>

    <option value="seller">
        Seller
    </option>

</select>

<button class="btn btn-warning w-100">
Sign Up
</button>

<button class="btn btn-warning w-100">
Sign Up
</button>

</form>

<div class="text-center mt-3">

<a href="login.jsp">
Already have an account? Login
</a>

</div>

</div>

</div>

</div>

</div>

</body>
</html>
```

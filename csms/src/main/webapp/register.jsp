<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CSMS - Create Account</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    min-height: 100vh;
    background: linear-gradient(-45deg,#0f2027,#1a2a38,#0d1b22,#203a43);
    background-size: 400% 400%;
    animation: bgMove 18s ease infinite;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Segoe UI', sans-serif;
}

@keyframes bgMove {
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* Card */
.register-card {
    width: 100%;
    max-width: 800px;
    padding: 45px;
    border-radius: 25px;
    background: rgba(255, 255, 255, 0.06);
    backdrop-filter: blur(20px);
    box-shadow: 0 0 40px rgba(0, 255, 255, 0.3);
    color: white;
    animation: floatCard 6s ease-in-out infinite;
}

@keyframes floatCard {
    0%{transform:translateY(0);}
    50%{transform:translateY(-8px);}
    100%{transform:translateY(0);}
}

/* Title */
.register-card h2 {
    text-align: center;
    margin-bottom: 35px;
    font-weight: 700;
    background: linear-gradient(90deg,#00f5ff,#ff00ff,#00ff9f);
    background-size: 300%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: titleMove 6s linear infinite;
}

@keyframes titleMove {
    0%{background-position:0%;}
    100%{background-position:300%;}
}

/* Inputs */
.form-control,
.form-select {
    background: rgba(255,255,255,0.12);
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
    border-radius: 12px;
    transition: 0.3s;
}

.form-control::placeholder {
    color: #ccc;
}

.form-control:focus,
.form-select:focus {
    background: rgba(255,255,255,0.2);
    border-color: #00ff9f;
    box-shadow: 0 0 15px #00ff9f;
    color: black;
}

/* Button */
.btn-custom {
    background: linear-gradient(90deg,#00f5ff,#00ff9f);
    border: none;
    font-weight: 600;
    padding: 12px;
    border-radius: 12px;
    transition: 0.4s;
}

.btn-custom:hover {
    transform: scale(1.05);
    box-shadow: 0 0 25px #00ff9f;
}

/* Login link */
.login-link {
    color: #00ffcc;
    text-decoration: none;
}

.login-link:hover {
    text-shadow: 0 0 10px #00ffcc;
}

/* Responsive */
@media (max-width: 768px) {
    .register-card {
        padding: 30px;
    }
}

/*it for error mssg showing */
.alert {
    animation: fadeIn 0.4s ease-in-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-5px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>
</head>

<body>

<div class="register-card">

<h2>Create Your Account</h2>
<% 
        String error = (String) request.getAttribute("errorMessage");
        if (error != null) {
    %>
        <div class="alert alert-danger text-center mt-3 rounded-3 shadow-sm">
            <%= error %>
        </div>
    <%
        }
    %>

<form action="RegisterServlet" method="post">

<div class="row">

<div class="col-md-6">

<div class="mb-4">
<label class="form-label">Full Name</label>
<input type="text" name="name" class="form-control" placeholder="Enter your name" required>
</div>

<div class="mb-4">
<label class="form-label">Password</label>
<input type="password" name="password" class="form-control" placeholder="Enter password" required>
</div>

<div class="mb-4">
<label class="form-label">Phone</label>
<input type="tel" name="phone" class="form-control" placeholder="+91 9876543210" pattern="\+91\s[0-9]{10}" required>
</div>



</div>

<div class="col-md-6">

<div class="mb-4">
<label class="form-label">Email</label>
<input type="email" name="email" class="form-control" placeholder="Enter your email" required>
</div>

<div class="mb-4">
<label class="form-label">Confirm Password</label>
<input type="password" name="confirmPassword" class="form-control" placeholder="Confirm password" required>
</div>

<div class="mb-4">
<label class="form-label ">Role</label>
<select name="role" class="form-select" required>
<option value="">Select Role</option>
<option value="USER">User</option>
<option value="ADMIN">Admin</option>
</select>
</div>

</div>

</div>

<div class="d-grid mt-4">
<button type="submit" class="btn btn-custom">
Create Account
</button>
</div>

<div class="text-center mt-3">
Already have an account?
<a href="login.jsp" class="login-link">Login</a>
</div>

</form>

</div>

</body>

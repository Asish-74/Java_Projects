<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CSMS - Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

html { scroll-behavior: smooth; }

body {
    margin: 0;
    height: 100vh;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(-45deg,#0f2027,#1a2a38,#0d1b22,#203a43);
    background-size: 400% 400%;
    animation: bgMove 18s ease infinite;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
}

@keyframes bgMove {
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* Floating Circles */
.circle {
    position: absolute;
    border-radius: 50%;
    background: rgba(0, 255, 255, 0.12);
    filter: blur(20px);
    animation: float 10s infinite ease-in-out;
}

.circle:nth-child(1) {
    width: 200px;
    height: 200px;
    top: 10%;
    left: 15%;
}

.circle:nth-child(2) {
    width: 250px;
    height: 250px;
    bottom: 15%;
    right: 10%;
    animation-duration: 14s;
}

.circle:nth-child(3) {
    width: 150px;
    height: 150px;
    top: 70%;
    left: 5%;
    animation-duration: 12s;
}

@keyframes float {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-40px); }
    100% { transform: translateY(0px); }
}

/* Card */
.login-card {
    position: relative;
    z-index: 1;
    width: 100%;
    max-width: 450px;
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
    50%{transform:translateY(-6px);}
    100%{transform:translateY(0);}
}

/* Title */
.login-card h2 {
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
.form-control {
    background: rgba(255,255,255,0.12);
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
    border-radius: 12px;
    transition: 0.3s;
}

.form-control::placeholder {
    color: #ccc;
}

.form-control:focus {
    background: rgba(255,255,255,0.2);
    border-color: #00ff9f;
    box-shadow: 0 0 15px #00ff9f;
    color: white;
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

/* Register Link */
.register-link {
    color: #00ffcc;
    text-decoration: none;
}

.register-link:hover {
    text-shadow: 0 0 10px #00ffcc;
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
<div class="circle"></div>
<div class="circle"></div>
<div class="circle"></div>

<div class="login-card">

<h2>Welcome Back</h2>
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
    
 <%
String reset=request.getParameter("reset");

if("1".equals(reset)){
%>

<div class="alert alert-success text-center">
Password reset successfully. Please login.
</div>

<%
}
%>
<form action="LoginServlet" method="post">

<div class="mb-4">
<label>Email</label>
<input type="email" name="email" class="form-control" placeholder="Enter your email" required>
</div>

<div class="mb-4">
<label>Password</label>
<input type="password" name="password" class="form-control" placeholder="Enter your password" required>

<div class="text-end mt-2">
<a href="forgotPassword.jsp" class="register-link">
Forgot Password?
</a>
</div>

</div>

<div class="d-grid mt-4">
<button type="submit" class="btn btn-custom">
Login
</button>
</div>

<div class="text-center mt-4">
Don't have an account?
<a href="register.jsp" class="register-link">Register</a>
</div>

</form>

</div>

</body>
</html>
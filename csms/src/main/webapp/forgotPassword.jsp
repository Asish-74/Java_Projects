<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<title>Forgot Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
min-height:100vh;
display:flex;
align-items:center;
justify-content:center;
font-family:'Segoe UI',sans-serif;
color:white;
}

.card{
width:400px;
background:#1e2d3b;
padding:30px;
border-radius:15px;
color:white;
}

</style>

</head>

<body>

<div class="card">

<h3 class="text-center mb-4">Forgot Password</h3>

<%
String error=request.getParameter("error");

if("1".equals(error)){
%>

<div class="alert alert-danger text-center">

Invalid email. Please enter a registered email.

</div>

<%
}
%>
<form action="ResetPasswordServlet" method="post">

<div class="mb-3">

<label>Email</label>

<input type="email" name="email" class="form-control" required>

</div>

<div class="mb-3">

<label>New Password</label>

<input type="password" name="password" class="form-control" required>

</div>

<button class="btn btn-success w-100">

Reset Password

</button>

</form>

<div class="text-center mt-3">

<a href="login.jsp" class="text-info">Back to Login</a>

</div>

</div>

</body>

</html>
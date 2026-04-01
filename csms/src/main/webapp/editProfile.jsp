<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="csms.entity.User" %>

<%
User user = (User) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Edit Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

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

.profile-card{
width:520px;
background:#1e2d3b;
border-radius:15px;
padding:35px;
box-shadow:0 0 20px rgba(0,0,0,0.4);
}

.profile-title{
text-align:center;
font-weight:bold;
margin-bottom:30px;
color:#00ff9f;
}

.form-control{
background:#2c3e50;
border:none;
color:white;
}

.form-control:focus{
background:#2c3e50;
color:white;
box-shadow:none;
border:1px solid #00ff9f;
}

.btn-success{
background:#00ff9f;
border:none;
font-weight:bold;
}

.btn-success:hover{
background:#00e68a;
}

.btn-secondary{
margin-left:10px;
}

</style>

</head>

<body>

<div class="profile-card">

<h3 class="profile-title">
<i class="fa-solid fa-user-pen"></i> Edit Profile
</h3>

<!-- FORM START -->

<form action="UpdateProfileServlet" method="post">

<div class="mb-3">

<label class="form-label">Full Name</label>

<input type="text"
name="name"
class="form-control"
value="<%=user.getName()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">Email Address</label>

<input type="email"
name="email"
class="form-control"
value="<%=user.getEmail()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">Phone Number</label>

<input type="text"
name="phone"
class="form-control"
value="<%=user.getPhoneNo()%>"
required>

</div>

<div class="text-center mt-4">

<button type="submit" class="btn btn-success px-4">

<i class="fa-solid fa-floppy-disk"></i> Update Profile

</button>

<a href="userDashboard.jsp" class="btn btn-secondary px-4">

Cancel

</a>

</div>

</form>

<!-- FORM END -->

</div>

</body>

</html>
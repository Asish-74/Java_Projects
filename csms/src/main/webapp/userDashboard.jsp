<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="csms.entity.User" %>
<%@ page import="csms.services.UserServices" %>

<%
User user = (User) session.getAttribute("user");

if(user == null){
response.sendRedirect("login.jsp");
return;
}

UserServices service = new UserServices();

int totalRequests = service.getTotalRequests(user.getUserId());
int pendingRequests = service.getPendingRequests(user.getUserId());
int completedRequests = service.getCompletedRequests(user.getUserId());

boolean hasRequests = totalRequests > 0;

String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>CSMS Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

body{
background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
color:white;
min-height:100vh;
}

.navbar{
background:#121a22;
}

.card{
background:#1e2d3b;
border:none;
border-radius:12px;
color:white;
}

.service-img{
height:200px;
object-fit:cover;
}

.price{
color:#00ff9f;
font-weight:bold;
font-size:18px;
}

.stat-number{
font-size:30px;
font-weight:bold;
}

.modal-content{
background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
}
</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-dark px-4 shadow">

<span class="navbar-brand text-info fw-bold">
CSMS
</span>

<div class="dropdown">

<button class="btn btn-outline-light dropdown-toggle" data-bs-toggle="dropdown">

<%=user.getName()%>

</button>

<ul class="dropdown-menu dropdown-menu-end">

<li>
<a class="dropdown-item" data-bs-toggle="modal" data-bs-target="#profileModal">
Profile
</a>
</li>

<li><hr class="dropdown-divider"></li>

<li>
<a class="dropdown-item text-danger" href="LogoutServlet">
Logout
</a>
</li>

</ul>

</div>

</nav>

<!-- SUCCESS MESSAGE -->

<%
if("1".equals(success)){
%>

<div class="container mt-3">

<div class="alert alert-success alert-dismissible fade show text-center" role="alert">

<strong>Service request submitted successfully!</strong>

<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

</div>

</div>

<%
}
%>


<!-- Profile Updated -->
<%
String profileUpdated = request.getParameter("profileUpdated");

if("1".equals(profileUpdated)){
%>

<div class="container mt-3">

<div class="alert alert-success alert-dismissible fade show text-center" role="alert">

<strong>Profile updated successfully!</strong>

<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

</div>

</div>

<%
}
%>

<!-- PROFILE MODAL -->

<div class="modal fade" id="profileModal">

<div class="modal-dialog">

<div class="modal-content">

<div class="modal-header">

<h5 class="modal-title">User Profile</h5>

<button class="btn-close" data-bs-dismiss="modal"></button>

</div>

<div class="modal-body">

<p><b>Name:</b> <%=user.getName()%></p>

<p><b>Email:</b> <%=user.getEmail()%></p>

<p><b>Phone:</b> <%=user.getPhoneNo()%></p>

<div class="text-end mt-3">

<a href="editProfile.jsp" class="btn btn-warning">

Edit Profile

</a>

</div>

</div>

</div>

</div>

</div>

<div class="container mt-4">

<!-- REQUEST STATS -->

<div class="row g-4 text-center">

<div class="col-md-4">

<div class="card p-3">

<h5>Total Requests</h5>

<div class="stat-number text-info">

<%=totalRequests%>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card p-3">

<h5>Pending</h5>

<div class="stat-number text-warning">

<%=pendingRequests%>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card p-3">

<h5>Completed</h5>

<div class="stat-number text-success">

<%=completedRequests%>

</div>

</div>

</div>

</div>

<!-- QUICK ACTION -->

<div class="mt-5">

<h4>Quick Actions</h4>

<div class="d-flex gap-3 mt-3">

<a href="createRequest.jsp" class="btn btn-info">

Create Request

</a>

<% if(hasRequests){ %>

<a href="MyRequestsServlet" class="btn btn-primary">

My Requests

</a>

<% } else { %>

<button class="btn btn-secondary" disabled>

My Requests

</button>

<% } %>

</div>

</div>

<!-- SERVICES -->

<div class="mt-5">

<h3 class="fw-bold mb-4">Computer Repair Services</h3>

<div class="row g-4">

<!-- SERVICE 1 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1587202372616-b43abea06c2a"
class="service-img">

<div class="card-body">

<h5>Motherboard Repair</h5>

<p>Fix chipset damage and board level circuit failures.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>1500
</p>

</div>

</div>

</div>

<!-- SERVICE 2 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45"
class="service-img">

<div class="card-body">

<h5>Laptop Hardware Repair</h5>

<p>Repair keyboard, RAM faults and charging port issues.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>1200
</p>

</div>

</div>

</div>

<!-- SERVICE 3 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1518770660439-4636190af475"
class="service-img">

<div class="card-body">

<h5>Software Installation</h5>

<p>Install Windows, drivers and antivirus.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>500
</p>

</div>

</div>

</div>

<!-- SERVICE 4 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1581092334651-ddf26d9a09d0"
class="service-img">

<div class="card-body">

<h5>Laptop Screen Replacement</h5>

<p>Replace broken laptop display panels.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>2500
</p>

</div>

</div>

</div>

<!-- SERVICE 5 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1581092580497-e0d23cbdf1dc"
class="service-img">

<div class="card-body">

<h5>Data Recovery</h5>

<p>Recover deleted or damaged data from HDD or SSD.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>2000
</p>

</div>

</div>

</div>

<!-- SERVICE 6 -->

<div class="col-lg-4 col-md-6">

<div class="card h-100 shadow">

<img src="https://images.unsplash.com/photo-1587202372775-e229f172b9d7"
class="service-img">

<div class="card-body">

<h5>PC Cleaning & Servicing</h5>

<p>Internal dust cleaning and maintenance.</p>

<p class="price">
<i class="fa-solid fa-indian-rupee-sign"></i>800
</p>

</div>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, csms.entity.ServiceRequest, csms.entity.User" %>

<%
User admin = (User) session.getAttribute("user");

if(admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())){
    response.sendRedirect("../login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
background-color:#f5f5f5;
}

.table-container{
background:white;
padding:20px;
border-radius:8px;
box-shadow:0px 0px 10px rgba(0,0,0,0.1);
}
</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

<div class="container-fluid">

<a class="navbar-brand">CSMS Admin Panel</a>

<div class="dropdown ms-auto">

<button class="btn btn-light dropdown-toggle" data-bs-toggle="dropdown">
Account
</button>

<ul class="dropdown-menu dropdown-menu-end">

<li>
<a class="dropdown-item" href="adminProfile.jsp">Profile</a>
</li>

<li>
<a class="dropdown-item" href="../LogoutServlet">Logout</a>
</li>

</ul>

</div>

</div>

</nav>


<!-- Dashboard Content -->

<div class="container mt-4">

<h3 class="mb-4">All Service Requests</h3>

<div class="table-container">

<table class="table table-bordered table-hover">

<thead class="table-dark">

<tr>

<th>Request ID</th>
<th>User ID</th>
<th>Service ID</th>
<th>Device Type</th>
<th>Description</th>
<th>Status</th>
<th>Created Date</th>

</tr>

</thead>

<tbody>

<%

List<ServiceRequest> requests =
(List<ServiceRequest>) request.getAttribute("requests");

if(requests != null && !requests.isEmpty()){

for(ServiceRequest r : requests){

%>

<tr>

<td><%= r.getRequestId() %></td>
<td><%= r.getUserId() %></td>
<td><%= r.getServiceId() %></td>
<td><%= r.getIssueType() %></td>
<td><%= r.getDescription() %></td>

<td>

<%

String status = r.getStatus();

if("Pending".equalsIgnoreCase(status)){

%>
<span class="badge bg-warning text-dark">Pending</span>
<%

}else if("Completed".equalsIgnoreCase(status)){

%>
<span class="badge bg-success">Completed</span>
<%

}else if("Cancelled".equalsIgnoreCase(status)){

%>
<span class="badge bg-danger">Cancelled</span>
<%

}else{

%>
<span class="badge bg-secondary"><%= status %></span>
<%

}

%>

</td>

<td><%= r.getCreatedAt() %></td>

</tr>

<%

}

}else{

%>

<tr>
<td colspan="7" class="text-center">No Service Requests Found</td>
</tr>

<%

}

%>

</tbody>

</table>

</div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
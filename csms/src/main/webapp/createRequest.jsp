<%@ page import="java.util.*,csms.entity.Services,csms.entity.User,csms.services.UserServices" %>

<%
User user = (User)session.getAttribute("user");

if(user == null){
response.sendRedirect("login.jsp");
return;
}

UserServices service = new UserServices();
List<Services> services = service.getAllServices();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Create Service Request</title>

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

.table{
color:white;
}

.table thead{
background:#121a22;
}

textarea::placeholder{
color:#b8c7d1;
opacity:1;
}

input::placeholder{
color:#b8c7d1;
opacity:1;
}

/* Bigger checkbox */

input[type="checkbox"]{
transform: scale(1.6);
cursor:pointer;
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

<li><a class="dropdown-item" href="userDashboard.jsp">Dashboard</a></li>

<li><a class="dropdown-item" href="myRequests.jsp">My Requests</a></li>

<li><hr class="dropdown-divider"></li>

<li><a class="dropdown-item text-danger" href="LogoutServlet">Logout</a></li>

</ul>

</div>

</nav>


<div class="container mt-5">

<div class="card p-4">

<h3 class="mb-4">
<i class="fa-solid fa-wrench"></i> Create Service Request
</h3>

<!-- ERROR MESSAGE -->

<%
String error = (String)request.getAttribute("error");
if(error != null){
%>

<div class="alert alert-danger">
<%=error%>
</div>

<%
}
%>


<form action="CreateRequestServlet" method="post">


<!-- SERVICE LIST -->

<h5>Select Service</h5>

<table class="table table-dark table-hover mt-3">

<thead>
<tr>
<th>Select</th>
<th>ID</th>
<th>Service Name</th>
<th>Price</th>
<th>Estimated Time</th>
</tr>
</thead>

<tbody>

<%
for(Services s : services){
%>

<tr>

<td>
<input type="checkbox"
name="serviceIds"
value="<%=s.getServiceId()%>">
</td>

<td><%=s.getServiceId()%></td>

<td><%=s.getServiceName()%></td>

<td>
<i class="fa-solid fa-indian-rupee-sign"></i>
<%=s.getPrice()%>
</td>

<td><%=s.getEstimatedTime()%></td>

</tr>

<%
}
%>

</tbody>

</table>


<!-- DEVICE TYPE -->

<div class="mb-3 mt-4">

<label class="form-label">Device Type</label>

<select name="device" class="form-control">

<option value="Laptop">Laptop</option>
<option value="Desktop">Desktop</option>
<option value="Printer">Printer</option>
<option value="Other">Other</option>

</select>

</div>


<!-- PROBLEM DESCRIPTION -->

<div class="mb-3">

<label class="form-label text-white">Describe Your Problem</label>

<textarea
name="description"
rows="4"
class="form-control"
placeholder="Explain the issue you are facing..."
required></textarea>

</div>


<!-- SUBMIT BUTTON -->

<button class="btn btn-success">

<i class="fa-solid fa-paper-plane"></i>
Submit Request

</button>


<a href="userDashboard.jsp" class="btn btn-secondary">

Cancel
</a>


</form>

</div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
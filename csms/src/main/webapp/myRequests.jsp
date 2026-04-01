<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,csms.entity.ServiceRequest,csms.entity.User" %>

<%
User user = (User) session.getAttribute("user");

if(user == null){
response.sendRedirect("login.jsp");
return;
}

List<ServiceRequest> requests =
(List<ServiceRequest>) request.getAttribute("requests");
%>

<!DOCTYPE html>
<html>

<head>
<title>My Requests</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-dark text-white">

<div class="container mt-5">

<h2>My Service Requests</h2>

<table class="table table-dark table-striped mt-4">

<thead>

<tr>
<th>ID</th>
<th>Service ID</th>
<th>Device</th>
<th>Description</th>
<th>Status</th>
<th>Date</th>
<th>Action</th>
</tr>

</thead>

<tbody>

<%
if(requests != null){

for(ServiceRequest r : requests){
%>

<tr>

<td><%=r.getRequestId()%></td>
<td><%=r.getServiceId()%></td>
<td><%=r.getIssueType()%></td>
<td><%=r.getDescription()%></td>
<td>

<%
String status = r.getStatus();

if("Pending".equals(status)){
%>

<span class="badge bg-warning text-dark">Pending</span>

<%
}else if("Completed".equals(status)){
%>

<span class="badge bg-success">Completed</span>

<%
}else if("Cancelled".equals(status)){
%>

<span class="badge bg-danger">Cancelled</span>

<%
}else{
%>

<span class="badge bg-secondary"><%=status%></span>

<%
}
%>

</td>
<td><%=r.getCreatedAt()%></td>

<td>

<% if("Pending".equals(r.getStatus())){ %>

<a href="CancelRequestServlet?id=<%=r.getRequestId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to cancel this request?');">

Cancel

</a>

<% } else { %>

<span class="text-muted">Not Allowed</span>

<% } %>

</td>

</tr>

<%
}
}
%>

</tbody>

</table>

<a href="userDashboard.jsp" class="btn btn-secondary">
Back
</a>

</div>

</body>

</html>
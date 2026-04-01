package csms.controller;

import java.io.IOException;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import csms.entity.User;

import csms.services.UserServices;

@WebServlet("/CreateRequestServlet")
public class CreateRequestServlet extends HttpServlet{

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

HttpSession session=request.getSession();
User user=(User)session.getAttribute("user");
int userId=user.getUserId();

String device=request.getParameter("device");
String description=request.getParameter("description");
String[] serviceIds=request.getParameterValues("serviceIds");


if(serviceIds==null){
request.setAttribute("error","Please select at least one service.");
request.getRequestDispatcher("createRequest.jsp")
.forward(request,response);
return;
}

UserServices us=new UserServices();
for(String id:serviceIds){
int serviceId=Integer.parseInt(id);
us.saveRequest(userId,serviceId,device,description);

}
response.sendRedirect("userDashboard.jsp?success=1");
}
}
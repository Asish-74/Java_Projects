package csms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import csms.entity.User;
import csms.services.UserServices;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet{

protected void doPost(HttpServletRequest req,HttpServletResponse resp)
throws ServletException,IOException{

HttpSession session = req.getSession();

User user = (User) session.getAttribute("user");

String name = req.getParameter("name");
String email = req.getParameter("email");
String phone = req.getParameter("phone");

UserServices service = new UserServices();

service.updateProfile(user.getUserId(),name,email,phone);

user.setName(name);
user.setEmail(email);
user.setPhoneNo(phone);

session.setAttribute("user",user);

resp.sendRedirect("userDashboard.jsp?profileUpdated=1");

}
}
package csms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.mindrot.jbcrypt.BCrypt;

import csms.services.UserServices;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet{

protected void doPost(HttpServletRequest req,HttpServletResponse resp)
throws ServletException,IOException{

String email=req.getParameter("email");
String password=req.getParameter("password");

String hashedPassword=BCrypt.hashpw(password,BCrypt.gensalt());

UserServices service=new UserServices();

boolean updated=service.updatePassword(email,hashedPassword);

if(updated){

resp.sendRedirect("login.jsp?reset=1");

}else{

resp.sendRedirect("forgotPassword.jsp?error=1");

}

}
}
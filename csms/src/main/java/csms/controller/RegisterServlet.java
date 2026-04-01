package csms.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import csms.entity.User;
import csms.services.UserServices;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPass = req.getParameter("confirmPassword");
        String phoneNo = req.getParameter("phone");
        String role = req.getParameter("role");

        // Password validation
        if (password == null ||!password.equals(confirmPass)) {

            req.setAttribute("errorMessage", "Password does not match");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }
        
     // Phone validation
        String phoneRegex = "^\\+91\\s[0-9]{10}$";

        if (!phoneNo.matches(phoneRegex)) {
            req.setAttribute("errorMessage", "Phone number must be in format +91 9876543210");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }
        
     // Hash password
        String hashedPassword=BCrypt.hashpw(password, BCrypt.gensalt());
        
        User user = new User();
        user.setName(username);
        user.setEmail(email);
        user.setPassword(hashedPassword);  // store hashed password
        user.setPhoneNo(phoneNo);
        user.setRole(role);

        UserServices services = new UserServices();
        int result = services.save(user);

        if (result > 0) {
            req.setAttribute("successMessage", "Registration Successful. Please Login.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        } else {
            req.setAttribute("errorMessage", "Registration Failed. Try Again.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            System.out.println("Data alredy Exist");
        }
    }
}
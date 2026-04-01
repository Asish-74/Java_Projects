package csms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.mindrot.jbcrypt.BCrypt;

import csms.entity.User;
import csms.services.UserServices;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String enteredPassword = req.getParameter("password");

        UserServices services = new UserServices();

        User user = services.findByEmail(email);

        if (user == null) {

            req.setAttribute("errorMessage", "Invalid email");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
            return;
        }

        String storedHash = user.getPassword();

        if (!BCrypt.checkpw(enteredPassword, storedHash)) {

            req.setAttribute("errorMessage", "Invalid password");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession();
        session.setAttribute("user", user);

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {

            resp.sendRedirect("admin/dashboard");

        } else {

            resp.sendRedirect("userDashboard.jsp");

        }
    }
}
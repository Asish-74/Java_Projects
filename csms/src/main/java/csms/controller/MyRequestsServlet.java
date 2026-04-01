package csms.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import csms.entity.User;
import csms.entity.ServiceRequest;
import csms.services.UserServices;

@WebServlet("/MyRequestsServlet")
public class MyRequestsServlet extends HttpServlet{

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null){
            resp.sendRedirect("login.jsp");
            return;
        }

        UserServices service = new UserServices();

        List<ServiceRequest> requests =
                service.getRequestsByUser(user.getUserId());

        req.setAttribute("requests", requests);

        req.getRequestDispatcher("myRequests.jsp")
                .forward(req,resp);
    }
}
package csms.Admin.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import csms.entity.ServiceRequest;
import csms.services.AdminServices;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if(session == null || session.getAttribute("user") == null){
            resp.sendRedirect("../login.jsp");
            return;
        }

        AdminServices service = new AdminServices();

        List<ServiceRequest> list = service.getAllRequests();

        req.setAttribute("requests", list);

        RequestDispatcher rd =
                req.getRequestDispatcher("/admin/adminDashboard.jsp");

        rd.forward(req, resp);
    }
}
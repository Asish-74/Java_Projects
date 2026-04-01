package csms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import csms.services.UserServices;

@WebServlet("/CancelRequestServlet")
public class CancelRequestServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		UserServices service = new UserServices();
		service.deleteRequest(id);
		resp.sendRedirect("MyRequestsServlet");
	}
}

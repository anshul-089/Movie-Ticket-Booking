package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import jakarta.servlet.http.*;
import java.sql.*;

@SuppressWarnings("serail")
@WebServlet("/ViewTicketServlet")

public class ViewTicketServlet extends HttpServlet
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		String uname = req.getParameter("uname");

        ViewTicketDAO dao = new ViewTicketDAO();

        ResultSet rs = dao.getUserTickets(uname);

        req.setAttribute("tickets", rs);

        RequestDispatcher rd = req.getRequestDispatcher("viewTickets.jsp");
        rd.forward(req, res);
	}
}

package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import jakarta.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/BookTicketServlet")

public class BookTicketServlet extends HttpServlet
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		String movie=req.getParameter("movie_id");
		String uname=req.getParameter("uname");

		if("101".equals(movie))
		{
			res.sendRedirect("avengersTheatre.jsp?movie_id="+movie+"&uname="+uname);
		}
		else if("102".equals(movie))
		{
			res.sendRedirect("pushpaTheatre.jsp?movie_id="+movie+"&uname="+uname);
		}
		else if("103".equals(movie))
		{
			res.sendRedirect("kgfTheatre.jsp?movie_id="+movie+"&uname="+uname);
		}
		else if("104".equals(movie))
		{
			res.sendRedirect("rrrTheatre.jsp?movie_id="+movie+"&uname="+uname);
		}
	}
}

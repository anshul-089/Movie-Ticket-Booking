package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/ViewProfileServlet")
@SuppressWarnings("serial")

public class ViewProfileServlet extends HttpServlet 
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		String uname=req.getParameter("uname");
		
		ViewProfileDAO dao=new ViewProfileDAO();
		ProfileBean pb=dao.view(uname);
		
		req.setAttribute("profile", pb);
		RequestDispatcher rd=req.getRequestDispatcher("viewprofile.jsp");
		rd.forward(req, res);
	}
}

package test;
import java.io.*;
import java.util.Enumeration;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
@SuppressWarnings("serial")
public class LoginServlet extends HttpServlet 
{
	
	protected void doPost(HttpServletRequest req , HttpServletResponse res)throws IOException , ServletException
	{	
		ProfileBean pb = new ProfileBean();
		
		pb.setUNAME(req.getParameter("uname"));
		pb.setPASSWORD(req.getParameter("password"));
		
		
		LoginDAO log = new LoginDAO();
		ProfileBean pb1 = log.login(pb);
		
		if(pb1!=null) 
		{	
			req.setAttribute("profile", pb1);
			RequestDispatcher rd = req.getRequestDispatcher("Profile.jsp");
			rd.forward(req, res);
		}
		else
		{
			
		}
	}
}

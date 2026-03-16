package test;


import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/EditProfileServlet")
@SuppressWarnings("serial")

public class EditProfileServlet extends HttpServlet 
{
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		String uname = req.getParameter("uname");

		EditProfileDAO dao = new EditProfileDAO();
		ProfileBean pb = dao.getProfile(uname);

		req.setAttribute("profile", pb);

		RequestDispatcher rd = req.getRequestDispatcher("editprofile.jsp");
		rd.forward(req, res);
	}
	
}

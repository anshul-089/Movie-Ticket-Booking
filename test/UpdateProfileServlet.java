package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/UpdateProfileServlet")
@SuppressWarnings("serial")

public class UpdateProfileServlet extends HttpServlet 
{

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{

		ProfileBean pb=new ProfileBean();

		pb.setUNAME(req.getParameter("uname"));
		pb.setPASSWORD(req.getParameter("password"));
		pb.setFNAME(req.getParameter("fname"));
		pb.setLNAME(req.getParameter("lname"));
		pb.setMAILID(req.getParameter("mailid"));
		pb.setMOBILENO(Long.parseLong(req.getParameter("mobile")));
		pb.setAGE(Integer.parseInt(req.getParameter("age")));
		pb.setGENDER(req.getParameter("gender"));
		pb.setADDRESS(req.getParameter("address"));

        UpdateProfileDAO dao=new UpdateProfileDAO();

        int k=dao.update(pb);

       if(k > 0)
       {
    	   res.sendRedirect("Profile.jsp");
       }
       else
       {
    	   res.sendRedirect("editprofile.jsp");
       }
	}
}
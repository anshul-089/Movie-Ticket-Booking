package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;

@SuppressWarnings("serial")
@WebServlet("/RegisterServlet")

public class SignupServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		ProfileBean pb=new ProfileBean();
		
		pb.setUNAME(req.getParameter("uname"));
		pb.setPASSWORD(req.getParameter("password"));
		pb.setFNAME(req.getParameter("fname"));
		pb.setLNAME(req.getParameter("lname"));
		pb.setMAILID(req.getParameter("mailid"));
		
		long mobno=Long.parseLong(req.getParameter("mobileno"));
		pb.setMOBILENO(mobno);
		
		int uage=Integer.parseInt(req.getParameter("age"));
		pb.setAGE(uage);
		
		pb.setGENDER(req.getParameter("Gender"));
		pb.setADDRESS(req.getParameter("address"));
		
		SignupDAO ob=new SignupDAO();
		int k=ob.insert(pb);
	}
}

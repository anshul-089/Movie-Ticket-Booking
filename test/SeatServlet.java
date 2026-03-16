package test;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;

@SuppressWarnings("serial")
@WebServlet("/SeatServlet")

public class SeatServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
//		res.setContentType("text/html");
//		PrintWriter out=res.getWriter();

		long bookingId=(long)(Math.random()*100000);

		String uname=req.getParameter("uname");
		System.out.println("Username received = "+uname);

		int movie_id=Integer.parseInt(req.getParameter("movie_id"));
		int theatre_id=Integer.parseInt(req.getParameter("theatre_id"));
		int show_id=Integer.parseInt(req.getParameter("show_id"));

		String seat=req.getParameter("seatCount");

		if(seat==null)
		{
//			out.println("Please select seats");
			return;
		}

		int totalSeats=Integer.parseInt(seat);

		BookingDAO dao=new BookingDAO();

		int price=dao.getMoviePrice(movie_id);

		int totalPrice=price*totalSeats;

		int result=dao.insertBooking(
				bookingId,
				uname,
				movie_id,
				theatre_id,
				show_id,
				totalSeats,
				price,
				totalPrice
				);

		if(result>0)
		{
//			out.println("Booking Successful");
			RequestDispatcher rd = req.getRequestDispatcher("booksuccess.jsp");
			rd.forward(req, res);
		}
		else
		{
//			out.println("Booking Failed");
			RequestDispatcher rd = req.getRequestDispatcher("welcome.jsp");
			rd.forward(req, res);
		}
	}
}

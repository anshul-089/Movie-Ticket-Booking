package test;

import java.sql.*;

public class ViewTicketDAO 
{
	public ResultSet getUserTickets(String uname)
	{
	    ResultSet rs = null;
	    try
	    {
	        Connection con = DBConnection.getCon();

	        String sql =
	        "SELECT mb.booking_id, bm.movie_name, mt.theatre_name, s.show_time, " +
	        "mb.total_tickets, mb.ticket_price, mb.total_price, mb.booking_date " +
	        "FROM movieBooking mb " +
	        "JOIN bookmovies bm ON mb.movie_id = bm.movie_id " +
	        "JOIN movietheatre mt ON mb.theatre_id = mt.theatre_id " +
	        "JOIN shows s ON mb.show_id = s.show_id " +
	        "WHERE mb.uname=? " +
	        "ORDER BY mb.booking_date DESC";

	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, uname);

	        rs = ps.executeQuery();
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }

	    return rs;
	}
}

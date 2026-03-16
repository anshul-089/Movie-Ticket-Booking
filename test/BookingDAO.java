package test;

import java.sql.*;

public class BookingDAO 
{
	public int getMoviePrice(int movieId) 
	{
        int price = 0;
        try 
        {
            Connection con = DBConnection.getCon();
            PreparedStatement ps = con.prepareStatement("select price FROM bookmovies where movie_id=?");

            ps.setInt(1, movieId);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                price = rs.getInt("price");
            }
        }
        catch(Exception e) 
        {
            e.printStackTrace();
        }
        return price;
	}
	
	public int k = 0;

	public int insertBooking(long booking_id, String uname, int movie_id, int theatre_id, int show_id, int seats, int price, int total)
	{
	    try
	    {
	        Connection con = DBConnection.getCon();

//	        PreparedStatement ps = con.prepareStatement("INSERT INTO movieBooking VALUES(?,?,?,?,?,?,?,?,?,?)");
	        PreparedStatement ps = con.prepareStatement(
	        		"INSERT INTO movieBooking (BOOKING_ID, MOVIE_ID, THEATRE_ID, SHOW_ID, TOTAL_TICKETS, TICKET_PRICE, TOTAL_PRICE, BOOKING_DATE, UNAME, BOOKING_TIME) "
	        		+ "VALUES (?,?,?,?,?,?,?,?,?,?)"
	        		);

	        ps.setLong(1, booking_id);
	        ps.setInt(2, movie_id);
	        ps.setInt(3, theatre_id);
	        ps.setInt(4, show_id);
	        ps.setInt(5, seats);
	        ps.setInt(6, price);
	        ps.setInt(7, total);

	        java.sql.Date bookingDate = new java.sql.Date(System.currentTimeMillis());
	        ps.setDate(8, bookingDate);

	        ps.setString(9, uname);

	        Timestamp bookingTime = new Timestamp(System.currentTimeMillis());
	        ps.setTimestamp(10, bookingTime);
	        
	        k = ps.executeUpdate();
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }

	    return k;
	}
}

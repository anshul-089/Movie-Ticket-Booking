package test;

import java.sql.*;
import java.util.*;

public class ViewProfileDAO 
{	
	public ProfileBean view(String uname)
	{
		ProfileBean pb=null;
		try
		{
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select *from profile where UNAME=?");
			ps.setString(1, uname);
			ResultSet rs=ps.executeQuery();
			
			if(rs.next())
			{
				pb=new ProfileBean();

			    pb.setUNAME(rs.getString(1));
			    pb.setPASSWORD(rs.getString(2));
		   	    pb.setFNAME(rs.getString(3));
			    pb.setLNAME(rs.getString(4));
			    pb.setMAILID(rs.getString(5));
			    pb.setMOBILENO(rs.getLong(6));
			    pb.setAGE(rs.getInt(7));
			    pb.setGENDER(rs.getString(8));
			    pb.setADDRESS(rs.getString(9));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return pb;
	}
}

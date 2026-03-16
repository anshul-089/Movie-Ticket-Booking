package test;

import java.sql.*;

public class SignupDAO 
{
	public int k=0;
	public int insert(ProfileBean pb)
	{
		try
		{
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("insert into profile values(?,?,?,?,?,?,?,?,?)");
			
			ps.setString(1, pb.getUNAME());
			ps.setString(2, pb.getPASSWORD());
			ps.setString(3, pb.getFNAME());
			ps.setString(4, pb.getLNAME());
			ps.setString(5, pb.getMAILID());
			ps.setLong(6, pb.getMOBILENO());
			ps.setInt(7, pb.getAGE());
			ps.setString(8, pb.getGENDER());
			ps.setString(9, pb.getADDRESS());
			
			k=ps.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return k;
	}
}

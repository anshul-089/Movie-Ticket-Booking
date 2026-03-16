package test;

import java.sql.*;

public class UpdateProfileDAO 
{
	public int update(ProfileBean pb)
	{
		int k=0;
		try
		{
			Connection con=DBConnection.getCon();

			PreparedStatement ps=con.prepareStatement("update profile set password=?,fname=?,lname=?,mailid=?,mobileno=?,age=?,gender=?,address=? where uname=?");
		
			ps.setString(1,pb.getPASSWORD());
			ps.setString(2,pb.getFNAME());
			ps.setString(3,pb.getLNAME());
			ps.setString(4,pb.getMAILID());
			ps.setLong(5,pb.getMOBILENO());
			ps.setInt(6,pb.getAGE());
			ps.setString(7,pb.getGENDER());
			ps.setString(8,pb.getADDRESS());
			ps.setString(9,pb.getUNAME());

			k=ps.executeUpdate();
      }
	  catch(Exception e)
	  {
		  e.printStackTrace();
      }
      return k;
  }
}



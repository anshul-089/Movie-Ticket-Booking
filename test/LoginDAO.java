package test;

import java.sql.*;

public class LoginDAO 
{	
	public ProfileBean pb1=null;
	
	public ProfileBean login(ProfileBean pb) 
	{
		try 
		{	
			Connection con = DBConnection.getCon();
			PreparedStatement ps = con.prepareStatement("select *from profile where uname=? and password=?");
			ps.setString(1 , pb.getUNAME());
			ps.setString(2,  pb.getPASSWORD());
			
			ResultSet rs = ps.executeQuery();
				
			if(rs.next()) 
			{ 
				 pb1=new ProfileBean();
				 
				 pb1.setUNAME(rs.getString(1));
				 pb1.setPASSWORD(rs.getString(2));
				 pb1.setFNAME(rs.getString(3));
				 pb1.setLNAME(rs.getString(4));
				 pb1.setMAILID(rs.getString(5));
				 pb1.setMOBILENO(rs.getLong(6));
				 pb1.setAGE(rs.getInt(7));
				 pb1.setGENDER(rs.getString(8));
				 pb1.setADDRESS(rs.getString(9));	
			}
		}
		catch(Exception e) 
		{
			e.printStackTrace();
		}
		return pb1;	
	}
}

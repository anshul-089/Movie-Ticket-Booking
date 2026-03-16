package test;

import java.io.*;

public class ProfileBean implements Serializable
{
	public ProfileBean() {}
	private String UNAME,PASSWORD,FNAME,LNAME,MAILID,GENDER,ADDRESS;
	private int AGE;
	private long MOBILENO;
	public String getUNAME() {
		return UNAME;
	}
	public void setUNAME(String uNAME) {
		UNAME = uNAME;
	}
	public String getPASSWORD() {
		return PASSWORD;
	}
	public void setPASSWORD(String pASSWORD) {
		PASSWORD = pASSWORD;
	}
	public String getFNAME() {
		return FNAME;
	}
	public void setFNAME(String fNAME) {
		FNAME = fNAME;
	}
	public String getLNAME() {
		return LNAME;
	}
	public void setLNAME(String lNAME) {
		LNAME = lNAME;
	}
	public String getMAILID() {
		return MAILID;
	}
	public void setMAILID(String mAILID) {
		MAILID = mAILID;
	}
	public String getGENDER() {
		return GENDER;
	}
	public void setGENDER(String gENDER) {
		GENDER = gENDER;
	}
	public String getADDRESS() {
		return ADDRESS;
	}
	public void setADDRESS(String aDDRESS) {
		ADDRESS = aDDRESS;
	}
	public int getAGE() {
		return AGE;
	}
	public void setAGE(int aGE) {
		AGE = aGE;
	}
	public long getMOBILENO() {
		return MOBILENO;
	}
	public void setMOBILENO(long mOBILENO) {
		MOBILENO = mOBILENO;
	}
	
	
}

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="test.ProfileBean" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<style>

body{
font-family: Arial, Helvetica, sans-serif;
margin:0;
background:#f5f5f5;
}

/* Navbar */

.navbar{
display:flex;
justify-content:space-between;
align-items:center;
background:#333;
padding:10px 20px;
}

.logo{
color:white;
font-size:22px;
font-weight:bold;
}

.nav-links a{
color:white;
margin-right:15px;
text-decoration:none;
font-size:16px;
}

.logout a{
color:white;
text-decoration:none;
font-size:16px;
font-weight:bold;
}

/* Form */

.container{
width:500px;
margin:50px auto;
background:white;
padding:30px;
border-radius:5px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
text-align:center;
margin-bottom:20px;
}

table{
width:100%;
}

td{
padding:8px;
}

input{
width:100%;
padding:8px;
border:1px solid #ccc;
border-radius:4px;
}

button{
background:#28a745;
color:white;
border:none;
padding:10px 20px;
border-radius:4px;
cursor:pointer;
}

button:hover{
background:#218838;
}

</style>
</head>
<body>
<!-- Navbar -->

<div class="navbar">

<div class="logo">Profile</div>

<div class="nav-links">

<%
ProfileBean pb = (ProfileBean)request.getAttribute("profile");

if(pb == null){
    out.println("Profile data not found. Please open through EditProfileServlet.");
    return;
}

String uname = pb.getUNAME();
%>

</div>

<div class="logout">
<a href="logout.jsp">Logout</a>
</div>

</div>

<!-- Edit Profile -->

<div class="container">

<h2>Edit Profile</h2>

<form action="UpdateProfileServlet" method="post">

<table>

<tr>
<td>User name</td>
<td><input type="text" name="uname" value="<%=pb.getUNAME()%>" readonly></td>
</tr>

<tr>
<td>Password</td>
<td><input type="text" name="password" value="<%=pb.getPASSWORD()%>"></td>
</tr>

<tr>
<td>First Name</td>
<td><input type="text" name="fname" value="<%=pb.getFNAME()%>"></td>
</tr>

<tr>
<td>Last Name</td>
<td><input type="text" name="lname" value="<%=pb.getLNAME()%>"></td>
</tr>

<tr>
<td>Email</td>
<td><input type="text" name="mailid" value="<%=pb.getMAILID()%>"></td>
</tr>

<tr>
<td>Mobile</td>
<td><input type="text" name="mobile" value="<%=pb.getMOBILENO()%>"></td>
</tr>

<tr>
<td>Age</td>
<td><input type="text" name="age" value="<%=pb.getAGE()%>"></td>
</tr>

<tr>
<td>Gender</td>
<td><input type="text" name="gender" value="<%=pb.getGENDER()%>"></td>
</tr>

<tr>
<td>Address</td>
<td><input type="text" name="address" value="<%=pb.getADDRESS()%>"></td>
</tr>

<tr>
<td colspan="2" align="center">
<button type="submit">Update Profile</button>
</td>
</tr>

</table>

</form>

</div>

</body>
</html>
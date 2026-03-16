<%@ page import="test.ProfileBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
ProfileBean pb = (ProfileBean)request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Profile</title>

<style>

body{
font-family: Arial, Helvetica, sans-serif;
margin:0;
background:#f5f5f5;
}

/* Navbar */

.navbar{
background:#d9232d;
color:white;
padding:15px;
display:flex;
align-items:center;
}

.logo{
font-size:24px;
font-weight:bold;
margin-right:40px;
}

.nav-links a{
color:black;
text-decoration:none;
margin-right:25px;
font-size:16px;
}

.logout{
margin-left:auto;
}

.logout a{
color:white;
text-decoration:none;
font-size:16px;
font-weight:bold;
}

/* Profile Table */

.profile-box{
width:600px;
margin:60px auto;
background:white;
padding:30px;
border-radius:8px;
box-shadow:0 0 10px rgba(0,0,0,0.1);
}

.profile-box h2{
text-align:center;
margin-bottom:20px;
}

table{
width:100%;
border-collapse:collapse;
}

td{
padding:10px;
border-bottom:1px solid #ddd;
}

td:first-child{
font-weight:bold;
width:40%;
}

</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">

<div class="logo">Profile</div>

<div class="nav-links">

</div>

<div class="logout">
<a href="logout.jsp">Logout</a>
</div>

</div>


<!-- Profile Table -->

<div class="profile-box">

<h2>User Profile</h2>

<table>

<tr>
<td>Username</td>
<td><%=pb.getUNAME()%></td>
</tr>

<tr>
<td>First Name</td>
<td><%=pb.getFNAME()%></td>
</tr>

<tr>
<td>Last Name</td>
<td><%=pb.getLNAME()%></td>
</tr>

<tr>
<td>Email</td>
<td><%=pb.getMAILID()%></td>
</tr>

<tr>
<td>Mobile No</td>
<td><%=pb.getMOBILENO()%></td>
</tr>

<tr>
<td>Age</td>
<td><%=pb.getAGE()%></td>
</tr>

<tr>
<td>Gender</td>
<td><%=pb.getGENDER()%></td>
</tr>

<tr>
<td>Address</td>
<td><%=pb.getADDRESS()%></td>
</tr>

</table>

</div>

</body>
</html>
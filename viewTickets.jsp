<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<html>
<head>
<meta charset="UTF-8">
<title>My Tickets</title>

<style>

body{
font-family:Arial;
background:#f5f5f5;
}

h2{
text-align:center;
color:red;
}

.ticket{
width:500px;
margin:25px auto;
background:white;
padding:20px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

.row{
margin:8px 0;
font-size:18px;
}

</style>

</head>

<body>

<h2>🎬 Your Booked Tickets</h2>

<%
ResultSet rs = (ResultSet)request.getAttribute("tickets");

while(rs.next())
{
%>

<div class="ticket">

<div class="row"><b>Booking ID:</b> <%=rs.getInt("booking_id")%></div>

<div class="row"><b>Movie:</b> <%=rs.getString("movie_name")%></div>

<div class="row"><b>Theatre:</b> <%=rs.getString("theatre_name")%></div>

<div class="row"><b>Show Time:</b> <%=rs.getString("show_time")%></div>

<div class="row"><b>Seats:</b> <%=rs.getInt("total_tickets")%></div>

<div class="row"><b>Ticket Price:</b> ₹<%=rs.getInt("ticket_price")%></div>

<div class="row"><b>Total Price:</b> ₹<%=rs.getInt("total_price")%></div>

<div class="row"><b>Booking Date:</b> <%=rs.getDate("booking_date")%></div>

</div>

<%
}
%>

</body>
</html>
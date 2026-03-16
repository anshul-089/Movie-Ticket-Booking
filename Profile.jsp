<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="test.ProfileBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>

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

/* Logout button */

.logout{
margin-left:auto;
}

.logout a{
color:white;
text-decoration:none;
font-size:16px;
font-weight:bold;
}

/* Movies Section */

.movies{
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:25px;
padding:20px;
margin-top:60px;   /* adds space from navbar */
}

/* Movie Card */

.movie-card{
background:white;
width:200px;
border-radius:8px;
overflow:hidden;
box-shadow:0px 2px 8px rgba(0,0,0,0.2);
text-align:center;
padding-bottom:10px;
}

.movie-card img{
width:100%;
height:300px;
}

.movie-card h3{
margin:10px;
}

.movie-card p{
color:gray;
font-size:14px;
}

/* Book Ticket Button */

.book-btn{
background:#d9232d;
color:white;
border:none;
padding:8px 15px;
border-radius:5px;
cursor:pointer;
margin-top:5px;
}

.book-btn:hover{
background:#b71c1c;
}

</style>
</head>

<body>

<!-- Navbar -->

<div class="navbar">

<div class="logo">Profile</div>

<div class="nav-links">

<%
ProfileBean pb=(ProfileBean)request.getAttribute("profile");

String uname="";

if(pb!=null){
    uname=pb.getUNAME();
}
%>

<a href="ViewProfileServlet?uname=<%=uname%>">View Profile</a>
<a href="EditProfileServlet?uname=<%=uname%>">Edit Profile</a>
<a href="ViewTicketServlet?uname=<%=uname%>">View Tickets</a>

</div>

<div class="logout">
<a href="logout.jsp">Logout</a>
</div>

</div>


<!-- Movies Section -->

<div class="movies">

<div class="movie-card">
<img src="https://m.media-amazon.com/images/I/81Q3-wGudPL._AC_UF1000,1000_QL80_.jpg">
<h3>Avengers</h3>
<p>Action / Sci-Fi</p>
<a href="BookTicketServlet?movie_id=101&uname=<%=uname%>">
<button class="book-btn">Book Ticket</button>
</a>
</div>

<div class="movie-card">
<img src="https://media5.bollywoodhungama.in/wp-content/uploads/2022/08/Pushpa2-1.jpg">
<h3>Pushpa 2</h3>
<p>Action / Drama</p>
<a href="BookTicketServlet?movie_id=102&uname=<%=uname%>">
<button class="book-btn">Book Ticket</button>
</a>
</div>

<div class="movie-card">
<img src="https://wallpapercave.com/wp/wp11435754.jpg">
<h3>KGF Chapter 2</h3>
<p>Action / Thriller</p>
<a href="BookTicketServlet?movie_id=103&uname=<%=uname%>">
<button class="book-btn">Book Ticket</button>
</a>
</div>

<div class="movie-card">
<img src="https://wallpapers.com/images/hd/r-r-r-movie-poster-gvh8r7rfpp7z5j5x.jpg">
<h3>RRR</h3>
<p>Action / Drama</p>
<a href="BookTicketServlet?movie_id=104&uname=<%=uname%>">
<button class="book-btn">Book Ticket</button>
</a>
</div>

</div>

</body>
</html>
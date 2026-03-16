<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
String uname=request.getParameter("uname");
String movie_id=request.getParameter("movie_id");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie Shows</title>

<style>

body{
    font-family: Arial;
    background:#f5f5f5;
    margin:0;
    padding:0;
}

.container{
    width:80%;
    margin:auto;
    margin-top:50px; /* space from top */
}

/* Heading */

.page-heading{
    text-align:center;
    margin-bottom:30px;
}

.page-heading h2{
    margin:0;
}

.page-heading p{
    color:gray;
}

/* Movie */

.movie-title{
    font-size:28px;
    font-weight:bold;
    margin-top:20px;
}

.runtime{
    color:gray;
    margin-bottom:25px;
}

/* Theatre */

.theatre{
    background:white;
    padding:25px;
    border-radius:10px;
    margin-top:25px; /* space between theatres */
    box-shadow:0px 2px 8px rgba(0,0,0,0.08);
}

.theatre-name{
    font-size:20px;
    font-weight:bold;
    margin-bottom:15px;
}

.showtimes{
    display:flex;
    flex-wrap:wrap;
    gap:15px;
}

.time{
    border:2px solid green;
    padding:10px 20px;
    border-radius:6px;
    cursor:pointer;
    text-decoration:none;
    color:black;
}

.time:hover{
    background:green;
    color:white;
}

</style>
</head>

<body>

<div class="container">

<!-- Page Heading -->

<div class="page-heading">
<h2>Book Your Movie Show</h2>
<p>Here you can book your show with your selected theatre and preferred timing.</p>
</div>

<!-- Movie Title -->

<div class="movie-title">
RRR
</div>

<div class="runtime">
Movie runtime: 3h 10m
</div>

<!-- Theatre 1 -->

<div class="theatre">

<div class="theatre-name">
Cinepolis : VR Mall, Nagpur
</div>

<div class="showtimes">

<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=111&show_id=31" class="time">11:45 AM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=111&show_id=32" class="time">01:40 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=111&show_id=33" class="time">02:25 AM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=111&show_id=34" class="time">03:30 AM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=111&show_id=35" class="time">04:05 AM</a>
</div>

</div>


<!-- Theatre 2 -->

<div class="theatre">

<div class="theatre-name">
Skylight (Sangam) Cinema : Nagpur
</div>

<div class="showtimes">

<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=222&show_id=36" class="time">12:00 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=222&show_id=37" class="time">02:30 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=222&show_id=38" class="time">05:00 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=222&show_id=39" class="time">07:30 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=222&show_id=40" class="time">10:00 PM</a>


</div>

</div>


<!-- Theatre 3 -->

<div class="theatre">

<div class="theatre-name">
Skylight Cinema : Nagpur
</div>

<div class="showtimes">

<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=333&show_id=41" class="time">12:00 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=333&show_id=42" class="time">02:30 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=333&show_id=43" class="time">05:00 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=333&show_id=44" class="time">07:30 PM</a>
<a href="seat.jsp?uname=<%=uname%>&movie_id=<%=movie_id%>&theatre_id=333&show_id=45" class="time">10:00 PM</a>

</div>

</div>

</body>
</html>
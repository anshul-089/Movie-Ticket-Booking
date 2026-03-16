<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title> LOGIN - SIGNUP</title>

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
justify-content:space-between;
align-items:center;
}

.logo{
font-size:24px;
font-weight:bold;
}

.nav-links a{
color:white;
text-decoration:none;
margin-left:20px;
font-size:16px;
}

/* Footer */

.footer{
background:#222;
color:white;
text-align:center;
padding:15px;
margin-top:20px;
}


.login-box{
    width:350px;
    background:rgba(255,255,255,0.9);
    padding:30px;
    margin:150px auto;
    border-radius:10px;
    text-align:center;
}

input{
    width:90%;
    padding:10px;
    margin:10px;
}


input{
    width:95%;
    padding:10px;
    background:red;
    color:white;
    border:none;
    cursor:pointer;
}

input:hover{
    background:darkred;
}


.error{
    color:red;
}

</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">
<div class="logo">BookShow</div>

<div class="nav-links">
<a href="welcome.jsp">Home</a>
<a href="#">Events</a>
<a href="#">Sports</a>
<a href="#">Login</a>
</div>
</div>

<!-- LogSgn UP Boc Section are there  -->

<div class="login-box">

 <h2>🎬 Welcome To Movie Ticket </h2> 


<a href="login.jsp" alt="aa" ><input type="submit" value="LOGIN"> </a> 

<a href="signup.jsp" alt="aa" ><input type="submit" value="SignUp"> </a>


</div>


<!-- Footer -->

<div class="footer">
<p>© 2026 BookShow Clone | Project for Learning</p>
</div>

</body>
</html>